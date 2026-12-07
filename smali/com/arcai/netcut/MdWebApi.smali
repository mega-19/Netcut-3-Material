.class public final Lcom/arcai/netcut/MdWebApi;
.super Ljava/lang/Object;
.source "MdWebApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/MdWebApi$AcceptLoop;
    }
.end annotation


# static fields
.field public static final PORT:I = 0x1211

.field private static final TAG:Ljava/lang/String; = "MdWebApi"

.field private static ctx:Landroid/content/Context;

.field private static drv:Lcom/arcai/netcut/JNetCutDriver2;

.field private static volatile running:Z

.field private static server:Ljava/net/ServerSocket;

.field private static thread:Ljava/lang/Thread;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Z
    .locals 1

    sget-boolean v0, Lcom/arcai/netcut/MdWebApi;->running:Z

    return v0
.end method

.method static synthetic access$200()Ljava/net/ServerSocket;
    .locals 1

    sget-object v0, Lcom/arcai/netcut/MdWebApi;->server:Ljava/net/ServerSocket;

    return-object v0
.end method

.method static synthetic access$300(Ljava/net/Socket;)V
    .locals 0

    invoke-static {p0}, Lcom/arcai/netcut/MdWebApi;->handle(Ljava/net/Socket;)V

    return-void
.end method

