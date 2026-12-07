.class Lcom/arcai/netcut/MdNetCut3$4;
.super Ljava/lang/Object;
.source "MdNetCut3.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdNetCut3;->showRename(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$drv:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$node:Lcom/arcai/netcut/JNetWorkNode2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetWorkNode2;Landroid/widget/EditText;Lcom/arcai/netcut/JNetCutDriver2;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    iput-object p2, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p4, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    :try_start_0
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getMacBuf()[B

    move-result-object p1

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-virtual {v0, p1, p2}, Lcom/arcai/netcut/JNetCutDriver2;->NodeName([BLjava/lang/String;)V

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$ctx:Landroid/content/Context;

    const-string p2, "md_rename_saved"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$400(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$500(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$4;->val$ctx:Landroid/content/Context;

    const-string p2, "md_tools_error"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$400(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$500(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
