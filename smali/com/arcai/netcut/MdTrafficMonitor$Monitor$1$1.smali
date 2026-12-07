.class Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$1;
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

    .line 278
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$1;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 281
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1$1;->this$1:Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;

    iget-object v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$1;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    const-string v1, "md_mon_need_root"

    # invokes: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->fail(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;)V

    .line 282
    return-void
.end method
