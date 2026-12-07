.class public final Lcom/arcai/netcut/MdTrafficMonitor;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/MdTrafficMonitor$RootShell;,
        Lcom/arcai/netcut/MdTrafficMonitor$Monitor;
    }
.end annotation


# static fields
.field private static final CHAIN_DN:Ljava/lang/String; = "NC_MON_DN"

.field private static final CHAIN_UP:Ljava/lang/String; = "NC_MON_UP"

.field private static final DEV:Ljava/util/regex/Pattern;

.field private static final H:Landroid/os/Handler;

.field private static final IPV4:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 49
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;

    .line 50
    const-string v0, "(?:\\d{1,3}\\.){3}\\d{1,3}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/arcai/netcut/MdTrafficMonitor;->IPV4:Ljava/util/regex/Pattern;

    .line 52
    const-string v0, "dev\\s+(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/arcai/netcut/MdTrafficMonitor;->DEV:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2500(Ljava/lang/String;Ljava/lang/String;)J
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor;->parseChain(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$2600(Ljava/lang/String;)I
    .registers 1

    .line 45
    invoke-static {p0}, Lcom/arcai/netcut/MdTrafficMonitor;->ping(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2700(J)Ljava/lang/String;
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor;->rate(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2800(J)Ljava/lang/String;
    .registers 2

    .line 45
    invoke-static {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor;->bytes(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .registers 1

    .line 45
    sget-object v0, Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;)Ljava/lang/String;
    .registers 1

    .line 45
    invoke-static {p0}, Lcom/arcai/netcut/MdTrafficMonitor;->detectIface(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 45
    invoke-static {p0, p1, p2}, Lcom/arcai/netcut/MdTrafficMonitor;->readInt(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .registers 7

    .line 752
    const-string v0, "Theme.MyTheme.Dialog"

    const-string v1, "Theme_MyTheme_Dialog"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 753
    const/4 v1, 0x0

    :goto_9
    const/4 v2, 0x2

    if-ge v1, v2, :cond_27

    .line 754
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    aget-object v3, v0, v1

    .line 755
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 754
    const-string v5, "style"

    invoke-virtual {v2, v3, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 756
    if-eqz v2, :cond_24

    .line 757
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0

    .line 753
    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 760
    :cond_27
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private static bytes(J)Ljava/lang/String;
    .registers 5

    .line 704
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_1a

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 707
    :cond_1a
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_36

    .line 708
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 710
    :cond_36
    const-wide/32 v0, 0x40000000

    cmp-long v0, p0, v0

    if-gez v0, :cond_52

    .line 711
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 713
    :cond_52
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f GB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static detectIface(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;)Ljava/lang/String;
    .registers 2

    .line 616
    :try_start_0
    const-string v0, "ip route get 1.1.1.1 2>/dev/null | head -n 1"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 617
    sget-object v0, Lcom/arcai/netcut/MdTrafficMonitor;->DEV:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 618
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 619
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 620
    const-string v0, "[A-Za-z0-9_.-]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_21

    if-eqz v0, :cond_20

    .line 621
    return-object p0

    .line 625
    :cond_20
    goto :goto_22

    .line 624
    :catchall_21
    move-exception p0

    .line 626
    :goto_22
    const-string p0, "wlan0"

    return-object p0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 748
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 743
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static parseChain(Ljava/lang/String;Ljava/lang/String;)J
    .registers 8

    .line 641
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    .line 642
    return-wide v0

    .line 644
    :cond_5
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 645
    const/4 v2, 0x0

    :goto_c
    array-length v3, p0

    if-ge v2, v3, :cond_3d

    .line 646
    aget-object v3, p0, v2

    .line 647
    invoke-virtual {v3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_18

    .line 648
    goto :goto_3a

    .line 650
    :cond_18
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\s+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 651
    array-length v4, v3

    const/4 v5, 0x3

    if-lt v4, v5, :cond_3a

    const/4 v4, 0x2

    aget-object v4, v3, v4

    const-string v5, "RETURN"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3a

    .line 653
    const/4 v4, 0x1

    :try_start_32
    aget-object v3, v3, v4

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_38
    .catchall {:try_start_32 .. :try_end_38} :catchall_39

    return-wide p0

    .line 654
    :catchall_39
    move-exception v3

    .line 645
    :cond_3a
    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 658
    :cond_3d
    return-wide v0
.end method

.method private static ping(Ljava/lang/String;)I
    .registers 7

    .line 663
    const-string v0, "1"

    :try_start_2
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "/system/bin/ping"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "-c"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    aput-object v0, v2, v3

    const-string v3, "-W"

    const/4 v5, 0x3

    aput-object v3, v2, v5

    const/4 v3, 0x4

    aput-object v0, v2, v3

    const/4 v0, 0x5

    aput-object p0, v2, v0

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 665
    invoke-virtual {v1, v4}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 666
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 667
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    .line 668
    const-string p0, "time="

    invoke-virtual {v1, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    .line 669
    if-ltz p0, :cond_58

    .line 670
    const-string v2, " ms"

    invoke-virtual {v1, v2, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    .line 671
    if-le v2, p0, :cond_58

    .line 672
    add-int/2addr p0, v0

    invoke-virtual {v1, p0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 673
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0
    :try_end_56
    .catchall {:try_start_2 .. :try_end_56} :catchall_59

    long-to-int p0, v0

    return p0

    .line 677
    :cond_58
    goto :goto_5a

    .line 676
    :catchall_59
    move-exception p0

    .line 678
    :goto_5a
    const/4 p0, -0x1

    return p0
.end method

.method private static rate(J)Ljava/lang/String;
    .registers 5

    .line 693
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_1a

    .line 694
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B/s"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 696
    :cond_1a
    long-to-double p0, p0

    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    mul-double/2addr p0, v0

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p0, v0

    .line 697
    cmpg-double v2, p0, v0

    if-gez v2, :cond_39

    .line 698
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f Kbps"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 700
    :cond_39
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f Mbps"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 682
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 683
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 685
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    .line 686
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 688
    :cond_14
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 689
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method private static readInt(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 631
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cat "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " 2>/dev/null"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 632
    const-string p1, "0"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_33

    const-string p1, "1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_34

    if-eqz p1, :cond_32

    goto :goto_33

    .line 636
    :cond_32
    goto :goto_35

    .line 633
    :cond_33
    :goto_33
    return-object p0

    .line 635
    :catchall_34
    move-exception p0

    .line 637
    :goto_35
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static row(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .line 717
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 718
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 719
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 721
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 722
    invoke-static {p0, p2}, Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 723
    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 724
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p2, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 727
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 728
    const-string v1, "\u2014"

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 729
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 730
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 731
    const v1, 0x800005

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 732
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 736
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 737
    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdTrafficMonitor;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 738
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 739
    return-object p2
.end method

.method public static show(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .registers 18

    .line 59
    move-object v11, p0

    move-object/from16 v3, p2

    if-eqz v11, :cond_12b

    if-eqz p1, :cond_12b

    if-nez v3, :cond_b

    goto/16 :goto_12b

    .line 64
    :cond_b
    iget-object v0, v3, Lcom/arcai/netcut/JNetWorkNode2;->m_sIPStr:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_13

    move-object v0, v1

    goto :goto_19

    :cond_13
    iget-object v0, v3, Lcom/arcai/netcut/JNetWorkNode2;->m_sIPStr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 65
    :goto_19
    sget-object v2, Lcom/arcai/netcut/MdTrafficMonitor;->IPV4:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_2c

    :cond_2b
    move-object v4, v1

    .line 67
    :goto_2c
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3c

    .line 68
    const-string v0, "md_mon_no_ip"

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 69
    return-void

    .line 71
    :cond_3c
    invoke-virtual/range {p2 .. p2}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v0

    .line 72
    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_49

    .line 73
    :cond_48
    move-object v0, v4

    .line 76
    :cond_49
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 77
    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 78
    const/16 v1, 0x14

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdTrafficMonitor;->dp(Landroid/content/Context;I)I

    move-result v1

    .line 79
    const/4 v2, 0x2

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdTrafficMonitor;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v12, v1, v2, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 82
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  \u2022  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 84
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v12, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    const-string v0, "md_mon_ping"

    invoke-static {p0, v12, v0}, Lcom/arcai/netcut/MdTrafficMonitor;->row(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 87
    const-string v0, "md_mon_down"

    invoke-static {p0, v12, v0}, Lcom/arcai/netcut/MdTrafficMonitor;->row(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 88
    const-string v0, "md_mon_up"

    invoke-static {p0, v12, v0}, Lcom/arcai/netcut/MdTrafficMonitor;->row(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 90
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 92
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 93
    const/16 v2, 0xc

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdTrafficMonitor;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 94
    invoke-virtual {v12, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v13, Landroid/widget/Switch;

    invoke-direct {v13, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 97
    const-string v1, "md_mon_switch"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 99
    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/arcai/netcut/MdTrafficMonitor;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 100
    invoke-virtual {v12, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 104
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 105
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdTrafficMonitor;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 106
    invoke-virtual {v12, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v14, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v10, v13

    invoke-direct/range {v0 .. v10}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;-><init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Switch;)V

    .line 111
    new-instance v0, Lcom/arcai/netcut/MdTrafficMonitor$1;

    invoke-direct {v0, v14}, Lcom/arcai/netcut/MdTrafficMonitor$1;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    invoke-virtual {v13, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 125
    invoke-static {p0}, Lcom/arcai/netcut/MdTrafficMonitor;->builder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 126
    const-string v1, "md_mon_title"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 127
    invoke-virtual {v0, v12}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 128
    const-string v1, "md_tools_close"

    invoke-static {p0, v1}, Lcom/arcai/netcut/MdTrafficMonitor;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 129
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 130
    new-instance v1, Lcom/arcai/netcut/MdTrafficMonitor$2;

    invoke-direct {v1, v14}, Lcom/arcai/netcut/MdTrafficMonitor$2;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 136
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 137
    invoke-virtual {v14, v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->bind(Landroid/app/AlertDialog;)V

    .line 138
    return-void

    .line 60
    :cond_12b
    :goto_12b
    return-void
.end method

.method private static str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 765
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    .line 766
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 765
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 767
    if-eqz v0, :cond_19

    .line 768
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1a

    return-object p0

    .line 771
    :cond_19
    goto :goto_1b

    .line 770
    :catchall_1a
    move-exception p0

    .line 772
    :goto_1b
    return-object p1
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 777
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 779
    goto :goto_a

    .line 778
    :catchall_9
    move-exception p0

    .line 780
    :goto_a
    return-void
.end method
