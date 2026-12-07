.class final Lcom/arcai/netcut/MdAdvTools$DnsProxy;
.super Ljava/lang/Object;
.source "MdAdvTools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdAdvTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DnsProxy"
.end annotation


# static fields
.field private static final BLOCK:[Ljava/lang/String;


# instance fields
.field private volatile running:Z

.field private final socket:Ljava/net/DatagramSocket;

.field private final thread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x12

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "playstation"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "xboxlive"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "xbox"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "rockstar"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "netflix"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "tiktok"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "douyin"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "facebook"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "fbcdn"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "youtube"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "googlevideo"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "ytimg"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "nfl"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "hulu"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "twitch"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "spotify"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "phncdn"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "userpresence"

    aput-object v2, v0, v1

    sput-object v0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->BLOCK:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->running:Z

    new-instance v0, Ljava/net/DatagramSocket;

    const-string v1, "0.0.0.0"

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    const/16 v2, 0x14e9

    invoke-direct {v0, v2, v1}, Ljava/net/DatagramSocket;-><init>(ILjava/net/InetAddress;)V

    iput-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->socket:Ljava/net/DatagramSocket;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/arcai/netcut/MdAdvTools$DnsLoop;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdAdvTools$DnsLoop;-><init>(Lcom/arcai/netcut/MdAdvTools$DnsProxy;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->thread:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$2100(Lcom/arcai/netcut/MdAdvTools$DnsProxy;)V
    .locals 0

    invoke-direct {p0}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->loop()V

    return-void
.end method

.method private blocked(Ljava/lang/String;)Z
    .locals 5

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->BLOCK:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private forward([B)[B
    .locals 6

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v2, 0x7d0

    :try_start_1
    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    new-instance v2, Ljava/net/DatagramPacket;

    array-length v3, p1

    const-string v4, "1.1.1.1"

    invoke-static {v4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    const/16 v5, 0x35

    invoke-direct {v2, p1, v3, v4, v5}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    const/16 p1, 0x5dc

    new-array v2, p1, [B

    new-instance v3, Ljava/net/DatagramPacket;

    invoke-direct {v3, v2, p1}, Ljava/net/DatagramPacket;-><init>([BI)V

    invoke-virtual {v1, v3}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getLength()I

    move-result p1

    new-array p1, p1, [B

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v2

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getLength()I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v2, v4, p1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    nop

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object v1, v0

    :goto_0
    nop

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    return-object v0
.end method

.method private loop()V
    .locals 10

    const/16 v0, 0x5dc

    new-array v1, v0, [B

    :goto_0
    iget-boolean v2, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->running:Z

    if-eqz v2, :cond_4

    :try_start_0
    new-instance v2, Ljava/net/DatagramPacket;

    invoke-direct {v2, v1, v0}, Ljava/net/DatagramPacket;-><init>([BI)V

    iget-object v3, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v3, v2}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getLength()I

    move-result v3

    new-array v3, v3, [B

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v4

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getLength()I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v4, v6, v3, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v3}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->qname([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getPort()I

    move-result v2

    if-eqz v4, :cond_0

    invoke-direct {p0, v4}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->blocked(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v6, 0x1

    :cond_0
    const-string v7, "MdAdvTools"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "dns "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " from "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " block="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v6, :cond_1

    const/4 v4, 0x3

    invoke-static {v3, v4}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->rcode([BI)[B

    move-result-object v3

    goto :goto_1

    :cond_1
    invoke-direct {p0, v3}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->forward([B)[B

    move-result-object v4

    if-eqz v4, :cond_2

    move-object v3, v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x2

    invoke-static {v3, v4}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->rcode([BI)[B

    move-result-object v3

    :goto_1
    if-eqz v3, :cond_3

    iget-object v4, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->socket:Ljava/net/DatagramSocket;

    new-instance v6, Ljava/net/DatagramPacket;

    array-length v7, v3

    invoke-direct {v6, v3, v7, v5, v2}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v4, v6}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v2

    :cond_3
    :goto_2
    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private static qname([B)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    array-length v1, p0

    const/16 v2, 0xd

    if-ge v1, v2, :cond_0

    return-object v0

    :cond_0
    nop

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0xc

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    aget-byte v3, p0, v2

    and-int/lit16 v4, v3, 0xff

    if-eqz v4, :cond_2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v2, v2, 0x1

    add-int v4, v2, v3

    array-length v5, p0

    if-le v4, v5, :cond_1

    return-object v0

    :cond_1
    new-instance v5, Ljava/lang/String;

    const-string v6, "US-ASCII"

    invoke-direct {v5, p0, v2, v3, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x2e

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    nop

    move v2, v4

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method private static rcode([BI)[B
    .locals 3

    const/16 v0, 0xc

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_0

    aget-byte v1, p0, v0

    and-int/lit16 v2, v1, 0xff

    if-eqz v2, :cond_0

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x5

    array-length v1, p0

    if-le v0, v1, :cond_1

    array-length v0, p0

    :cond_1
    new-array v1, v0, [B

    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p0, 0x2

    const/16 v0, -0x7f

    aput-byte v0, v1, p0

    and-int/lit8 p0, p1, 0xf

    or-int/lit16 p0, p0, 0x80

    int-to-byte p0, p0

    const/4 p1, 0x3

    aput-byte p0, v1, p1

    const/4 p0, 0x6

    aput-byte v2, v1, p0

    const/4 p0, 0x7

    aput-byte v2, v1, p0

    const/16 p0, 0x8

    aput-byte v2, v1, p0

    const/16 p0, 0x9

    aput-byte v2, v1, p0

    const/16 p0, 0xa

    aput-byte v2, v1, p0

    const/16 p0, 0xb

    aput-byte v2, v1, p0

    return-object v1
.end method


# virtual methods
.method start()V
    .locals 1

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->running:Z

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->socket:Ljava/net/DatagramSocket;

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
