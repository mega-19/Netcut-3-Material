.class final Lcom/arcai/netcut/MdAdvTools$MenuAction;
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
    name = "MenuAction"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final drv:Lcom/arcai/netcut/JNetCutDriver2;

.field private final node:Lcom/arcai/netcut/JNetWorkNode2;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$MenuAction;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$MenuAction;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p3, p0, Lcom/arcai/netcut/MdAdvTools$MenuAction;->node:Lcom/arcai/netcut/JNetWorkNode2;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$MenuAction;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/arcai/netcut/MdAdvTools$MenuAction;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v2, p0, Lcom/arcai/netcut/MdAdvTools$MenuAction;->node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/MdAdvTools;->access$400(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    return-void
.end method
