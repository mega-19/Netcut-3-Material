.class Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;)V
    .registers 2

    .line 326
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 329
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iget-boolean v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->want:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1a

    .line 330
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3$1;

    invoke-direct {v2, p0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3$1;-><init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 337
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 338
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 339
    return-void

    .line 341
    :cond_1a
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iput-boolean v1, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->running:Z

    .line 342
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    const/4 v2, 0x2

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->phase:I
    invoke-static {v0, v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1402(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;I)I

    .line 343
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    const-wide/16 v2, -0x1

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastUp:J
    invoke-static {v0, v2, v3}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1502(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;J)J

    .line 344
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->lastDn:J
    invoke-static {v0, v2, v3}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1602(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;J)J

    .line 345
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    const/4 v2, 0x0

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->ticks:I
    invoke-static {v0, v2}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1702(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;I)I

    .line 346
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->sw:Landroid/widget/Switch;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1800(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/Switch;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setEnabled(Z)V

    .line 347
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setChecked(Z)V
    invoke-static {v0, v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$1900(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Z)V

    .line 348
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    const-string v1, "md_mon_on"

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->setState(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$2000(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)V

    .line 349
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    new-instance v1, Ljava/lang/Thread;

    iget-object v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v2, v2, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    # setter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->worker:Ljava/lang/Thread;
    invoke-static {v0, v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$2102(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/Thread;)Ljava/lang/Thread;

    .line 350
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->worker:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$2100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 351
    return-void
.end method
