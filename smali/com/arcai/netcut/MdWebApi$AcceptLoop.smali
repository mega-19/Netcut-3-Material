.class final Lcom/arcai/netcut/MdWebApi$AcceptLoop;
.super Ljava/lang/Object;
.source "MdWebApi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdWebApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AcceptLoop"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcai/netcut/MdWebApi$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/arcai/netcut/MdWebApi$AcceptLoop;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    nop

    :goto_0
    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->access$100()Z

    move-result v0

    if-eqz v0, :cond_3

    nop

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->access$200()Ljava/net/ServerSocket;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    const/16 v1, 0x1388

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    invoke-static {v0}, Lcom/arcai/netcut/MdWebApi;->access$300(Ljava/net/Socket;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_2
    invoke-static {}, Lcom/arcai/netcut/MdWebApi;->access$100()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "MdWebApi"

    const-string v3, "accept"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_1

    :cond_1
    :goto_2
    goto :goto_0

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :cond_2
    :goto_3
    throw v1

    :cond_3
    return-void
.end method
