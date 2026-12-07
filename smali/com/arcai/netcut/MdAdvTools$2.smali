.class Lcom/arcai/netcut/MdAdvTools$2;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdAdvTools;->toggleGate(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$on:Z

.field final synthetic val$r:Lcom/arcai/netcut/MdAdvTools$Rule;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$2;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iput-boolean p2, p0, Lcom/arcai/netcut/MdAdvTools$2;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$2;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object v0, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v1, p0, Lcom/arcai/netcut/MdAdvTools$2;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object v1, v1, Lcom/arcai/netcut/MdAdvTools$Rule;->node:Lcom/arcai/netcut/JNetWorkNode2;

    iget-boolean v2, p0, Lcom/arcai/netcut/MdAdvTools$2;->val$on:Z

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->Gate(Lcom/arcai/netcut/JNetWorkNode2;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "MdAdvTools"

    const-string v2, "gate"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
