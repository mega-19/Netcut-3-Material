.class Lcom/arcai/netcut/MdAdvTools$4;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdAdvTools;->lagDialog(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$in:Landroid/widget/EditText;

.field final synthetic val$out:Landroid/widget/EditText;

.field final synthetic val$r:Lcom/arcai/netcut/MdAdvTools$Rule;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdAdvTools$Rule;Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$in:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$out:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-boolean p1, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$ctx:Landroid/content/Context;

    const-string p2, "md_adv_need_mitm"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$in:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/arcai/netcut/MdAdvTools;->access$1900(Ljava/lang/String;I)I

    move-result p2

    const/16 v1, 0x1388

    invoke-static {p2, v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$2000(III)I

    move-result p2

    iput p2, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$out:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Lcom/arcai/netcut/MdAdvTools;->access$1900(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2, v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$2000(III)I

    move-result p2

    iput p2, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$1800()V

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$4;->val$ctx:Landroid/content/Context;

    const-string p2, "md_adv_applied"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
