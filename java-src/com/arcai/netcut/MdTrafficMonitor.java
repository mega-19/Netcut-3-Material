package com.arcai.netcut;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Per-device live traffic monitor (ping / download / upload).
 *
 * Turning the monitor on performs a real man-in-the-middle for the selected
 * device only:
 *   1) Cut(node, true)  - ARP poisons the target so its gateway becomes the
 *                         phone (the same primitive the app's cut feature uses),
 *   2) ip_forward=1     - lets the phone route the target's packets,
 *   3) FORWARD ACCEPT   - bypasses the engine NFQUEUE for this IP only,
 *   4) NAT MASQUERADE   - rewrites the source to the phone so replies come back,
 *   5) ip rule 17500    - lets Android policy routing forward via the LAN table.
 * Two counter chains in FORWARD count the target's bytes; the dialog polls them
 * once per second and pings every five seconds.
 *
 * Turning the monitor off removes every rule, restores the saved sysctls and
 * calls Cut(node, false), which restores normal routing for the device.
 */
public final class MdTrafficMonitor {

    private static final String CHAIN_UP = "NC_MON_UP";
    private static final String CHAIN_DN = "NC_MON_DN";
    private static final Handler H = new Handler(Looper.getMainLooper());
    private static final Pattern IPV4 = Pattern.compile(
            "(?:\\d{1,3}\\.){3}\\d{1,3}");
    private static final Pattern DEV = Pattern.compile("dev\\s+(\\S+)");

    private MdTrafficMonitor() {
    }

