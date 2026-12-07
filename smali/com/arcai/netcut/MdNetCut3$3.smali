.class Lcom/arcai/netcut/MdNetCut3$3;
.super Ljava/lang/Object;
.source "MdNetCut3.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdNetCut3;->showLag(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$cutMs:Landroid/widget/EditText;

.field final synthetic val$drv:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$node:Lcom/arcai/netcut/JNetWorkNode2;

.field final synthetic val$normalMs:Landroid/widget/EditText;

.field final synthetic val$seconds:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$cutMs:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$normalMs:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$seconds:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$ctx:Landroid/content/Context;

    iput-object p5, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p6, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$cutMs:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x3e8

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$800(Ljava/lang/String;I)I

    move-result p1

    const/16 v0, 0x64

    const/16 v1, 0x1388

    invoke-static {p1, v0, v1}, Lcom/arcai/netcut/MdNetCut3;->access$900(III)I

    move-result v5

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$normalMs:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$800(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1, v0, v1}, Lcom/arcai/netcut/MdNetCut3;->access$900(III)I

    move-result v6

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$seconds:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x3c

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$800(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x5

    const/16 v0, 0x258

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdNetCut3;->access$900(III)I

    move-result v7

    iget-object v2, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v4, p0, Lcom/arcai/netcut/MdNetCut3$3;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static/range {v2 .. v7}, Lcom/arcai/netcut/MdNetCut3;->access$1000(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;III)V

    return-void
.end method