.method private static execute(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x3f

    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_14

    const/4 v0, 0x1

    aget-object v3, p0, v0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_4

    :cond_1
    aget-object v3, p0, v0

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "list"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object p0, Lcom/arcai/netcut/MdWebApi;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->apiList(Lcom/arcai/netcut/JNetCutDriver2;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string v4, "innerpeace"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, "OK\n"

    if-nez v4, :cond_13

    :try_start_1
    const-string v4, "stopall"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_3

    :cond_3
    array-length v4, p0

    const/4 v6, 0x4

    if-ge v4, v6, :cond_4

    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->usage()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    aget-object v2, p0, v2

    const/4 v4, 0x3

    aget-object p0, p0, v4

    sget-object v4, Lcom/arcai/netcut/MdWebApi;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-static {v4, v2}, Lcom/arcai/netcut/MdAdvTools;->apiFindNode(Lcom/arcai/netcut/JNetCutDriver2;Ljava/lang/String;)Lcom/arcai/netcut/JNetWorkNode2;

    move-result-object v4

    if-nez v4, :cond_5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown mac: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    sget-object v2, Lcom/arcai/netcut/MdWebApi;->ctx:Landroid/content/Context;

    sget-object v6, Lcom/arcai/netcut/MdWebApi;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-static {v2, v6, v4}, Lcom/arcai/netcut/MdAdvTools;->ruleFor(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;

    move-result-object v2

    const-string v4, "speed"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, -0x1

    if-eqz v4, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v3, "nolimit"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "unlimit"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    const-string v3, "unlim"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_0

    :cond_6
    nop

    const/16 v1, 0x7e

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_7

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_7
    invoke-static {p0, v6}, Lcom/arcai/netcut/MdWebApi;->parseInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_1

    :cond_8
    :goto_0
    nop

    :goto_1
    if-gez v1, :cond_9

    const-string p0, "missing mac address and kb speed. Usage: /speed/mac/unlimit or /speed/mac/0~100000 kb\n"

    return-object p0

    :cond_9
    invoke-static {v2, v1}, Lcom/arcai/netcut/MdAdvTools;->apiSpeed(Lcom/arcai/netcut/MdAdvTools$Rule;I)V

    return-object v5

    :cond_a
    const-string v0, "lagin"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {p0, v6}, Lcom/arcai/netcut/MdWebApi;->parseInt(Ljava/lang/String;I)I

    move-result p0

    if-gez p0, :cond_b

    const-string p0, "missing mac address and Lag incoming mili seconds\n"

    return-object p0

    :cond_b
    iget v0, v2, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    invoke-static {v2, p0, v0}, Lcom/arcai/netcut/MdAdvTools;->apiLag(Lcom/arcai/netcut/MdAdvTools$Rule;II)V

    return-object v5

    :cond_c
    const-string v0, "lagout"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {p0, v6}, Lcom/arcai/netcut/MdWebApi;->parseInt(Ljava/lang/String;I)I

    move-result p0

    if-gez p0, :cond_d

    const-string p0, "missing mac address and Lag outgoing mili seconds\n"

    return-object p0

    :cond_d
    iget v0, v2, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    invoke-static {v2, v0, p0}, Lcom/arcai/netcut/MdAdvTools;->apiLag(Lcom/arcai/netcut/MdAdvTools$Rule;II)V

    return-object v5

    :cond_e
    const-string v0, "dayzghost"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p0}, Lcom/arcai/netcut/MdWebApi;->isOn(Ljava/lang/String;)Z

    move-result p0

    invoke-static {v2, p0}, Lcom/arcai/netcut/MdAdvTools;->apiDayZ(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    return-object v5

    :cond_f
    const-string v0, "goodsport"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p0}, Lcom/arcai/netcut/MdWebApi;->isOn(Ljava/lang/String;)Z

    move-result p0

    invoke-static {v2, p0}, Lcom/arcai/netcut/MdAdvTools;->apiDns(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    return-object v5

    :cond_10
    const-string v0, "ps4lock"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "ps5lock"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "xboxlock"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2

    :cond_11
    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->usage()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    :goto_2
    invoke-static {p0}, Lcom/arcai/netcut/MdWebApi;->isOn(Ljava/lang/String;)Z

    move-result p0

    invoke-static {v2, p0}, Lcom/arcai/netcut/MdAdvTools;->apiLock(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    return-object v5

    :cond_13
    :goto_3
    sget-object p0, Lcom/arcai/netcut/MdWebApi;->ctx:Landroid/content/Context;

    invoke-static {p0}, Lcom/arcai/netcut/MdAdvTools;->apiStopAll(Landroid/content/Context;)V

    return-object v5

    :cond_14
    :goto_4
    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->usage()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v0, "MdWebApi"

    const-string v1, "execute"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p0, "Error\n"

    return-object p0
.end method

.method private static handle(Ljava/net/Socket;)V
    .locals 4

    const-string v0, "US-ASCII"

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1

    const/4 v2, 0x1

    aget-object v1, v1, v2

    goto :goto_0

    :cond_1
    const-string v1, "/"

    :goto_0
    invoke-static {v1}, Lcom/arcai/netcut/MdWebApi;->execute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "HTTP/1.0 200 OK\r\nContent-Type: text/plain; charset=utf-8\r\nAccess-Control-Allow-Origin: *\r\nContent-Length: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\r\nConnection: close\r\n\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string v0, "MdWebApi"

    const-string v1, "handle"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method private static isOn(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isRunning()Z
    .locals 1

    sget-boolean v0, Lcom/arcai/netcut/MdWebApi;->running:Z

    return v0
.end method

.method public static localIp()Ljava/lang/String;
    .locals 4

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

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    instance-of v3, v2, Ljava/net/Inet4Address;

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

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
    const-string v0, "127.0.0.1"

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

.method public static declared-synchronized start(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;)Z
    .locals 5

    const-class v0, Lcom/arcai/netcut/MdWebApi;

    monitor-enter v0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/arcai/netcut/MdWebApi;->ctx:Landroid/content/Context;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    sput-object p1, Lcom/arcai/netcut/MdWebApi;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    :cond_1
    sget-boolean p0, Lcom/arcai/netcut/MdWebApi;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    if-eqz p0, :cond_2

    monitor-exit v0

    return p1

    :cond_2
    :try_start_1
    sget-object p0, Lcom/arcai/netcut/MdWebApi;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    sget-object p0, Lcom/arcai/netcut/MdWebApi;->drv:Lcom/arcai/netcut/JNetCutDriver2;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :try_start_2
    new-instance v2, Ljava/net/ServerSocket;

    invoke-direct {v2}, Ljava/net/ServerSocket;-><init>()V

    sput-object v2, Lcom/arcai/netcut/MdWebApi;->server:Ljava/net/ServerSocket;

    invoke-virtual {v2, p1}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    sget-object v2, Lcom/arcai/netcut/MdWebApi;->server:Ljava/net/ServerSocket;

    new-instance v3, Ljava/net/InetSocketAddress;

    const/16 v4, 0x1211

    invoke-direct {v3, v4}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v2, v3}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    nop

    :try_start_3
    sput-boolean p1, Lcom/arcai/netcut/MdWebApi;->running:Z

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/arcai/netcut/MdWebApi$AcceptLoop;

    invoke-direct {v2, p0}, Lcom/arcai/netcut/MdWebApi$AcceptLoop;-><init>(Lcom/arcai/netcut/MdWebApi$1;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/arcai/netcut/MdWebApi;->thread:Ljava/lang/Thread;

    const-string p0, "MdWebApi"

    invoke-virtual {v1, p0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    sget-object p0, Lcom/arcai/netcut/MdWebApi;->thread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    const-string p0, "MdWebApi"

    const-string v1, "listening on 4625"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v0

    return p1

    :catchall_1
    move-exception p1

    :try_start_4
    const-string v2, "MdWebApi"

    const-string v3, "bind"

    invoke-static {v2, v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sput-object p0, Lcom/arcai/netcut/MdWebApi;->server:Ljava/net/ServerSocket;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v0

    return v1

    :cond_4
    :goto_1
    monitor-exit v0

    return v1

    :goto_2
    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .locals 3

    const-class v0, Lcom/arcai/netcut/MdWebApi;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lcom/arcai/netcut/MdWebApi;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v1, Lcom/arcai/netcut/MdWebApi;->server:Ljava/net/ServerSocket;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception v1

    :goto_0
    const/4 v1, 0x0

    :try_start_2
    sput-object v1, Lcom/arcai/netcut/MdWebApi;->server:Ljava/net/ServerSocket;

    sput-object v1, Lcom/arcai/netcut/MdWebApi;->thread:Ljava/lang/Thread;

    const-string v1, "MdWebApi"

    const-string v2, "stopped"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static usage()Ljava/lang/String;
    .locals 1

    const-string v0, "NetCut web API\n/list/                        list network users\n/speed/<mac>/<kb|nolimit>     limit bandwidth in kb/s\n/lagin/<mac>/<ms>             incoming delay 0..5000\n/lagout/<mac>/<ms>            outgoing delay 0..5000\n/dayzghost/<mac>/on|off       block DayZ server ports\n/goodsport/<mac>/on|off       block DNS (GoodSport)\n/ps4lock/<mac>/on|off         lock PS4 (persistent cut)\n/ps5lock/<mac>/on|off         lock PS5 (persistent cut)\n/xboxlock/<mac>/on|off        lock Xbox (persistent cut)\n/innerpeace                   stop all rules\n"

    return-object v0
.end method
