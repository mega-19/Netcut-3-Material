.class Lcom/arcai/netcut/MdTrafficMonitor$Monitor$3;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->cleanupQuiet()V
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

    .line 411
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$3;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 415
    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$3;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->drv:Lcom/arcai/netcut/JNetCutDriver2;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$2300(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$3;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->node:Lcom/arcai/netcut/JNetWorkNode2;
    invoke-static {v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$2200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Lcom/arcai/netcut/JNetWorkNode2;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 417
    goto :goto_12

    .line 416
    :catchall_11
    move-exception v0

    .line 418
    :goto_12
    return-void
.end method
