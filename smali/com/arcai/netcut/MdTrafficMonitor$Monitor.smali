.class final Lcom/arcai/netcut/MdTrafficMonitor$Monitor;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdTrafficMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Monitor"
.end annotation


# static fields
.field private static final STATE_FILE:Ljava/lang/String; = "md_mon_state"


# instance fields
.field private final ctx:Landroid/content/Context;

.field cutOn:Z

.field private final drv:Lcom/arcai/netcut/JNetCutDriver2;

.field guard:Z

.field private iface:Ljava/lang/String;

.field private final ip:Ljava/lang/String;

.field private lastDn:J

.field private lastUp:J

.field private final node:Lcom/arcai/netcut/JNetWorkNode2;

.field private origForward:Ljava/lang/String;

.field private origRedirectAll:Ljava/lang/String;

.field private origRedirectIface:Ljava/lang/String;

.field private phase:I

.field volatile rulesInstalled:Z

.field volatile running:Z

.field private shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

.field private final sw:Landroid/widget/Switch;

.field private ticks:I

.field private final tvDown:Landroid/widget/TextView;

.field private final tvPing:Landroid/widget/TextView;

.field private final tvState:Landroid/widget/TextView;

.field private final tvTotal:Landroid/widget/TextView;

.field private final tvUp:Landroid/widget/TextView;

.field volatile want:Z

