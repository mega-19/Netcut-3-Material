.class public final Lcom/arcai/netcut/MdStaleCleanup;
.super Ljava/lang/Object;
.source "MdStaleCleanup.java"


# static fields
.field private static final STATE:Ljava/lang/String; = "md_mon_state"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)V
    .registers 1

    .line 19
    invoke-static {p0}, Lcom/arcai/netcut/MdStaleCleanup;->cleanup(Landroid/content/Context;)V

    return-void
.end method

.method private static cleanup(Landroid/content/Context;)V
    .registers 9

    .line 42
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "md_mon_state"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_12

    .line 44
    return-void

    .line 46
    :cond_12
    invoke-static {v0}, Lcom/arcai/netcut/MdStaleCleanup;->readLines(Ljava/io/File;)[Ljava/lang/String;

    move-result-object p0

    .line 47
    array-length v1, p0
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_68

    const-string v2, ""

    if-lez v1, :cond_23

    const/4 v1, 0x0

    :try_start_1c
    aget-object v1, p0, v1

    invoke-static {v1}, Lcom/arcai/netcut/MdStaleCleanup;->validIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_24

    :cond_23
    move-object v1, v2

    .line 48
    :goto_24
    array-length v3, p0

    const/4 v4, 0x1

    if-le v3, v4, :cond_2f

    aget-object v3, p0, v4

    invoke-static {v3}, Lcom/arcai/netcut/MdStaleCleanup;->validIface(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_30

    :cond_2f
    move-object v3, v2

    .line 49
    :goto_30
    array-length v4, p0

    const/4 v5, 0x2

    if-le v4, v5, :cond_3b

    aget-object v4, p0, v5

    invoke-static {v4}, Lcom/arcai/netcut/MdStaleCleanup;->validFlag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_3c

    :cond_3b
    move-object v4, v2

    .line 50
    :goto_3c
    array-length v5, p0

    const/4 v6, 0x3

    if-le v5, v6, :cond_47

    aget-object v5, p0, v6

    invoke-static {v5}, Lcom/arcai/netcut/MdStaleCleanup;->validFlag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_48

    :cond_47
    move-object v5, v2

    .line 51
    :goto_48
    array-length v6, p0

    const/4 v7, 0x4

    if-le v6, v7, :cond_52

    aget-object p0, p0, v7

    invoke-static {p0}, Lcom/arcai/netcut/MdStaleCleanup;->validFlag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 53
    :cond_52
    invoke-static {v1, v3, v4, v5, v2}, Lcom/arcai/netcut/MdStaleCleanup;->script(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcai/netcut/MdStaleCleanup;->runRoot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 54
    if-eqz p0, :cond_67

    const-string v1, "MD_STALE_DONE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_67

    .line 56
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_67
    .catchall {:try_start_1c .. :try_end_67} :catchall_68

    .line 59
    :cond_67
    goto :goto_69

    .line 58
    :catchall_68
    move-exception p0

    .line 60
    :goto_69
    return-void
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 144
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    .line 145
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 147
    :cond_14
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 148
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method private static readLines(Ljava/io/File;)[Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 136
    invoke-static {v0}, Lcom/arcai/netcut/MdStaleCleanup;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    .line 137
    const-string v0, "\\r?\\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static run(Landroid/content/Context;)V
    .registers 3

    .line 27
    if-nez p0, :cond_3

    .line 28
    return-void

    .line 30
    :cond_3
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/arcai/netcut/MdStaleCleanup$1;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdStaleCleanup$1;-><init>(Landroid/content/Context;)V

    const-string p0, "MdStaleCleanup"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 36
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 37
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 38
    return-void
.end method

.method private static runRoot(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 100
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "su"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "-c"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    aput-object p0, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 102
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/arcai/netcut/MdStaleCleanup;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    .line 103
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    .line 104
    return-object v0

    .line 105
    :catchall_29
    move-exception p0

    .line 106
    const/4 p0, 0x0

    return-object p0
.end method

.method private static script(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    const-string v1, "PATH=/system/bin:/system/xbin:/sbin:$PATH; export PATH\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    const-string v1, "IP=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\'\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    const-string p0, "IFACE=\'"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    const-string p0, "if [ -z \"$IP\" ]; then IP=$(iptables -S NC_MON_UP 2>/dev/null | sed -n \'s/.*-s \\([0-9.]*\\)\\/32.*/\\1/p\' | head -n 1); fi\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    const-string p0, "if [ -z \"$IFACE\" ]; then IFACE=$(ip rule 2>/dev/null | grep \'^17500:\' | sed -n \'s/.*iif \\([^ ]*\\).*/\\1/p\' | head -n 1); fi\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    const-string p0, "while iptables -D FORWARD -j NC_MON_UP 2>/dev/null; do :; done\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    const-string p0, "while iptables -D FORWARD -j NC_MON_DN 2>/dev/null; do :; done\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    const-string p0, "if [ -n \"$IP\" ]; then\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    const-string p0, "  while iptables -D FORWARD -s \"$IP\" -j ACCEPT 2>/dev/null; do :; done\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    const-string p0, "  while iptables -D FORWARD -d \"$IP\" -j ACCEPT 2>/dev/null; do :; done\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    const-string p0, "  if [ -n \"$IFACE\" ]; then\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    const-string p0, "    while iptables -t nat -D POSTROUTING -s \"$IP\" -o \"$IFACE\" -j MASQUERADE 2>/dev/null; do :; done\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    const-string p0, "  fi\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    const-string p0, "fi\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    const-string p0, "iptables -F NC_MON_UP 2>/dev/null\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    const-string p0, "iptables -X NC_MON_UP 2>/dev/null\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    const-string p0, "iptables -F NC_MON_DN 2>/dev/null\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    const-string p0, "iptables -X NC_MON_DN 2>/dev/null\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    const-string p0, "while ip rule del pref 17500 2>/dev/null; do :; done\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    const-string p1, "echo "

    if-lez p0, :cond_8b

    .line 85
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " > /proc/sys/net/ipv4/ip_forward\n"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    :cond_8b
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_9e

    .line 88
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " > /proc/sys/net/ipv4/conf/all/send_redirects\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    :cond_9e
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_b3

    .line 91
    const-string p0, "if [ -n \"$IFACE\" ]; then echo "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 92
    const-string p1, " > /proc/sys/net/ipv4/conf/$IFACE/send_redirects; fi\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    :cond_b3
    const-string p0, "echo MD_STALE_DONE\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static validFlag(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 127
    const-string v0, ""

    if-nez p0, :cond_5

    .line 128
    return-object v0

    .line 130
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 131
    const-string v1, "0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    :cond_19
    move-object v0, p0

    :cond_1a
    return-object v0
.end method

.method private static validIface(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 119
    const-string v0, ""

    if-nez p0, :cond_5

    .line 120
    return-object v0

    .line 122
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 123
    const-string v1, "[A-Za-z0-9_.-]+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    move-object v0, p0

    :cond_12
    return-object v0
.end method

.method private static validIp(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 111
    const-string v0, ""

    if-nez p0, :cond_5

    .line 112
    return-object v0

    .line 114
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 115
    const-string v1, "(?:\\d{1,3}\\.){3}\\d{1,3}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    move-object v0, p0

    :cond_12
    return-object v0
.end method
