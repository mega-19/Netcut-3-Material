.class Lcom/arcai/netcut/MdTrafficMonitor$Monitor$2;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->stop()V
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

    .line 387
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$2;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 390
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$2;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cleanupQuiet()V
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$400(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 391
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$2;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->resetLater()V
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$500(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V

    .line 392
    return-void
.end method
