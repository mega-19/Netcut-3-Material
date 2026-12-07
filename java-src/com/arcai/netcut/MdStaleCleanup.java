package com.arcai.netcut;

import android.content.Context;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;

/**
 * Removes leftover per-device monitor rules after the app process was killed
 * while monitoring was active (the device would otherwise stay cut/forwarded).
 *
 * <p>A state file is written by {@link MdTrafficMonitor} before the rules are
 * installed and deleted by its normal cleanup, so the presence of that file at
 * process start means a session never finished. This runs once from
 * {@code JNetCutApp.onCreate()} on a daemon thread and never blocks the UI.</p>
 */
public final class MdStaleCleanup {

    private static final String STATE = "md_mon_state";

    private MdStaleCleanup() {
    }

    public static void run(final Context ctx) {
        if (ctx == null) {
            return;
        }
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                cleanup(ctx);
            }
        }, "MdStaleCleanup");
        t.setDaemon(true);
        t.start();
    }

    private static void cleanup(Context ctx) {
        try {
            File state = new File(ctx.getFilesDir(), STATE);
            if (!state.exists()) {
                return;
            }
            String[] v = readLines(state);
            String ip = v.length > 0 ? validIp(v[0]) : "";
            String iface = v.length > 1 ? validIface(v[1]) : "";
            String fwd = v.length > 2 ? validFlag(v[2]) : "";
            String rall = v.length > 3 ? validFlag(v[3]) : "";
            String rif = v.length > 4 ? validFlag(v[4]) : "";

            String out = runRoot(script(ip, iface, fwd, rall, rif));
            if (out != null && out.indexOf("MD_STALE_DONE") >= 0) {
                //noinspection ResultOfMethodCallIgnored
                state.delete();
            }
        } catch (Throwable ignored) {
        }
    }

    private static String script(String ip, String iface, String fwd,
                                 String rall, String rif) {
        StringBuilder s = new StringBuilder();
        s.append("PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\n");
        s.append("IP='").append(ip).append("'\n");
        s.append("IFACE='").append(iface).append("'\n");
        s.append("if [ -z \"$IP\" ]; then IP=$(iptables -S NC_MON_UP 2>/dev/null | sed -n 's/.*-s \\([0-9.]*\\)\\/32.*/\\1/p' | head -n 1); fi\n");
        s.append("if [ -z \"$IFACE\" ]; then IFACE=$(ip rule 2>/dev/null | grep '^17500:' | sed -n 's/.*iif \\([^ ]*\\).*/\\1/p' | head -n 1); fi\n");
        s.append("while iptables -D FORWARD -j NC_MON_UP 2>/dev/null; do :; done\n");
        s.append("while iptables -D FORWARD -j NC_MON_DN 2>/dev/null; do :; done\n");
        s.append("if [ -n \"$IP\" ]; then\n");
        s.append("  while iptables -D FORWARD -s \"$IP\" -j ACCEPT 2>/dev/null; do :; done\n");
        s.append("  while iptables -D FORWARD -d \"$IP\" -j ACCEPT 2>/dev/null; do :; done\n");
        s.append("  if [ -n \"$IFACE\" ]; then\n");
        s.append("    while iptables -t nat -D POSTROUTING -s \"$IP\" -o \"$IFACE\" -j MASQUERADE 2>/dev/null; do :; done\n");
        s.append("  fi\n");
        s.append("fi\n");
        s.append("iptables -F NC_MON_UP 2>/dev/null\n");
        s.append("iptables -X NC_MON_UP 2>/dev/null\n");
        s.append("iptables -F NC_MON_DN 2>/dev/null\n");
        s.append("iptables -X NC_MON_DN 2>/dev/null\n");
        s.append("while ip rule del pref 17500 2>/dev/null; do :; done\n");
        if (fwd.length() > 0) {
            s.append("echo ").append(fwd).append(" > /proc/sys/net/ipv4/ip_forward\n");
        }
        if (rall.length() > 0) {
            s.append("echo ").append(rall).append(" > /proc/sys/net/ipv4/conf/all/send_redirects\n");
        }
        if (rif.length() > 0) {
            s.append("if [ -n \"$IFACE\" ]; then echo ").append(rif)
                    .append(" > /proc/sys/net/ipv4/conf/$IFACE/send_redirects; fi\n");
        }
        s.append("echo MD_STALE_DONE\n");
        return s.toString();
    }

    private static String runRoot(String script) {
        try {
            Process p = new ProcessBuilder("su", "-c", script)
                    .redirectErrorStream(true).start();
            String out = readAll(p.getInputStream());
            p.waitFor();
            return out;
        } catch (Throwable e) {
            return null;
        }
    }

    private static String validIp(String s) {
        if (s == null) {
            return "";
        }
        String v = s.trim();
        return v.matches("(?:\\d{1,3}\\.){3}\\d{1,3}") ? v : "";
    }

    private static String validIface(String s) {
        if (s == null) {
            return "";
        }
        String v = s.trim();
        return v.matches("[A-Za-z0-9_.-]+") ? v : "";
    }

    private static String validFlag(String s) {
        if (s == null) {
            return "";
        }
        String v = s.trim();
        return ("0".equals(v) || "1".equals(v)) ? v : "";
    }

    private static String[] readLines(File f) throws Exception {
        FileInputStream in = new FileInputStream(f);
        String text = readAll(in);
        return text.split("\\r?\\n");
    }

    private static String readAll(InputStream in) throws Exception {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] buf = new byte[1024];
        int n;
        while ((n = in.read(buf)) > 0) {
            bos.write(buf, 0, n);
        }
        in.close();
        return new String(bos.toByteArray(), "UTF-8");
    }
}
