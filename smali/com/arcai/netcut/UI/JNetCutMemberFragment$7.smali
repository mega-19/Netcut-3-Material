.class Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutMemberFragment;->ShowLoginDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

.field final synthetic val$checkbox:Landroid/widget/CheckBox;

.field final synthetic val$txtPassword:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;Landroid/widget/CheckBox;Landroid/widget/EditText;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    const/4 v0, 0x3

    iput-object p2, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;->val$checkbox:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;->val$txtPassword:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;->val$checkbox:Landroid/widget/CheckBox;

    const/4 v1, 0x4

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    const/4 v1, 0x7

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;->val$txtPassword:Landroid/widget/EditText;

    const/4 v0, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    const/4 v1, 0x3

    goto :goto_0

    const/4 v0, 0x6

    :cond_0
    const/4 v1, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$7;->val$txtPassword:Landroid/widget/EditText;

    const/4 v1, 0x4

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x6
.end method
