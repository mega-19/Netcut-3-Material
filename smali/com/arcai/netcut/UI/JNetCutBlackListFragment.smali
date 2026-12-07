.class public Lcom/arcai/netcut/UI/JNetCutBlackListFragment;
.super Lcom/arcai/netcut/JFragmentBase;


# instance fields
.field private m_BlackListAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

.field private m_BlackListView:Lcom/arcai/netcut/JExpandListView/JListViewBase;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JFragmentBase;-><init>()V

    const/4 v1, 0x7

    const-string v0, "Blacklist"

    iput-object v0, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_sTitle:Ljava/lang/String;

    nop

    return-void

    const/4 v1, 0x4
.end method

.method private DlgSetNodeName(Ljava/lang/String;[B)V
    .locals 6

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f09004f

    const/4 v2, 0x6

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v5, 0x7

    new-instance v1, Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const/4 v5, 0x5

    invoke-direct {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v5, 0x5

    const v4, 0x7f0d0078

    const/4 v5, 0x0

    invoke-static {v3, v4}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x6

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0d0079

    const/4 v5, 0x3

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x5

    invoke-virtual {v1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/support/v7/app/AlertDialog$Builder;

    const v2, 0x7f0700b3

    const/4 v5, 0x3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, 0x1

    const-string p1, "Ok"

    new-instance v2, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;

    invoke-direct {v2, p0, v0, p2}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$1;-><init>(Lcom/arcai/netcut/UI/JNetCutBlackListFragment;Landroid/widget/EditText;[B)V

    invoke-virtual {v1, p1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x0

    const-string p1, "Cancel"

    new-instance p2, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$2;

    const/4 v5, 0x4

    invoke-direct {p2, p0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment$2;-><init>(Lcom/arcai/netcut/UI/JNetCutBlackListFragment;)V

    const/4 v5, 0x2

    invoke-virtual {v1, p1, p2}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return-void

    const/4 v5, 0x2
.end method


# virtual methods
.method public OnUIDataChange()V
    .locals 2

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_BlackListAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    const/4 v1, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->notifyDataSetChanged()V

    nop

    return-void

    const/4 v1, 0x6
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v2, 0x2

    const v1, 0x7f07002e

    const/4 v2, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_0

    const/4 v1, 0x1

    :cond_0
    const/4 v2, 0x2

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x2

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    if-nez p1, :cond_1

    nop

    return-void

    const/4 v0, 0x7

    :cond_1
    iget-object v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sName:Ljava/lang/String;

    const/4 v2, 0x4

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sMacBuf:[B

    const/4 v2, 0x1

    invoke-direct {p0, v0, p1}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->DlgSetNodeName(Ljava/lang/String;[B)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x4
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f090032

    const/4 v1, 0x4

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f07009f

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListViewBase;

    const/4 v1, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_BlackListView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

    const/4 v1, 0x2

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->GetParentActivity()Landroid/app/Activity;

    move-result-object p3

    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v1, 0x4

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_blacklist:Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;

    const/4 v1, 0x2

    invoke-direct {p1, p3, p2, p0, v0}, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;-><init>(Landroid/content/Context;ILandroid/view/View$OnClickListener;Lcom/arcai/netcut/JExpandListView/JListItemManager;)V

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_BlackListAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_BlackListView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_BlackListAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    const/4 v1, 0x2

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/JExpandListView/JListViewBase;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x5

    return-object p1

    const/4 v1, 0x7
.end method