    public static void show(final Context ctx, final JNetCutDriver2 drv,
                            final JNetWorkNode2 node) {
        if (ctx == null || drv == null || node == null) {
            return;
        }
        // A device can be marked offline because it is already cut; the
        // monitor overrides that cut with forwarding, so do not reject it.
        final String rawIp = node.m_sIPStr == null ? "" : node.m_sIPStr.trim();
        Matcher ipm = IPV4.matcher(rawIp);
        final String ip = ipm.find() ? ipm.group() : "";
        if (ip.length() == 0) {
            toast(ctx, str(ctx, "md_mon_no_ip"));
            return;
        }
        String n = node.GetName();
        if (n == null || n.length() == 0) {
            n = ip;
        }

        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(ctx, 20);
        box.setPadding(pad, dp(ctx, 2), pad, 0);

        TextView device = new TextView(ctx);
        device.setText(n + "  \u2022  " + ip);
        device.setTextSize(14.0f);
        box.addView(device, matchWrap());

        final TextView tvPing = row(ctx, box, "md_mon_ping");
        final TextView tvDown = row(ctx, box, "md_mon_down");
        final TextView tvUp = row(ctx, box, "md_mon_up");

        final TextView tvTotal = new TextView(ctx);
        tvTotal.setTextSize(12.0f);
        LinearLayout.LayoutParams tp = matchWrap();
        tp.topMargin = dp(ctx, 12);
        box.addView(tvTotal, tp);

        final Switch sw = new Switch(ctx);
        sw.setText(str(ctx, "md_mon_switch"));
        LinearLayout.LayoutParams sp = matchWrap();
        sp.topMargin = dp(ctx, 14);
        box.addView(sw, sp);

        final TextView tvState = new TextView(ctx);
        tvState.setTextSize(12.0f);
        LinearLayout.LayoutParams stp = matchWrap();
        stp.topMargin = dp(ctx, 4);
        box.addView(tvState, stp);

        final Monitor mon = new Monitor(ctx, drv, node, ip, tvPing, tvDown,
                tvUp, tvTotal, tvState, sw);

        sw.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton button, boolean checked) {
                if (mon.guard) {
                    return;
                }
                if (checked) {
                    mon.start();
                } else {
                    mon.stop();
                }
            }
        });

        AlertDialog.Builder b = builder(ctx);
        b.setTitle(str(ctx, "md_mon_title"));
        b.setView(box);
        b.setNegativeButton(str(ctx, "md_tools_close"), null);
        final AlertDialog dlg = b.create();
        dlg.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(DialogInterface dialog) {
                mon.stop();
            }
        });
        dlg.show();
        mon.bind(dlg);
    }

    /* ------------------------------------------------------------------ */

    /** Persistent root shell: one 'su' per monitor session, not one per poll. */
    private static final class RootShell {

        private final Process p;
        private final BufferedWriter w;
        private final BufferedReader r;
        private final String marker;
        private boolean closed;

        RootShell() throws Exception {
            p = new ProcessBuilder(new String[]{"su"}).redirectErrorStream(true).start();
            w = new BufferedWriter(new OutputStreamWriter(p.getOutputStream(), "UTF-8"));
            r = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
            marker = "__NC_MON_" + Long.toHexString(System.nanoTime()) + "__";
            exec("id");
        }

        synchronized String exec(String cmd) throws Exception {
            if (closed) {
                throw new IOException("root shell closed");
            }
            w.write(cmd);
            w.write("\n");
            w.write("echo " + marker + "\n");
            w.flush();
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = r.readLine()) != null) {
                if (marker.equals(line)) {
                    return sb.toString();
                }
                sb.append(line).append('\n');
            }
            closed = true;
            throw new IOException("root shell terminated");
        }

        void close() {
            synchronized (this) {
                if (closed) {
                    try {
                        p.destroy();
                    } catch (Throwable ignored) {
                    }
                    return;
                }
                closed = true;
                try {
                    w.write("exit\n");
                    w.flush();
                } catch (Throwable ignored) {
                }
            }
            try {
                p.destroy();
            } catch (Throwable ignored) {
            }
        }
    }

    private static final class Monitor implements Runnable {

        private final Context ctx;
        private final JNetCutDriver2 drv;
        private final JNetWorkNode2 node;
        private final String ip;
        private final TextView tvPing;
        private final TextView tvDown;
        private final TextView tvUp;
        private final TextView tvTotal;
        private final TextView tvState;
        private final Switch sw;

        /** 0 idle, 1 starting, 2 running, 3 stopping */
        private int phase;
        volatile boolean running;
        volatile boolean want;
        volatile boolean rulesInstalled;
        boolean cutOn;
        boolean guard;

        private Thread worker;
        private RootShell shell;
        private String iface = "wlan0";
        private String origForward = "1";
        private String origRedirectAll = "1";
        private String origRedirectIface = "1";

        private long lastUp = -1L;
        private long lastDn = -1L;
        private int ticks;

        Monitor(Context ctx, JNetCutDriver2 drv, JNetWorkNode2 node, String ip,
                TextView tvPing, TextView tvDown, TextView tvUp,
                TextView tvTotal, TextView tvState, Switch sw) {
            this.ctx = ctx;
            this.drv = drv;
            this.node = node;
            this.ip = ip;
            this.tvPing = tvPing;
            this.tvDown = tvDown;
            this.tvUp = tvUp;
            this.tvTotal = tvTotal;
            this.tvState = tvState;
            this.sw = sw;
            tvTotal.setText(str(ctx, "md_mon_total") + ": \u2193 0 B   \u2191 0 B");
            tvState.setText(str(ctx, "md_mon_off"));
        }

        void bind(AlertDialog dlg) {
            // keep a reference only so the dialog is not collected early
        }

        void start() {
            if (phase != 0) {
                return;
            }
            phase = 1;
            want = true;
            sw.setEnabled(false);
            setState("md_mon_starting");

            try {
                drv.Cut(node, true);
                cutOn = true;
            } catch (Throwable ignored) {
            }

            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    boolean ok = false;
                    try {
                        shell = new RootShell();
                        String id = shell.exec("id");
                        if (id == null || id.indexOf("uid=0") < 0) {
                            H.post(new Runnable() {
                                @Override
                                public void run() {
                                    fail("md_mon_need_root");
                                }
                            });
                            return;
                        }
                        if (!want) {
                            cleanupQuiet();
                            resetLater();
                            return;
                        }
                        iface = detectIface(shell);
                        origForward = readInt(shell,
                                "/proc/sys/net/ipv4/ip_forward", 1);
                        origRedirectAll = readInt(shell,
                                "/proc/sys/net/ipv4/conf/all/send_redirects", 1);
                        origRedirectIface = readInt(shell,
                                "/proc/sys/net/ipv4/conf/" + iface + "/send_redirects", 1);

                        // Persist what we are about to change so a later process
                        // start can undo it if this process gets killed.
                        writeState();
                        String out = shell.exec(installScript());
                        ok = out != null && out.indexOf("NC_MON_OK") >= 0;
                        if (ok) {
                            rulesInstalled = true;
                        }
                    } catch (Throwable e) {
                        ok = false;
                    }

                    if (!want || !ok) {
                        cleanupQuiet();
                        if (!want) {
                            resetLater();
                        } else {
                            H.post(new Runnable() {
                                @Override
                                public void run() {
                                    fail("md_mon_error");
                                }
                            });
                        }
                        return;
                    }

                    H.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!want) {
                                Thread c = new Thread(new Runnable() {
                                    @Override
                                    public void run() {
                                        cleanupQuiet();
                                        resetLater();
                                    }
                                });
                                c.setDaemon(true);
                                c.start();
                                return;
                            }
                            running = true;
                            phase = 2;
                            lastUp = -1L;
                            lastDn = -1L;
                            ticks = 0;
                            sw.setEnabled(true);
                            setChecked(true);
                            setState("md_mon_on");
                            worker = new Thread(Monitor.this);
                            worker.start();
                        }
                    });
                }
            });
            t.setDaemon(true);
            t.start();
        }

        void stop() {
            want = false;
            if (phase == 0) {
                sw.setEnabled(true);
                setChecked(false);
                setState("md_mon_off");
                return;
            }
            if (phase == 1) {
                // the start thread will notice want == false and clean up
                setState("md_mon_stopping");
                return;
            }
            if (phase == 3) {
                return;
            }
            boolean was = running || cutOn || rulesInstalled;
            running = false;
            phase = 3;
            if (worker != null) {
                worker.interrupt();
                worker = null;
            }
            if (!was) {
                resetNow();
                return;
            }
            setState("md_mon_stopping");
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    cleanupQuiet();
                    resetLater();
                }
            });
            t.setDaemon(true);
            t.start();
        }

        private synchronized void cleanupQuiet() {
            if (shell != null) {
                try {
                    shell.exec(cleanupScript());
                } catch (Throwable ignored) {
                }
                shell.close();
                shell = null;
            }
            clearState();
            rulesInstalled = false;
            if (cutOn) {
                cutOn = false;
                H.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            drv.Cut(node, false);
                        } catch (Throwable ignored) {
                        }
                    }
                });
            }
        }

        private static final String STATE_FILE = "md_mon_state";

        /** Records the active session so {@link MdStaleCleanup} can undo it later. */
        private void writeState() {
            try {
                java.io.File f = new java.io.File(ctx.getFilesDir(), STATE_FILE);
                java.io.FileWriter w = new java.io.FileWriter(f, false);
                try {
                    w.write(ip + "\n" + iface + "\n" + origForward + "\n"
                            + origRedirectAll + "\n" + origRedirectIface + "\n");
                } finally {
                    w.close();
                }
            } catch (Throwable ignored) {
            }
        }

        /** Normal cleanup finished, so there is nothing left to recover. */
        private void clearState() {
            try {
                //noinspection ResultOfMethodCallIgnored
                new java.io.File(ctx.getFilesDir(), STATE_FILE).delete();
            } catch (Throwable ignored) {
            }
        }

        private void fail(String key) {
            want = false;
            running = false;
            phase = 0;
            setChecked(false);
            sw.setEnabled(true);
            setState(key);
        }

        private void resetLater() {
            H.post(new Runnable() {
                @Override
                public void run() {
                    resetNow();
                }
            });
        }

        private void resetNow() {
            phase = 0;
            setChecked(false);
            sw.setEnabled(true);
            tvPing.setText("\u2014");
            tvDown.setText("\u2014");
            tvUp.setText("\u2014");
            tvTotal.setText(str(ctx, "md_mon_total") + ": \u2193 0 B   \u2191 0 B");
            setState("md_mon_off");
        }

        private void setState(String key) {
            tvState.setText(str(ctx, key));
        }

        private void setChecked(boolean v) {
            guard = true;
            sw.setChecked(v);
            guard = false;
        }

        @Override
        public void run() {
            while (running) {
                long up = 0L;
                long dn = 0L;
                RootShell sh = shell;
                try {
                    if (sh != null) {
                        String out = sh.exec("iptables -n -v -x -L " + CHAIN_UP
                                + " 2>/dev/null; echo @@; iptables -n -v -x -L " + CHAIN_DN
                                + " 2>/dev/null; echo @@; iptables -S FORWARD 2>/dev/null | grep '^-A' | head -n 1");
                        String[] parts = out.split("@@");
                        up = parseChain(parts.length > 0 ? parts[0] : "", ip);
                        dn = parseChain(parts.length > 1 ? parts[1] : "", ip);
                        String first = parts.length > 2 ? parts[2].trim() : "";
                        if (!first.contains("-j " + CHAIN_UP)) {
                            sh.exec(reassertScript());
                        }
                    }
                } catch (Throwable ignored) {
                }

                long dUp = lastUp < 0L ? 0L : Math.max(0L, up - lastUp);
                long dDn = lastDn < 0L ? 0L : Math.max(0L, dn - lastDn);
                lastUp = up;
                lastDn = dn;

                int ping = Integer.MIN_VALUE;
                if (ticks % 5 == 0) {
                    try {
                        ping = ping(ip);
                    } catch (Throwable ignored) {
                    }
                }
                ticks++;

                final String sDown = rate(dDn);
                final String sUp = rate(dUp);
                final String sTotal = str(ctx, "md_mon_total") + ": \u2193 "
                        + bytes(dn) + "   \u2191 " + bytes(up);
                final int fPing = ping;

                H.post(new Runnable() {
                    @Override
                    public void run() {
                        if (!running) {
                            return;
                        }
                        tvDown.setText(sDown);
                        tvUp.setText(sUp);
                        tvTotal.setText(sTotal);
                        if (fPing >= 0) {
                            tvPing.setText(fPing + " ms");
                        } else if (fPing == -1) {
                            tvPing.setText("\u2014");
                        }
                    }
                });

                try {
                    Thread.sleep(1000L);
                } catch (InterruptedException e) {
                    break;
                }
            }
        }

        private String installScript() {
            return "PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\n"
                    + "iptables -N " + CHAIN_UP + " 2>/dev/null\n"
                    + "iptables -N " + CHAIN_DN + " 2>/dev/null\n"
                    + "iptables -F " + CHAIN_UP + " 2>/dev/null\n"
                    + "iptables -F " + CHAIN_DN + " 2>/dev/null\n"
                    + "iptables -A " + CHAIN_UP + " -s " + ip + " -j RETURN\n"
                    + "iptables -A " + CHAIN_DN + " -d " + ip + " -j RETURN\n"
                    + "while iptables -D FORWARD -j " + CHAIN_UP + " 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -j " + CHAIN_DN + " 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -s " + ip + " -j ACCEPT 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -d " + ip + " -j ACCEPT 2>/dev/null; do :; done\n"
                    + "iptables -I FORWARD 1 -j " + CHAIN_UP + "\n"
                    + "iptables -I FORWARD 2 -j " + CHAIN_DN + "\n"
                    + "iptables -I FORWARD 3 -s " + ip + " -j ACCEPT\n"
                    + "iptables -I FORWARD 4 -d " + ip + " -j ACCEPT\n"
                    + "while iptables -t nat -D POSTROUTING -s " + ip + " -o " + iface + " -j MASQUERADE 2>/dev/null; do :; done\n"
                    + "iptables -t nat -I POSTROUTING 1 -s " + ip + " -o " + iface + " -j MASQUERADE\n"
                    + "echo 1 > /proc/sys/net/ipv4/ip_forward\n"
                    + "echo 0 > /proc/sys/net/ipv4/conf/all/send_redirects\n"
                    + "echo 0 > /proc/sys/net/ipv4/conf/" + iface + "/send_redirects\n"
                    + "ip rule del iif " + iface + " lookup " + iface + " pref 17500 2>/dev/null\n"
                    + "ip rule add iif " + iface + " lookup " + iface + " pref 17500\n"
                    + "echo NC_MON_OK\n";
        }

        private String reassertScript() {
            return "PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\n"
                    + "while iptables -D FORWARD -j " + CHAIN_UP + " 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -j " + CHAIN_DN + " 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -s " + ip + " -j ACCEPT 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -d " + ip + " -j ACCEPT 2>/dev/null; do :; done\n"
                    + "iptables -I FORWARD 1 -j " + CHAIN_UP + "\n"
                    + "iptables -I FORWARD 2 -j " + CHAIN_DN + "\n"
                    + "iptables -I FORWARD 3 -s " + ip + " -j ACCEPT\n"
                    + "iptables -I FORWARD 4 -d " + ip + " -j ACCEPT\n";
        }

        private String cleanupScript() {
            return "PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\n"
                    + "while iptables -D FORWARD -j " + CHAIN_UP + " 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -j " + CHAIN_DN + " 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -s " + ip + " -j ACCEPT 2>/dev/null; do :; done\n"
                    + "while iptables -D FORWARD -d " + ip + " -j ACCEPT 2>/dev/null; do :; done\n"
                    + "iptables -F " + CHAIN_UP + " 2>/dev/null\n"
                    + "iptables -X " + CHAIN_UP + " 2>/dev/null\n"
                    + "iptables -F " + CHAIN_DN + " 2>/dev/null\n"
                    + "iptables -X " + CHAIN_DN + " 2>/dev/null\n"
                    + "while iptables -t nat -D POSTROUTING -s " + ip + " -o " + iface + " -j MASQUERADE 2>/dev/null; do :; done\n"
                    + "ip rule del iif " + iface + " lookup " + iface + " pref 17500 2>/dev/null\n"
                    + "echo " + origForward + " > /proc/sys/net/ipv4/ip_forward\n"
                    + "echo " + origRedirectAll + " > /proc/sys/net/ipv4/conf/all/send_redirects\n"
                    + "echo " + origRedirectIface + " > /proc/sys/net/ipv4/conf/" + iface + "/send_redirects\n"
                    + "echo NC_MON_STOP\n";
        }
    }

    /* ------------------------------------------------------------------ */

    private static String detectIface(RootShell sh) {
        try {
            String out = sh.exec("ip route get 1.1.1.1 2>/dev/null | head -n 1");
            Matcher m = DEV.matcher(out);
            if (m.find()) {
                String d = m.group(1);
                if (d.matches("[A-Za-z0-9_.-]+")) {
                    return d;
                }
            }
        } catch (Throwable ignored) {
        }
        return "wlan0";
    }

    private static String readInt(RootShell sh, String path, int def) {
        try {
            String v = sh.exec("cat " + path + " 2>/dev/null").trim();
            if ("0".equals(v) || "1".equals(v)) {
                return v;
            }
        } catch (Throwable ignored) {
        }
        return String.valueOf(def);
    }

    private static long parseChain(String text, String ip) {
        if (text == null) {
            return 0L;
        }
        String[] lines = text.split("\n");
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i];
            if (line.indexOf(ip) < 0) {
                continue;
            }
            String[] t = line.trim().split("\\s+");
            if (t.length >= 3 && "RETURN".equals(t[2])) {
                try {
                    return Long.parseLong(t[1]);
                } catch (Throwable ignored) {
                }
            }
        }
        return 0L;
    }

    private static int ping(String ip) {
        try {
            Process p = new ProcessBuilder(new String[]{
                    "/system/bin/ping", "-c", "1", "-W", "1", ip
            }).redirectErrorStream(true).start();
            String out = readAll(p.getInputStream());
            p.waitFor();
            int i = out.indexOf("time=");
            if (i >= 0) {
                int j = out.indexOf(" ms", i);
                if (j > i) {
                    double ms = Double.parseDouble(out.substring(i + 5, j).trim());
                    return (int) Math.round(ms);
                }
            }
        } catch (Throwable ignored) {
        }
        return -1;
    }

    private static String readAll(InputStream in) throws Exception {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = in.read(buf)) > 0) {
            bos.write(buf, 0, n);
        }
        in.close();
        return new String(bos.toByteArray(), "UTF-8");
    }

    private static String rate(long bytesPerSecond) {
        if (bytesPerSecond < 1024L) {
            return bytesPerSecond + " B/s";
        }
        double kbps = bytesPerSecond * 8.0 / 1000.0;
        if (kbps < 1000.0) {
            return String.format(Locale.US, "%.1f Kbps", kbps);
        }
        return String.format(Locale.US, "%.2f Mbps", kbps / 1000.0);
    }

    private static String bytes(long b) {
        if (b < 1024L) {
            return b + " B";
        }
        if (b < 1024L * 1024L) {
            return String.format(Locale.US, "%.1f KB", b / 1024.0);
        }
        if (b < 1024L * 1024L * 1024L) {
            return String.format(Locale.US, "%.2f MB", b / (1024.0 * 1024.0));
        }
        return String.format(Locale.US, "%.2f GB", b / (1024.0 * 1024.0 * 1024.0));
    }

    private static TextView row(Context ctx, LinearLayout box, String label) {
        LinearLayout r = new LinearLayout(ctx);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);

        TextView l = new TextView(ctx);
        l.setText(str(ctx, label));
        l.setTextSize(15.0f);
        r.addView(l, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        TextView v = new TextView(ctx);
        v.setText("\u2014");
        v.setTextSize(20.0f);
        v.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        v.setGravity(Gravity.END);
        r.addView(v, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams rp = matchWrap();
        rp.topMargin = dp(ctx, 10);
        box.addView(r, rp);
        return v;
    }

    private static LinearLayout.LayoutParams matchWrap() {
        return new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    private static int dp(Context ctx, int v) {
        return (int) (v * ctx.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static AlertDialog.Builder builder(Context ctx) {
        String[] names = {"Theme.MyTheme.Dialog", "Theme_MyTheme_Dialog"};
        for (int i = 0; i < names.length; i++) {
            int id = ctx.getResources().getIdentifier(names[i], "style",
                    ctx.getPackageName());
            if (id != 0) {
                return new AlertDialog.Builder(ctx, id);
            }
        }
        return new AlertDialog.Builder(ctx, 0x10302d1);
    }

    private static String str(Context ctx, String name) {
        try {
            int id = ctx.getResources().getIdentifier(name, "string",
                    ctx.getPackageName());
            if (id != 0) {
                return ctx.getResources().getString(id);
            }
        } catch (Throwable ignored) {
        }
        return name;
    }

    private static void toast(Context ctx, String msg) {
        try {
            Toast.makeText(ctx, msg, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }
}
