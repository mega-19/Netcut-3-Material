.class Lcom/arcai/netcut/MdNetCut3$2;
.super Ljava/lang/Object;
.source "MdNetCut3.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdNetCut3;->showSpeed(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$drv:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$node:Lcom/arcai/netcut/JNetWorkNode2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdNetCut3$2;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p2, p0, Lcom/arcai/netcut/MdNetCut3$2;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    iput-object p3, p0, Lcom/arcai/netcut/MdNetCut3$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    :try_start_0
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$2;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$2;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {p1, v0, p2}, Lcom/arcai/netcut/JNetCutDriver2;->NodeSpeed(Lcom/arcai/netcut/JNetWorkNode2;I)V

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$2;->val$ctx:Landroid/content/Context;

    const-string p2, "md_speed_applied"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$400(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$500(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$2;->val$ctx:Landroid/content/Context;

    const-string p2, "md_tools_error"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$400(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$500(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
