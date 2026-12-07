.class final Lcom/arcai/netcut/MdAdvTools$GateTask;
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
    name = "GateTask"
.end annotation


# instance fields
.field private final on:Z

.field private final r:Lcom/arcai/netcut/MdAdvTools$Rule;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$GateTask;->r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iput-boolean p2, p0, Lcom/arcai/netcut/MdAdvTools$GateTask;->on:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$GateTask;->r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object v0, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v1, p0, Lcom/arcai/netcut/MdAdvTools$GateTask;->r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object v1, v1, Lcom/arcai/netcut/MdAdvTools$Rule;->node:Lcom/arcai/netcut/JNetWorkNode2;

    iget-boolean v2, p0, Lcom/arcai/netcut/MdAdvTools$GateTask;->on:Z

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