.field private worker:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;)V
    .registers 13

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    const-string v0, "wlan0"

    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    .line 226
    const-string v0, "1"

    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origForward:Ljava/lang/String;

    .line 227
    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectAll:Ljava/lang/String;

    .line 228
    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectIface:Ljava/lang/String;

    .line 230
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastUp:J

    .line 231
    iput-wide v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastDn:J

    .line 237
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ctx:Landroid/content/Context;

    .line 238
    iput-object p2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    .line 239
    iput-object p3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->node:Lcom/arcai/netcut/JNetWorkNode2;

    .line 240
    iput-object p4, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    .line 241
    iput-object p5, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvPing:Landroid/widget/TextView;

    .line 242
    iput-object p6, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvDown:Landroid/widget/TextView;

    .line 243
    iput-object p7, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvUp:Landroid/widget/TextView;

    .line 244
    iput-object p8, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvTotal:Landroid/widget/TextView;

    .line 245
    iput-object p9, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvState:Landroid/widget/TextView;

    .line 246
    iput-object p10, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;

    .line 247
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "md_mon_total"

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {p1, p3}, Lcom/arcai/netcut/MdTrafficMonitor;->access$000(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ": \u2193 0 B   \u2191 0 B"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p8, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    const-string p2, "md_mon_off"

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {p1, p2}, Lcom/arcai/netcut/MdTrafficMonitor;->access$000(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p9, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 249
    return-void
.end method

.method static synthetic access$100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectAll:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$102(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Lcom/arcai/netcut/MdTrafficMonitor$RootShell;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    return-object p1
.end method

.method static synthetic access$1102(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectIface:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V
    .registers 1

    .line 202
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->writeState()V

    return-void
.end method

.method static synthetic access$1300(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Ljava/lang/String;
    .registers 1

    .line 202
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->installScript()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1402(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;I)I
    .registers 2

    .line 202
    iput p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I

    return p1
.end method

.method static synthetic access$1502(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;J)J
    .registers 3

    .line 202
    iput-wide p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastUp:J

    return-wide p1
.end method

.method static synthetic access$1602(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;J)J
    .registers 3

    .line 202
    iput-wide p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastDn:J

    return-wide p1
.end method

.method static synthetic access$1702(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;I)I
    .registers 2

    .line 202
    iput p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ticks:I

    return p1
.end method

.method static synthetic access$1800(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/Switch;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Z)V
    .registers 2

    .line 202
    invoke-direct {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setChecked(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)V
    .registers 2

    .line 202
    invoke-direct {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)V
    .registers 2

    .line 202
    invoke-direct {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Ljava/lang/Thread;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->worker:Ljava/lang/Thread;

    return-object p0
.end method

.method static synthetic access$2102(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/Thread;)Ljava/lang/Thread;
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->worker:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/JNetWorkNode2;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->node:Lcom/arcai/netcut/JNetWorkNode2;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/JNetCutDriver2;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V
    .registers 1

    .line 202
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->resetNow()V

    return-void
.end method

.method static synthetic access$2900(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvDown:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvUp:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvTotal:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvPing:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V
    .registers 1

    .line 202
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cleanupQuiet()V

    return-void
.end method

.method static synthetic access$500(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V
    .registers 1

    .line 202
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->resetLater()V

    return-void
.end method

.method static synthetic access$600(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Ljava/lang/String;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$602(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$802(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 202
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origForward:Ljava/lang/String;

    return-object p1
.end method

.method private declared-synchronized cleanupQuiet()V
    .registers 3

    monitor-enter p0

    .line 399
    :try_start_1
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_30

    if-eqz v0, :cond_16

    .line 401
    :try_start_5
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cleanupScript()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_d

    .line 403
    goto :goto_e

    .line 402
    :catchall_d
    move-exception v0

    .line 404
    :goto_e
    :try_start_e
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    invoke-virtual {v0}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->close()V

    .line 405
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    .line 407
    :cond_16
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->clearState()V

    .line 408
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->rulesInstalled:Z

    .line 409
    iget-boolean v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cutOn:Z

    if-eqz v1, :cond_2e

    .line 410
    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cutOn:Z

    .line 411
    # getter for: Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$3;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$3;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2e
    .catchall {:try_start_e .. :try_end_2e} :catchall_30

    .line 421
    :cond_2e
    monitor-exit p0

    return-void

    .line 398
    :catchall_30
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private cleanupScript()Ljava/lang/String;
    .registers 4

    .line 594
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\nwhile iptables -D FORWARD -j NC_MON_UP 2>/dev/null; do :; done\nwhile iptables -D FORWARD -j NC_MON_DN 2>/dev/null; do :; done\nwhile iptables -D FORWARD -s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT 2>/dev/null; do :; done\nwhile iptables -D FORWARD -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT 2>/dev/null; do :; done\niptables -F "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NC_MON_UP"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " 2>/dev/null\niptables -X "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>/dev/null\niptables -F "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NC_MON_DN"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>/dev/null\nwhile iptables -t nat -D POSTROUTING -s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -o "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j MASQUERADE 2>/dev/null; do :; done\nip rule del iif "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " lookup "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pref 17500 2>/dev/null\necho "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origForward:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " > /proc/sys/net/ipv4/ip_forward\necho "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectAll:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " > /proc/sys/net/ipv4/conf/all/send_redirects\necho "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectIface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " > /proc/sys/net/ipv4/conf/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/send_redirects\necho NC_MON_STOP\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clearState()V
    .registers 4

    .line 444
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "md_mon_state"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 446
    goto :goto_12

    .line 445
    :catchall_11
    move-exception v0

    .line 447
    :goto_12
    return-void
.end method

.method private fail(Ljava/lang/String;)V
    .registers 4

    .line 450
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->want:Z

    .line 451
    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->running:Z

    .line 452
    iput v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I

    .line 453
    invoke-direct {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setChecked(Z)V

    .line 454
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 455
    invoke-direct {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V

    .line 456
    return-void
.end method

.method private installScript()Ljava/lang/String;
    .registers 5

    .line 556
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\niptables -N NC_MON_UP 2>/dev/null\niptables -N NC_MON_DN 2>/dev/null\niptables -F NC_MON_UP 2>/dev/null\niptables -F NC_MON_DN 2>/dev/null\niptables -A NC_MON_UP -s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j RETURN\niptables -A "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NC_MON_DN"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " -d "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " -j RETURN\nwhile iptables -D FORWARD -j "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "NC_MON_UP"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " 2>/dev/null; do :; done\nwhile iptables -D FORWARD -j "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " 2>/dev/null; do :; done\nwhile iptables -D FORWARD -s "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " -j ACCEPT 2>/dev/null; do :; done\nwhile iptables -D FORWARD -d "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " -j ACCEPT 2>/dev/null; do :; done\niptables -I FORWARD 1 -j "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\niptables -I FORWARD 2 -j "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\niptables -I FORWARD 3 -s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT\niptables -I FORWARD 4 -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT\nwhile iptables -t nat -D POSTROUTING -s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -o "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " -j MASQUERADE 2>/dev/null; do :; done\niptables -t nat -I POSTROUTING 1 -s "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j MASQUERADE\necho 1 > /proc/sys/net/ipv4/ip_forward\necho 0 > /proc/sys/net/ipv4/conf/all/send_redirects\necho 0 > /proc/sys/net/ipv4/conf/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/send_redirects\nip rule del iif "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " lookup "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pref 17500 2>/dev/null\nip rule add iif "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pref 17500\necho NC_MON_OK\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private reassertScript()Ljava/lang/String;
    .registers 3

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\nwhile iptables -D FORWARD -j NC_MON_UP 2>/dev/null; do :; done\nwhile iptables -D FORWARD -j NC_MON_DN 2>/dev/null; do :; done\nwhile iptables -D FORWARD -s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT 2>/dev/null; do :; done\nwhile iptables -D FORWARD -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT 2>/dev/null; do :; done\niptables -I FORWARD 1 -j "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NC_MON_UP"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\niptables -I FORWARD 2 -j "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "NC_MON_DN"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\niptables -I FORWARD 3 -s "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT\niptables -I FORWARD 4 -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -j ACCEPT\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private resetLater()V
    .registers 3

    .line 459
    # getter for: Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$4;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$4;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 465
    return-void
.end method

.method private resetNow()V
    .registers 5

    .line 468
    const/4 v0, 0x0

    iput v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I

    .line 469
    invoke-direct {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setChecked(Z)V

    .line 470
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 471
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvPing:Landroid/widget/TextView;

    const-string v1, "\u2014"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 472
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvDown:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 473
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvUp:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 474
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvTotal:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ctx:Landroid/content/Context;

    const-string v3, "md_mon_total"

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2, v3}, Lcom/arcai/netcut/MdTrafficMonitor;->access$000(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": \u2193 0 B   \u2191 0 B"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
    const-string v0, "md_mon_off"

    invoke-direct {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V

    .line 476
    return-void
.end method

.method private setChecked(Z)V
    .registers 3

    .line 483
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->guard:Z

    .line 484
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 485
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->guard:Z

    .line 486
    return-void
.end method

.method private setState(Ljava/lang/String;)V
    .registers 4

    .line 479
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvState:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ctx:Landroid/content/Context;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, p1}, Lcom/arcai/netcut/MdTrafficMonitor;->access$000(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    return-void
.end method

.method private writeState()V
    .registers 5

    .line 428
    const-string v0, "\n"

    :try_start_2
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "md_mon_state"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 429
    new-instance v2, Ljava/io/FileWriter;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_5d

    .line 431
    :try_start_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origForward:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectAll:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectIface:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_15 .. :try_end_53} :catchall_58

    .line 434
    :try_start_53
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 435
    nop

    .line 437
    goto :goto_5e

    .line 434
    :catchall_58
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V

    .line 435
    throw v0
    :try_end_5d
    .catchall {:try_start_53 .. :try_end_5d} :catchall_5d

    .line 436
    :catchall_5d
    move-exception v0

    .line 438
    :goto_5e
    return-void
.end method


# virtual methods
.method bind(Landroid/app/AlertDialog;)V
    .registers 2

    .line 253
    return-void
.end method

.method public run()V
    .registers 14

    .line 490
    nop

    :goto_1
    iget-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->running:Z

    if-eqz v0, :cond_e6

    .line 491
    nop

    .line 492
    nop

    .line 493
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    .line 495
    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_5a

    .line 496
    :try_start_e
    const-string v4, "iptables -n -v -x -L NC_MON_UP 2>/dev/null; echo @@; iptables -n -v -x -L NC_MON_DN 2>/dev/null; echo @@; iptables -S FORWARD 2>/dev/null | grep \'^-A\' | head -n 1"

    invoke-virtual {v0, v4}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 499
    const-string v5, "@@"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 500
    array-length v5, v4
    :try_end_1b
    .catchall {:try_start_e .. :try_end_1b} :catchall_56

    const-string v6, ""

    if-lez v5, :cond_23

    const/4 v5, 0x0

    :try_start_20
    aget-object v5, v4, v5

    goto :goto_24

    :cond_23
    move-object v5, v6

    :goto_24
    iget-object v7, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->parseChain(Ljava/lang/String;Ljava/lang/String;)J
    invoke-static {v5, v7}, Lcom/arcai/netcut/MdTrafficMonitor;->access$2500(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v7
    :try_end_2a
    .catchall {:try_start_20 .. :try_end_2a} :catchall_56

    .line 501
    :try_start_2a
    array-length v5, v4

    if-le v5, v1, :cond_30

    aget-object v5, v4, v1

    goto :goto_31

    :cond_30
    move-object v5, v6

    :goto_31
    iget-object v9, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->parseChain(Ljava/lang/String;Ljava/lang/String;)J
    invoke-static {v5, v9}, Lcom/arcai/netcut/MdTrafficMonitor;->access$2500(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v9
    :try_end_37
    .catchall {:try_start_2a .. :try_end_37} :catchall_53

    .line 502
    :try_start_37
    array-length v5, v4

    const/4 v11, 0x2

    if-le v5, v11, :cond_41

    aget-object v4, v4, v11

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 503
    :cond_41
    const-string v4, "-j NC_MON_UP"

    invoke-virtual {v6, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5c

    .line 504
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->reassertScript()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;
    :try_end_50
    .catchall {:try_start_37 .. :try_end_50} :catchall_51

    goto :goto_5c

    .line 507
    :catchall_51
    move-exception v0

    goto :goto_5d

    :catchall_53
    move-exception v0

    move-wide v9, v2

    goto :goto_5d

    :catchall_56
    move-exception v0

    move-wide v7, v2

    move-wide v9, v7

    goto :goto_5d

    .line 495
    :cond_5a
    move-wide v7, v2

    move-wide v9, v7

    .line 508
    :cond_5c
    :goto_5c
    nop

    .line 510
    :goto_5d
    iget-wide v4, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastUp:J

    cmp-long v0, v4, v2

    if-gez v0, :cond_65

    move-wide v4, v2

    goto :goto_6b

    :cond_65
    sub-long v4, v7, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 511
    :goto_6b
    iget-wide v11, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastDn:J

    cmp-long v0, v11, v2

    if-gez v0, :cond_72

    goto :goto_78

    :cond_72
    sub-long v11, v9, v11

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 512
    :goto_78
    iput-wide v7, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastUp:J

    .line 513
    iput-wide v9, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastDn:J

    .line 515
    nop

    .line 516
    iget v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ticks:I

    rem-int/lit8 v0, v0, 0x5

    if-nez v0, :cond_8c

    .line 518
    :try_start_83
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ip:Ljava/lang/String;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->ping(Ljava/lang/String;)I
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor;->access$2600(Ljava/lang/String;)I

    move-result v0
    :try_end_89
    .catchall {:try_start_83 .. :try_end_89} :catchall_8b

    .line 520
    move v6, v0

    goto :goto_8f

    .line 519
    :catchall_8b
    move-exception v0

    .line 522
    :cond_8c
    const/high16 v0, -0x80000000

    move v6, v0

    :goto_8f
    iget v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ticks:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ticks:I

    .line 524
    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->rate(J)Ljava/lang/String;
    invoke-static {v2, v3}, Lcom/arcai/netcut/MdTrafficMonitor;->access$2700(J)Ljava/lang/String;

    move-result-object v3

    .line 525
    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->rate(J)Ljava/lang/String;
    invoke-static {v4, v5}, Lcom/arcai/netcut/MdTrafficMonitor;->access$2700(J)Ljava/lang/String;

    move-result-object v4

    .line 526
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ctx:Landroid/content/Context;

    const-string v2, "md_mon_total"

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor;->access$000(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": \u2193 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 527
    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->bytes(J)Ljava/lang/String;
    invoke-static {v9, v10}, Lcom/arcai/netcut/MdTrafficMonitor;->access$2800(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "   \u2191 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->bytes(J)Ljava/lang/String;
    invoke-static {v7, v8}, Lcom/arcai/netcut/MdTrafficMonitor;->access$2800(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 528
    nop

    .line 530
    # getter for: Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v7, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 548
    const-wide/16 v0, 0x3e8

    :try_start_de
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e1
    .catch Ljava/lang/InterruptedException; {:try_start_de .. :try_end_e1} :catch_e4

    .line 551
    nop

    .line 552
    goto/16 :goto_1

    .line 549
    :catch_e4
    move-exception v0

    .line 550
    nop

    .line 553
    :cond_e6
    return-void
.end method

.method start()V
    .registers 4

    .line 256
    iget v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I

    if-eqz v0, :cond_5

    .line 257
    return-void

    .line 259
    :cond_5
    const/4 v0, 0x1

    iput v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I

    .line 260
    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->want:Z

    .line 261
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 262
    const-string v1, "md_mon_starting"

    invoke-direct {p0, v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V

    .line 265
    :try_start_15
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v1, v2, v0}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V

    .line 266
    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cutOn:Z
    :try_end_1e
    .catchall {:try_start_15 .. :try_end_1e} :catchall_1f

    .line 268
    goto :goto_20

    .line 267
    :catchall_1f
    move-exception v1

    .line 270
    :goto_20
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    invoke-direct {v2, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 355
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 356
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 357
    return-void
.end method

.method stop()V
    .registers 6

    .line 360
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->want:Z

    .line 361
    iget v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I

    const/4 v2, 0x1

    if-nez v1, :cond_16

    .line 362
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 363
    invoke-direct {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setChecked(Z)V

    .line 364
    const-string v0, "md_mon_off"

    invoke-direct {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V

    .line 365
    return-void

    .line 367
    :cond_16
    const-string v3, "md_mon_stopping"

    if-ne v1, v2, :cond_1e

    .line 369
    invoke-direct {p0, v3}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V

    .line 370
    return-void

    .line 372
    :cond_1e
    const/4 v4, 0x3

    if-ne v1, v4, :cond_22

    .line 373
    return-void

    .line 375
    :cond_22
    iget-boolean v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->running:Z

    if-nez v1, :cond_31

    iget-boolean v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cutOn:Z

    if-nez v1, :cond_31

    iget-boolean v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->rulesInstalled:Z

    if-eqz v1, :cond_2f

    goto :goto_31

    :cond_2f
    move v1, v0

    goto :goto_32

    :cond_31
    :goto_31
    move v1, v2

    .line 376
    :goto_32
    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->running:Z

    .line 377
    iput v4, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I

    .line 378
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_40

    .line 379
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 380
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->worker:Ljava/lang/Thread;

    .line 382
    :cond_40
    if-nez v1, :cond_46

    .line 383
    invoke-direct {p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->resetNow()V

    .line 384
    return-void

    .line 386
    :cond_46
    invoke-direct {p0, v3}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V

    .line 387
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$2;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$2;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 394
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 395
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 396
    return-void
.end method
