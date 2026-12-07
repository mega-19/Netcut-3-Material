.class Lcom/arcai/netcut/UI/JNetCutUserListFragment$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutUserListFragment;->DlgSearchName()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Landroid/widget/EditText;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$7;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    iput-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$7;->val$input:Landroid/widget/EditText;

    const/4 v0, 0x6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$7;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$7;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v0, 0x0

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SearchName(Ljava/lang/String;)V

    const/4 v0, 0x2

    return-void

    const/4 v0, 0x2
.end method
