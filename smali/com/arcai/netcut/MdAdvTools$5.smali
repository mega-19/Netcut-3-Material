.class Lcom/arcai/netcut/MdAdvTools$5;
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

.field final synthetic val$r:Lcom/arcai/netcut/MdAdvTools$Rule;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdAdvTools$Rule;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$5;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$5;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$5;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    const/4 p2, 0x0

    iput p2, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->inMs:I

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$5;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iput p2, p1, Lcom/arcai/netcut/MdAdvTools$Rule;->outMs:I

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$1800()V

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$5;->val$ctx:Landroid/content/Context;

    const-string p2, "md_adv_removed"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
