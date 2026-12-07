.class Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;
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

.field final synthetic val$login:Landroid/app/Dialog;

.field final synthetic val$txtPassword:Landroid/widget/EditText;

.field final synthetic val$txtUsername:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Dialog;)V
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    iput-object p2, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$txtUsername:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$txtPassword:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$login:Landroid/app/Dialog;

    const/4 v0, 0x5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$txtUsername:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x0

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$txtPassword:Landroid/widget/EditText;

    const/4 v2, 0x3

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x7

    if-lez p1, :cond_1

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v2, 0x3

    if-nez p1, :cond_0

    nop

    return-void

    const/4 v1, 0x1

    :cond_0
    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$txtUsername:Landroid/widget/EditText;

    const/4 v2, 0x1

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$txtPassword:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->Login(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$8;->val$login:Landroid/app/Dialog;

    const/4 v2, 0x1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    const/4 v2, 0x6

    return-void

    const/4 v0, 0x4
.end method
