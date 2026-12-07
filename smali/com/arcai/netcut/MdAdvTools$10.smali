.class Lcom/arcai/netcut/MdAdvTools$10;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdAdvTools;->stopAll(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$r:Lcom/arcai/netcut/MdAdvTools$Rule;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$10;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$10;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object v0, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v1, p0, Lcom/arcai/netcut/MdAdvTools$10;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object v1, v1, Lcom/arcai/netcut/MdAdvTools$Rule;->node:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->Gate(Lcom/arcai/netcut/JNetWorkNode2;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
