.class Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V
    .registers 2

    .line 270
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 273
    nop

    .line 275
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    new-instance v2, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    invoke-direct {v2}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;-><init>()V

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    invoke-static {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$102(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Lcom/arcai/netcut/MdTrafficMonitor$RootShell;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    .line 276
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 277
    if-eqz v1, :cond_b7

    const-string v2, "uid=0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_24

    goto/16 :goto_b7

    .line 286
    :cond_24
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iget-boolean v1, v1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->want:Z

    if-nez v1, :cond_35

    .line 287
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cleanupQuiet()V
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$400(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 288
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->resetLater()V
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$500(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 289
    return-void

    .line 291
    :cond_35
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    move-result-object v2

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->detectIface(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;)Ljava/lang/String;
    invoke-static {v2}, Lcom/arcai/netcut/MdTrafficMonitor;->access$700(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;)Ljava/lang/String;

    move-result-object v2

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$602(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;

    .line 292
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    move-result-object v2

    const-string v3, "/proc/sys/net/ipv4/ip_forward"

    const/4 v4, 0x1

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->readInt(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lcom/arcai/netcut/MdTrafficMonitor;->access$900(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origForward:Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$802(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;

    .line 294
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    move-result-object v2

    const-string v3, "/proc/sys/net/ipv4/conf/all/send_redirects"

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->readInt(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lcom/arcai/netcut/MdTrafficMonitor;->access$900(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectAll:Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1002(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;

    .line 296
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/proc/sys/net/ipv4/conf/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    .line 297
    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->iface:Ljava/lang/String;
    invoke-static {v5}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$600(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/send_redirects"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 296
    # invokes: Lcom/arcai/netcut/MdTrafficMonitor;->readInt(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;
    invoke-static {v2, v3, v4}, Lcom/arcai/netcut/MdTrafficMonitor;->access$900(Lcom/arcai/netcut/MdTrafficMonitor$RootShell;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->origRedirectIface:Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1102(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)Ljava/lang/String;

    .line 301
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->writeState()V
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 302
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->shell:Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/MdTrafficMonitor$RootShell;

    move-result-object v1

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->installScript()Ljava/lang/String;
    invoke-static {v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1300(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 303
    if-eqz v1, :cond_ae

    const-string v2, "NC_MON_OK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_ae

    move v1, v4

    goto :goto_af

    :cond_ae
    move v1, v0

    .line 304
    :goto_af
    if-eqz v1, :cond_b5

    .line 305
    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iput-boolean v4, v2, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->rulesInstalled:Z

    .line 309
    :cond_b5
    move v0, v1

    goto :goto_c6

    .line 278
    :cond_b7
    :goto_b7
    # getter for: Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->access$300()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$1;

    invoke-direct {v2, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$1;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c3
    .catchall {:try_start_2 .. :try_end_c3} :catchall_c4

    .line 284
    return-void

    .line 307
    :catchall_c4
    move-exception v1

    .line 308
    nop

    .line 311
    :goto_c6
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iget-boolean v1, v1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->want:Z

    if-eqz v1, :cond_dc

    if-nez v0, :cond_cf

    goto :goto_dc

    .line 326
    :cond_cf
    # getter for: Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 353
    return-void

    .line 312
    :cond_dc
    :goto_dc
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cleanupQuiet()V
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$400(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 313
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iget-boolean v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->want:Z

    if-nez v0, :cond_ed

    .line 314
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->resetLater()V
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$500(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    goto :goto_f9

    .line 316
    :cond_ed
    # getter for: Lcom/arcai/netcut/MdTrafficMonitor;->H:Landroid/os/Handler;
    invoke-static {}, Lcom/arcai/netcut/MdTrafficMonitor;->access$300()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$2;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$2;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 323
    :goto_f9
    return-void
.end method
