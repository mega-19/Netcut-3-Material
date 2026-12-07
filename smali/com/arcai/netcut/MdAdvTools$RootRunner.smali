.class final Lcom/arcai/netcut/MdAdvTools$RootRunner;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdAdvTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RootRunner"
.end annotation


# instance fields
.field private final cb:Lcom/arcai/netcut/MdAdvTools$Callback;

.field private final script:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/arcai/netcut/MdAdvTools$Callback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$RootRunner;->script:Ljava/lang/String;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$RootRunner;->cb:Lcom/arcai/netcut/MdAdvTools$Callback;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, ""

    nop

    nop

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    const-string v4, "su"

    invoke-virtual {v3, v4}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    new-instance v3, Ljava/io/DataOutputStream;

    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/arcai/netcut/MdAdvTools$RootRunner;->script:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\nexit\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lcom/arcai/netcut/MdAdvTools;->access$2700(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v2, :cond_1

    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v2

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_2
    const-string v4, "MdAdvTools"

    const-string v5, "root exec"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v2, :cond_1

    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/arcai/netcut/MdAdvTools$RootRunner;->cb:Lcom/arcai/netcut/MdAdvTools$Callback;

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$100()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/arcai/netcut/MdAdvTools$CallbackPost;

    iget-object v4, p0, Lcom/arcai/netcut/MdAdvTools$RootRunner;->cb:Lcom/arcai/netcut/MdAdvTools$Callback;

    invoke-direct {v3, v4, v0, v1}, Lcom/arcai/netcut/MdAdvTools$CallbackPost;-><init>(Lcom/arcai/netcut/MdAdvTools$Callback;Ljava/lang/String;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void

    :catchall_2
    move-exception v0

    if-eqz v2, :cond_3

    :try_start_4
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v1

    :cond_3
    :goto_2
    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method
