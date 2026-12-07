.class Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3$1;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;)V
    .registers 2

    .line 330
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3$1;->this$2:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 333
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3$1;->this$2:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cleanupQuiet()V
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$400(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 334
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3$1;->this$2:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$3;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->resetLater()V
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$500(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 335
    return-void
.end method
