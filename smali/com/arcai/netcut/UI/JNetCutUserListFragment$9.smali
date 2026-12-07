.class Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutUserListFragment;->DlgSetNodeName(Lcom/arcai/netcut/JNetWorkNode2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$p_Node:Lcom/arcai/netcut/JNetWorkNode2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Landroid/widget/EditText;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 1

    const/4 v0, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v0, 0x2

    iput-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;->val$input:Landroid/widget/EditText;

    const/4 v0, 0x6

    iput-object p3, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;->val$p_Node:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;->val$input:Landroid/widget/EditText;

    const/4 v1, 0x7

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/4 v1, 0x6

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x5

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v1, 0x2

    invoke-virtual {p2}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p2

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;->val$p_Node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getMacBuf()[B

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->NodeName([BLjava/lang/String;)V

    const/4 v1, 0x7

    return-void

    const/4 v0, 0x1
.end method
