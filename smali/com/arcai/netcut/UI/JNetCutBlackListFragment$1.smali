.class Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->DlgSetNodeName(Ljava/lang/String;[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutBlackListFragment;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$p_sMacBuf:[B


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutBlackListFragment;Landroid/widget/EditText;[B)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;->this$0:Lcom/arcai/netcut/UI/JNetCutBlackListFragment;

    const/4 v0, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;->val$input:Landroid/widget/EditText;

    const/4 v0, 0x0

    iput-object p3, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;->val$p_sMacBuf:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;->val$input:Landroid/widget/EditText;

    const/4 v1, 0x5

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x7

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;->this$0:Lcom/arcai/netcut/UI/JNetCutBlackListFragment;

    const/4 v1, 0x1

    invoke-virtual {p2}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;->val$p_sMacBuf:[B

    invoke-virtual {p2, v0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->NodeName([BLjava/lang/String;)V

    nop

    return-void

    const/4 v1, 0x7
.end method
