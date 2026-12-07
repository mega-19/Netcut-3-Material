.class public Lcom/arcai/netcut/JExpandListView/JListViewAdapter;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
        ">;"
    }
.end annotation


# instance fields
.field m_Context:Landroid/content/Context;

.field public m_Items:Lcom/arcai/netcut/JExpandListView/JListItemManager;

.field m_OnClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/view/View$OnClickListener;Lcom/arcai/netcut/JExpandListView/JListItemManager;)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0, p1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Context:Landroid/content/Context;

    iput-object p3, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_OnClickListener:Landroid/view/View$OnClickListener;

    iput-object p4, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Items:Lcom/arcai/netcut/JExpandListView/JListItemManager;

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public getCount()I
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Items:Lcom/arcai/netcut/JExpandListView/JListItemManager;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->GetCount()I

    move-result v0

    const/4 v1, 0x6

    return v0

    const/4 v0, 0x3
.end method

.method public getItemViewType(I)I
    .locals 2

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Items:Lcom/arcai/netcut/JExpandListView/JListItemManager;

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->GetType(I)I

    move-result p1

    const/4 v1, 0x0

    return p1

    const/4 v0, 0x6
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    iget-object p3, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Items:Lcom/arcai/netcut/JExpandListView/JListItemManager;

    const/4 v3, 0x6

    invoke-virtual {p3, p1}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p3

    const/4 v3, 0x7

    if-nez p3, :cond_0

    return-object p2

    const/4 v2, 0x5

    :cond_0
    if-nez p2, :cond_2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Items:Lcom/arcai/netcut/JExpandListView/JListItemManager;

    const/4 v3, 0x7

    invoke-virtual {v1, p1}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->GetResourceID()I

    move-result p2

    const/4 v3, 0x6

    invoke-virtual {v0, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_OnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, p2, v0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->PumpUpViewID(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    goto :goto_0

    const/4 v3, 0x5

    :cond_1
    move-object v1, v2

    goto :goto_0

    const/4 v3, 0x1

    :cond_2
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    move-object v1, v0

    const/4 v3, 0x2

    check-cast v1, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    :cond_3
    :goto_0
    const/4 v0, 0x7

    const/4 v0, 0x0

    iget-boolean v2, p3, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHasGroup:Z

    if-eqz v2, :cond_4

    const/4 v3, 0x0

    if-nez p1, :cond_4

    const/4 v0, 0x1

    const/4 v0, 0x1

    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual {v1, p3, v0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->UpdateView(Lcom/arcai/netcut/JExpandListView/JListItemBase;Z)V

    :cond_5
    const/4 v3, 0x2

    return-object p2

    const/4 v2, 0x6
.end method

.method public getViewTypeCount()I
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->m_Items:Lcom/arcai/netcut/JExpandListView/JListItemManager;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->GetTypeCount()I

    move-result v0

    return v0

    const/4 v0, 0x6
.end method
