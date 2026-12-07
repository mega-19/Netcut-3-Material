.class public final Lcom/arcai/netcut/MdAdvTools;
.super Ljava/lang/Object;
.source "MdAdvTools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/MdAdvTools$Rule;,
        Lcom/arcai/netcut/MdAdvTools$RootTask;,
        Lcom/arcai/netcut/MdAdvTools$MenuAction;,
        Lcom/arcai/netcut/MdAdvTools$DayZAction;,
        Lcom/arcai/netcut/MdAdvTools$DnsAction;,
        Lcom/arcai/netcut/MdAdvTools$Callback;,
        Lcom/arcai/netcut/MdAdvTools$DnsProxy;,
        Lcom/arcai/netcut/MdAdvTools$TcRebuild;,
        Lcom/arcai/netcut/MdAdvTools$StopAllTask;,
        Lcom/arcai/netcut/MdAdvTools$GateTask;,
        Lcom/arcai/netcut/MdAdvTools$CutTask;,
        Lcom/arcai/netcut/MdAdvTools$RootRunner;,
        Lcom/arcai/netcut/MdAdvTools$CallbackPost;,
        Lcom/arcai/netcut/MdAdvTools$DnsLoop;,
        Lcom/arcai/netcut/MdAdvTools$DayZExpire;,
        Lcom/arcai/netcut/MdAdvTools$RootResult;
    }
.end annotation


