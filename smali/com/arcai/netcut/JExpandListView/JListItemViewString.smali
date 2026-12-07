.class public Lcom/arcai/netcut/JExpandListView/JListItemViewString;
.super Lcom/arcai/netcut/JExpandListView/JListItemViewBase;


# instance fields
.field m_ListItemUrl:Lcom/arcai/netcut/JExpandListView/JListItemString;

.field m_TextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;-><init>()V

    const/4 v1, 0x0

    const v0, 0x7f090049

    const/4 v1, 0x3

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_nResourceID:I

    const/4 v0, 0x3

    const/4 v0, 0x0

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_nTypeID:I

    nop

    return-void

    const/4 v1, 0x0
.end method


# virtual methods
.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const p2, 0x7f070080

    const/4 v0, 0x7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x3

    check-cast p1, Landroid/widget/TextView;

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_TextView:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_TextView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 3

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v0

    invoke-virtual {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->TypeID()I

    move-result v1

    const/4 v2, 0x4

    if-eq v0, v1, :cond_0

    return-void

    const/4 v2, 0x2

    :cond_0
    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemString;

    const/4 v2, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_ListItemUrl:Lcom/arcai/netcut/JExpandListView/JListItemString;

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_TextView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_ListItemUrl:Lcom/arcai/netcut/JExpandListView/JListItemString;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrlName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    const/4 v0, 0x5
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f070080

    if-ne p1, v0, :goto_0

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_ListItemUrl:Lcom/arcai/netcut/JExpandListView/JListItemString;

    if-eqz p1, :goto_0

    iget-object v0, p1, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrl:Ljava/lang/String;

    const-string v1, "local://speedtest"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_open

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/arcai/netcut/MdSpeedTest;->start(Landroid/content/Context;)V

    return-void

    :cond_open
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    iget-object p1, p1, Lcom/arcai/netcut/JFragmentBase;->m_Parent:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    iget-object p1, p1, Lcom/arcai/netcut/JFragmentBase;->m_Parent:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_ListItemUrl:Lcom/arcai/netcut/JExpandListView/JListItemString;

    iget-object v1, v1, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrl:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->ShowInterAd(ZLjava/lang/String;)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->GetParentActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;->m_ListItemUrl:Lcom/arcai/netcut/JExpandListView/JListItemString;

    iget-object v2, v2, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrl:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    nop

    return-void
.end method
