.class public Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;
.super Lcom/arcai/netcut/JExpandListView/JListItemViewBase;


# instance fields
.field public m_MessageRootStatus:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

.field public m_ViewRootStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;-><init>()V

    const v0, 0x7f090046

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_nResourceID:I

    const/16 v0, 0xb

    const/4 v1, 0x3

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_nTypeID:I

    nop

    return-void

    const/4 v1, 0x0
.end method


# virtual methods
.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const p2, 0x7f0700ba

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x3

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_ViewRootStatus:Landroid/widget/TextView;

    const/4 v0, 0x5

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_ViewRootStatus:Landroid/widget/TextView;

    const/4 v0, 0x3

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x2
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 3

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_MessageRootStatus:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_ViewRootStatus:Landroid/widget/TextView;

    if-eqz p1, :goto_0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_MessageRootStatus:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_disabled

    const v0, 0x7f0d00b9

    const v1, 0x7f040066

    goto :goto_set

    :cond_disabled
    const v0, 0x7f0d00ba

    const v1, 0x7f040067

    :goto_set
    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {v2}, Lcom/arcai/netcut/JFragmentBase;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    return-void
.end method

.method public StartURL(Ljava/lang/String;)V
    .locals 4

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    const/4 v3, 0x6

    iget-object v0, v0, Lcom/arcai/netcut/JFragmentBase;->m_Parent:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    if-eqz v0, :cond_0

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    iget-object v0, v0, Lcom/arcai/netcut/JFragmentBase;->m_Parent:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->ShowInterAd(ZLjava/lang/String;)V

    goto :goto_0

    const/4 v2, 0x6

    :cond_0
    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {v0}, Lcom/arcai/netcut/JFragmentBase;->GetParentActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const/4 v3, 0x1

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void

    const/4 v3, 0x7
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method