# static fields
.field private static final DAYZ_PORTS:[Ljava/lang/String;

.field private static DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy; = null

.field private static final H:Landroid/os/Handler;

.field private static final IFACE_INDEX_START:I = 0x14

.field private static final ROOT:Ljava/util/concurrent/ExecutorService;

.field private static final RULES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/MdAdvTools$Rule;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "MdAdvTools"

.field private static capPath:Ljava/lang/String;

.field private static capRunning:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/arcai/netcut/MdAdvTools;->ROOT:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/arcai/netcut/MdAdvTools;->RULES:Ljava/util/Map;

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "2302:2402"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "27015:27050"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "8766"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "3074"

    aput-object v2, v0, v1

    sput-object v0, Lcom/arcai/netcut/MdAdvTools;->DAYZ_PORTS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->rootOk()Z

    move-result v0

    return v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->rulesDialog(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1100(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toggleWebApi(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->matrix(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1300(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools;->rule(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->applyDayZ(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    return-void
.end method

.method static synthetic access$1600()V
    .locals 0

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->removeDnsRedirect()V

    return-void
.end method

.method static synthetic access$1700()V
    .locals 0

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->stopDnsIfUnused()V

    return-void
.end method

.method static synthetic access$1800()V
    .locals 0

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->rebuildTc()V

    return-void
.end method

.method static synthetic access$1900(Ljava/lang/String;I)I
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->parseInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2000(III)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools;->clamp(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$2200()Z
    .locals 1

    sget-boolean v0, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    return v0
.end method

.method static synthetic access$2202(Z)Z
    .locals 0

    sput-boolean p0, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    return p0
.end method

.method static synthetic access$2300()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/arcai/netcut/MdAdvTools;->capPath:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2400(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->stopAll(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$2600(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools;->simple(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools;->menu(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toggleGate(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->lagDialog(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    return-void
.end method

.method static synthetic access$700(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->speedDialog(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    return-void
.end method

.method static synthetic access$800(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toggleDns(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    return-void
.end method

.method static synthetic access$900(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->toggleCapture(Landroid/content/Context;)V

    return-void
.end method

.method private static addLabel(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p0, p2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdAdvTools;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static apiDayZ(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->ensureGate(Lcom/arcai/netcut/MdAdvTools$Rule;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->applyDayZ(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->applyDayZ(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    :goto_0
    return-void
.end method

.method static apiDns(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 3

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->ensureGate(Lcom/arcai/netcut/MdAdvTools$Rule;)V

    iget-boolean p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    if-nez p1, :cond_3

    iput-boolean v0, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->startDns()V

    const-string p0, "iptables -t nat -I PREROUTING 1 -p udp --dport 53 -j REDIRECT --to-ports 5353\n"

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    nop

    sget-object p0, Lcom/arcai/netcut/MdAdvTools;->RULES:Ljava/util/Map;

    monitor-enter p0

    :try_start_0
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-boolean v2, v2, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    :cond_1
    goto :goto_0

    :cond_2
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_3

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->removeDnsRedirect()V

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->stopDnsIfUnused()V

    :cond_3
    :goto_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method static apiFindNode(Lcom/arcai/netcut/JNetCutDriver2;Ljava/lang/String;)Lcom/arcai/netcut/JNetWorkNode2;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_3

    :cond_0
    invoke-static {p1}, Lcom/arcai/netcut/MdAdvTools;->normMac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :try_start_0
    const-class v1, Lcom/arcai/netcut/JNetCutDriver2;

    const-string v2, "m_Items_NetworksUsers"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "m_Items"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_4

    check-cast p0, Ljava/util/List;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/arcai/netcut/JNetWorkNode2;

    if-eqz v3, :cond_2

    check-cast v2, Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/arcai/netcut/MdAdvTools;->normMac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    monitor-exit p0

    return-object v2

    :cond_2
    goto :goto_0

    :cond_3
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_4
    :goto_1
    goto :goto_2

    :catchall_1
    move-exception p0

    const-string p1, "MdAdvTools"

    const-string v1, "findNode"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-object v0

    :cond_5
    :goto_3
    return-object v0
.end method

.method static apiGate(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->postGate(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    if-nez p1, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    iput p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    iput p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    iput-boolean p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    iput-boolean p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->removeDnsRedirect()V

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->stopDnsIfUnused()V

    sget-object p0, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    new-instance p1, Lcom/arcai/netcut/MdAdvTools$TcRebuild;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/arcai/netcut/MdAdvTools$TcRebuild;-><init>(Lcom/arcai/netcut/MdAdvTools$1;)V

    const-wide/16 v0, 0x190

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method static apiLag(Lcom/arcai/netcut/MdAdvTools$Rule;II)V
    .locals 2

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->ensureGate(Lcom/arcai/netcut/MdAdvTools$Rule;)V

    const/4 v0, 0x0

    const/16 v1, 0x1388

    invoke-static {p1, v0, v1}, Lcom/arcai/netcut/MdAdvTools;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    invoke-static {p2, v0, v1}, Lcom/arcai/netcut/MdAdvTools;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->rebuildTc()V

    return-void
.end method

.method static apiList(Lcom/arcai/netcut/JNetCutDriver2;)Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    const-class v1, Lcom/arcai/netcut/JNetCutDriver2;

    const-string v2, "m_Items_NetworksUsers"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "m_Items"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/util/List;

    if-eqz v1, :cond_3

    check-cast p0, Ljava/util/List;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/arcai/netcut/JNetWorkNode2;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/arcai/netcut/MdAdvTools;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/arcai/netcut/MdAdvTools;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/arcai/netcut/MdAdvTools;->normMac(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->isOffline()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "offline"

    goto :goto_1

    :cond_0
    const-string v2, "online"

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    goto :goto_0

    :cond_2
    monitor-exit p0

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_3
    :goto_2
    goto :goto_3

    :catchall_1
    move-exception p0

    const-string v1, "MdAdvTools"

    const-string v2, "list"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "No devices\n"

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4
    return-object p0
.end method

.method static apiLock(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->postCut(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    return-void
.end method

.method static apiSpeed(Lcom/arcai/netcut/MdAdvTools$Rule;I)V
    .locals 2

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->ensureGate(Lcom/arcai/netcut/MdAdvTools$Rule;)V

    const/4 v0, 0x0

    const v1, 0xf4240

    invoke-static {p1, v0, v1}, Lcom/arcai/netcut/MdAdvTools;->clamp(III)I

    move-result p1

    iput p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->rebuildTc()V

    return-void
.end method

.method static apiStopAll(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$StopAllTask;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdAdvTools$StopAllTask;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static applyDayZ(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 7

    iget-object p0, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->ip:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->DAYZ_PORTS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    const-string v5, "iptables "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz p1, :cond_0

    const-string v6, "-I"

    goto :goto_1

    :cond_0
    const-string v6, "-D"

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " FORWARD "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz p1, :cond_1

    const-string v6, "1 "

    goto :goto_2

    :cond_1
    const-string v6, ""

    :goto_2
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-s "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " -p udp --dport "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " -j DROP 2>/dev/null\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    return-void
.end method

.method private static builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 7

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "Theme.MyTheme.Dialog"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "Theme_MyTheme_Dialog"

    aput-object v4, v1, v2

    nop

    :goto_0
    if-ge v3, v0, :cond_1

    aget-object v2, v1, v3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "style"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v2, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private static clamp(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    return p1

    :cond_0
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private static clearTc()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tc qdisc del dev "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " root 2>/dev/null\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    return-void
.end method

.method public static dns(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 3

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$RootTask;

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$DnsAction;

    invoke-direct {v2, p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools$DnsAction;-><init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    invoke-direct {v1, p0, v2}, Lcom/arcai/netcut/MdAdvTools$RootTask;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static ensureGate(Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 1

    iget-boolean v0, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->postGate(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    :cond_0
    return-void
.end method

.method private static iface()Ljava/lang/String;
    .locals 5

    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/NetworkInterface;

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/InetAddress;

    instance-of v4, v3, Ljava/net/Inet4Address;

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :cond_2
    goto :goto_1

    :cond_3
    goto :goto_0

    :cond_4
    goto :goto_2

    :catchall_0
    move-exception v0

    :goto_2
    const-string v0, "wlan0"

    return-object v0
.end method

.method private static lagDialog(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 7

    const/16 v0, 0x12

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->dp(Landroid/content/Context;I)I

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "md_adv_lag_desc"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "md_adv_lag_in"

    invoke-static {p0, v1, v0}, Lcom/arcai/netcut/MdAdvTools;->addLabel(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    iget v2, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->numberInput(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "md_adv_lag_out"

    invoke-static {p0, v1, v3}, Lcom/arcai/netcut/MdAdvTools;->addLabel(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    iget v4, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->numberInput(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " / "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, v3}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v5, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v0, "md_adv_apply"

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$4;

    invoke-direct {v1, p1, p0, v2, v4}, Lcom/arcai/netcut/MdAdvTools$4;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v5, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v0, "md_adv_remove"

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$5;

    invoke-direct {v1, p1, p0}, Lcom/arcai/netcut/MdAdvTools$5;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;Landroid/content/Context;)V

    invoke-virtual {v5, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "md_tools_cancel"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v5, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static matrix(Landroid/content/Context;)V
    .locals 4

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "md_tools_matrix"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "md_matrix_text"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " | "

    const-string v3, "\n"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "md_tools_ok"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static menu(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 5

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools;->rule(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;

    move-result-object v0

    const/16 v1, 0x9

    new-array v1, v1, [Ljava/lang/String;

    iget-boolean v2, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-eqz v2, :cond_0

    const-string v2, "md_adv_mitm_off"

    goto :goto_0

    :cond_0
    const-string v2, "md_adv_mitm_on"

    :goto_0
    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "md_adv_lag_in"

    invoke-static {p0, v3}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "md_adv_lag_out"

    invoke-static {p0, v3}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "md_adv_speed"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget-boolean v2, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    if-eqz v2, :cond_1

    const-string v2, "md_adv_dns_off"

    goto :goto_1

    :cond_1
    const-string v2, "md_adv_dns_on"

    :goto_1
    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-boolean v2, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    if-eqz v2, :cond_2

    const-string v2, "md_adv_sniff_stop"

    goto :goto_2

    :cond_2
    const-string v2, "md_adv_sniff_start"

    :goto_2
    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    const-string v2, "md_adv_dayz"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    const-string v2, "md_adv_rules"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "md_adv_web_stop"

    goto :goto_3

    :cond_3
    const-string v2, "md_adv_web_start"

    :goto_3
    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    aput-object v2, v1, v3

    const-string v2, "md_tools_matrix"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "md_adv_title"

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2022 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/arcai/netcut/MdAdvTools;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v3, Lcom/arcai/netcut/MdAdvTools$1;

    invoke-direct {v3, p0, v0, p1, p2}, Lcom/arcai/netcut/MdAdvTools$1;-><init>(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "md_tools_close"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v2, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static netemArgs(II)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-lez p0, :cond_0

    const-string v1, "delay "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "ms "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    if-lez p1, :cond_1

    const-string p0, "rate "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    mul-int/lit8 p1, p1, 0x8

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "kbit "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static normMac(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_1

    const/16 v3, 0x39

    if-le v2, v3, :cond_2

    :cond_1
    const/16 v3, 0x41

    if-lt v2, v3, :cond_3

    const/16 v3, 0x46

    if-gt v2, v3, :cond_3

    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static numberInput(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 1

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 p0, 0x2

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private static parseInt(Ljava/lang/String;I)I
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return p1
.end method

.method private static postCut(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 2

    sget-object v0, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$CutTask;

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/MdAdvTools$CutTask;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static postGate(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 2

    sget-object v0, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$GateTask;

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/MdAdvTools$GateTask;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string p0, ""

    return-object p0
.end method

.method private static rebuildTc()V
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Lcom/arcai/netcut/MdAdvTools;->RULES:Ljava/util/Map;

    monitor-enter v2

    :try_start_0
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "tc qdisc del dev "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " root 2>/dev/null\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "tc qdisc add dev "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " root handle 1: htb default 10\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "tc class add dev "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " parent 1: classid 1:10 htb rate 1000mbit\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    nop

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-boolean v4, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    iget v4, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    if-gtz v4, :cond_2

    iget v4, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    if-gtz v4, :cond_2

    iget v4, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    if-gtz v4, :cond_2

    goto :goto_1

    :cond_2
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x14

    add-int/lit8 v5, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    iget v6, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    iget v7, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    invoke-static {v6, v7}, Lcom/arcai/netcut/MdAdvTools;->netemArgs(II)Ljava/lang/String;

    move-result-object v6

    iget v7, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    iget v8, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    invoke-static {v7, v8}, Lcom/arcai/netcut/MdAdvTools;->netemArgs(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_3

    const-string v8, "tc class add dev "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " parent 1: classid 1:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " htb rate 1000mbit\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "tc qdisc add dev "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " parent 1:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " handle "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ": netem "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "tc filter add dev "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " parent 1: protocol ip prio 1 u32 match ip dst "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->ip:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/32 flowid 1:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_4

    const-string v4, "tc class add dev "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " parent 1: classid 1:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " htb rate 1000mbit\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "tc qdisc add dev "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " parent 1:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " handle "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ": netem "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "tc filter add dev "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " parent 1: protocol ip prio 1 u32 match ip src "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v3, v3, Lcom/arcai/netcut/MdAdvTools$Rule;->ip:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/32 flowid 1:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    goto/16 :goto_1

    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method private static removeDnsRedirect()V
    .locals 2

    const-string v0, "iptables -t nat -D PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5353 2>/dev/null\n"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    return-void
.end method

.method private static rootOk()Z
    .locals 3

    nop

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "su"

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-string v2, "id\nexit\n"

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/arcai/netcut/MdAdvTools;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    const-string v2, "uid=0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    return v1

    :catchall_1
    move-exception v1

    nop

    if-eqz v0, :cond_1

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    :cond_1
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private static rule(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;
    .locals 3

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/arcai/netcut/MdAdvTools;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->RULES:Ljava/util/Map;

    monitor-enter v1

    :try_start_0
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/MdAdvTools$Rule;

    if-nez v2, :cond_0

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/arcai/netcut/MdAdvTools$Rule;-><init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;Ljava/lang/String;)V

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static ruleFor(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools;->rule(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;

    move-result-object p0

    return-object p0
.end method

.method private static rulesDialog(Landroid/content/Context;)V
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    nop

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->RULES:Ljava/util/Map;

    monitor-enter v1

    :try_start_0
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0xa

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-boolean v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-nez v7, :cond_0

    iget v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    if-nez v7, :cond_0

    iget v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    if-nez v7, :cond_0

    iget v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    nop

    iget-object v4, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v4}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/arcai/netcut/MdAdvTools;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "  "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->ip:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v4, "md_adv_mitm"

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ": "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-eqz v7, :cond_1

    const-string v7, "md_adv_active"

    goto :goto_1

    :cond_1
    const-string v7, "md_adv_inactive"

    :goto_1
    invoke-static {p0, v7}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v4, "md_adv_lag_in"

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ": "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " ms\n"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "md_adv_lag_out"

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ": "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " ms\n"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "md_adv_rate"

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ": "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v7, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " kb/s\n"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    if-eqz v4, :cond_2

    const-string v4, "md_adv_dns_on"

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    iget-boolean v4, v5, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    if-eqz v4, :cond_3

    const-string v4, "md_adv_dayz"

    invoke-static {p0, v4}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    goto/16 :goto_0

    :cond_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "md_adv_sniffing"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    if-eqz v2, :cond_5

    const-string v2, "md_adv_active"

    goto :goto_2

    :cond_5
    const-string v2, "md_adv_inactive"

    :goto_2
    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    if-eqz v1, :cond_6

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->capPath:Ljava/lang/String;

    if-eqz v1, :cond_6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/arcai/netcut/MdAdvTools;->capPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    if-nez v4, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "md_adv_none"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "md_adv_rules_title"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v0, "md_adv_stop_all"

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$9;

    invoke-direct {v2, p0}, Lcom/arcai/netcut/MdAdvTools$9;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v0, "md_tools_close"

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {v1, p0, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :goto_3
    throw p0

    :goto_4
    goto :goto_3
.end method

.method private static runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V
    .locals 2

    sget-object v0, Lcom/arcai/netcut/MdAdvTools;->ROOT:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$RootRunner;

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/MdAdvTools$RootRunner;-><init>(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method public static show(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 3

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$RootTask;

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$MenuAction;

    invoke-direct {v2, p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools$MenuAction;-><init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    invoke-direct {v1, p0, v2}, Lcom/arcai/netcut/MdAdvTools$RootTask;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static simple(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string p1, "md_tools_ok"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static speedDialog(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 4

    const/16 v0, 0x12

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->dp(Landroid/content/Context;I)I

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "md_adv_speed_desc"

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->numberInput(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "md_adv_speed"

    invoke-static {p0, v3}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v1, "md_adv_apply"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/arcai/netcut/MdAdvTools$6;

    invoke-direct {v3, p1, p0, v0}, Lcom/arcai/netcut/MdAdvTools$6;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;Landroid/content/Context;Landroid/widget/EditText;)V

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v0, "md_adv_remove"

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$7;

    invoke-direct {v1, p1, p0}, Lcom/arcai/netcut/MdAdvTools$7;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;Landroid/content/Context;)V

    invoke-virtual {v2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "md_tools_cancel"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v2, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static startDayZ(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 3

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$RootTask;

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$DayZAction;

    invoke-direct {v2, p0, p1, p2}, Lcom/arcai/netcut/MdAdvTools$DayZAction;-><init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    invoke-direct {v1, p0, v2}, Lcom/arcai/netcut/MdAdvTools$RootTask;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static declared-synchronized startDns()V
    .locals 4

    const-class v0, Lcom/arcai/netcut/MdAdvTools;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    :try_start_1
    new-instance v1, Lcom/arcai/netcut/MdAdvTools$DnsProxy;

    invoke-direct {v1}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;-><init>()V

    sput-object v1, Lcom/arcai/netcut/MdAdvTools;->DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy;

    invoke-virtual {v1}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "MdAdvTools"

    const-string v3, "dns start"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    sput-object v1, Lcom/arcai/netcut/MdAdvTools;->DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static stopAll(Landroid/content/Context;)V
    .locals 11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->RULES:Ljava/util/Map;

    monitor-enter v1

    :try_start_0
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/MdAdvTools$Rule;

    sget-object v3, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    new-instance v4, Lcom/arcai/netcut/MdAdvTools$10;

    invoke-direct {v4, v2}, Lcom/arcai/netcut/MdAdvTools$10;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    const-string v1, "killall tcpdump 2>/dev/null\n"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->removeDnsRedirect()V

    const-class v3, Lcom/arcai/netcut/MdAdvTools;

    monitor-enter v3

    :try_start_1
    sget-object v4, Lcom/arcai/netcut/MdAdvTools;->DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy;

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->stop()V

    sput-object v2, Lcom/arcai/netcut/MdAdvTools;->DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy;

    :cond_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/arcai/netcut/MdAdvTools$Rule;

    sget-object v5, Lcom/arcai/netcut/MdAdvTools;->DAYZ_PORTS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v6, :cond_2

    aget-object v8, v5, v7

    const-string v9, "iptables -D FORWARD -s "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v4, Lcom/arcai/netcut/MdAdvTools$Rule;->ip:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " -p udp --dport "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " -j DROP 2>/dev/null\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    goto :goto_1

    :cond_3
    const-string v0, "tc qdisc del dev "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " root 2>/dev/null\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    const-string v0, "md_adv_stopped_all"

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :goto_3
    throw p0

    :goto_4
    goto :goto_3
.end method

.method private static stopDayZ(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 0

    iget-boolean p0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    iput-boolean p0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    invoke-static {p1, p0}, Lcom/arcai/netcut/MdAdvTools;->applyDayZ(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    return-void
.end method

.method private static declared-synchronized stopDnsIfUnused()V
    .locals 5

    const-class v0, Lcom/arcai/netcut/MdAdvTools;

    monitor-enter v0

    nop

    :try_start_0
    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->RULES:Ljava/util/Map;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-boolean v4, v4, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    if-eqz v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    goto :goto_0

    :cond_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_2

    :try_start_2
    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->stop()V

    const/4 v1, 0x0

    sput-object v1, Lcom/arcai/netcut/MdAdvTools;->DNS:Lcom/arcai/netcut/MdAdvTools$DnsProxy;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v2

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v1

    monitor-exit v0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method private static str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method private static toggleCapture(Landroid/content/Context;)V
    .locals 3

    sget-boolean v0, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/arcai/netcut/MdAdvTools;->capRunning:Z

    const-string v0, "killall tcpdump 2>/dev/null\n"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "md_adv_sniff_saved"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->capPath:Ljava/lang/String;

    invoke-static {v1}, Lcom/arcai/netcut/MdAdvTools;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/sdcard/Download/NetCut/netcut_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".pcap"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcai/netcut/MdAdvTools;->capPath:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mkdir -p /sdcard/Download/NetCut\nsetsid tcpdump -i "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->iface()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -n -s 0 -w "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->capPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " >/dev/null 2>&1 &\necho STARTED\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$8;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdAdvTools$8;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    return-void
.end method

.method private static toggleDns(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 1

    iget-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-nez v0, :cond_0

    const-string p1, "md_adv_need_mitm"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->removeDnsRedirect()V

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->stopDnsIfUnused()V

    const-string p1, "md_adv_removed"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->startDns()V

    const-string p1, "iptables -t nat -I PREROUTING 1 -p udp --dport 53 -j REDIRECT --to-ports 5353\n"

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/arcai/netcut/MdAdvTools;->runRootAsync(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V

    const-string p1, "md_adv_applied"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static toggleGate(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 4

    iget-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    iget-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    sget-object v1, Lcom/arcai/netcut/MdAdvTools;->H:Landroid/os/Handler;

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$2;

    invoke-direct {v2, p1, v0}, Lcom/arcai/netcut/MdAdvTools$2;-><init>(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    iput v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    iput v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->kbps:I

    iput-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->dns:Z

    iput-boolean v0, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    new-instance p1, Lcom/arcai/netcut/MdAdvTools$3;

    invoke-direct {p1}, Lcom/arcai/netcut/MdAdvTools$3;-><init>()V

    const-wide/16 v2, 0x190

    invoke-virtual {v1, p1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-string p1, "md_adv_mitm_stopped"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "md_adv_mitm_started"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static toggleWebApi(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 3

    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->stop()V

    const-string p1, "md_adv_web_off"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p0, p1}, Lcom/arcai/netcut/MdWebApi;->start(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "md_adv_web_on"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->localIp()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p1, "md_adv_error"

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcai/netcut/MdAdvTools;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
