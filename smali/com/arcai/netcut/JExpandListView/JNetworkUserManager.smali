.class public Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;
.super Lcom/arcai/netcut/JExpandListView/JListItemManager;


# instance fields
.field public m_BrandCount:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public m_Items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemManager;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    const/4 v1, 0x5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    nop

    return-void

    const/4 v1, 0x7
.end method


# virtual methods
.method public AddType(I)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_TypeMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x3

    if-nez v0, :cond_0

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_TypeMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_TypeMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    nop

    return-void

    const/4 v1, 0x2
.end method

.method public GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v1, 0x4

    return-object p1

    const/4 v0, 0x4
.end method

.method public GetAt(Ljava/lang/String;)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_HashItems:Ljava/util/Map;

    const/4 v1, 0x6

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x4

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    return-object p1

    const/4 v0, 0x5
.end method

.method public GetBrandData()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JExpandListView/JUserPieChartData;",
            ">;"
        }
    .end annotation

    const/4 v6, 0x6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    const/4 v6, 0x3

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v6, 0x5

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v6, 0x6

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    const/4 v6, 0x0

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v6, 0x7

    add-int/2addr v2, v3

    const/4 v6, 0x0

    goto :goto_0

    const/4 v3, 0x0

    :cond_0
    const/4 v6, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    const/4 v6, 0x4

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    const/4 v6, 0x7

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v6, 0x2

    if-eqz v3, :cond_1

    const/4 v6, 0x7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v6, 0x6

    new-instance v4, Lcom/arcai/netcut/JExpandListView/JUserPieChartData;

    const/4 v6, 0x2

    invoke-direct {v4}, Lcom/arcai/netcut/JExpandListView/JUserPieChartData;-><init>()V

    const/4 v6, 0x6

    iput-object v3, v4, Lcom/arcai/netcut/JExpandListView/JUserPieChartData;->m_sBrandName:Ljava/lang/String;

    const/4 v6, 0x2

    iget-object v5, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v6, 0x5

    check-cast v3, Ljava/lang/Integer;

    const/4 v6, 0x3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v6, 0x5

    int-to-float v3, v3

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v3, v5

    const/4 v6, 0x2

    int-to-float v5, v2

    div-float/2addr v3, v5

    iput v3, v4, Lcom/arcai/netcut/JExpandListView/JUserPieChartData;->m_fPrecent:F

    const/4 v6, 0x6

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x3

    goto :goto_1

    const/4 v2, 0x4

    :cond_1
    const/4 v6, 0x6

    return-object v0

    const/4 v5, 0x1
.end method

.method public GetCount()I
    .locals 2

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    const/4 v1, 0x7

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x7

    return v0

    const/4 v0, 0x7
.end method

.method public GetTopBrand()Ljava/util/Map$Entry;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->sortByValue(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    const/4 v2, 0x2

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v2, 0x7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    check-cast v0, Ljava/util/Map$Entry;

    return-object v0

    const/4 v1, 0x2

    :cond_0
    const/4 v0, 0x5

    const/4 v0, 0x0

    const/4 v2, 0x3

    return-object v0

    const/4 v0, 0x3
.end method

.method public GetType(I)I
    .locals 2

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    const/4 v1, 0x3

    if-nez p1, :cond_0

    const/4 p1, 0x5

    const/4 p1, 0x1

    const/4 v1, 0x3

    return p1

    const/4 v1, 0x1

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_TypeMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result p1

    const/4 v1, 0x7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Ljava/lang/Integer;

    const/4 v1, 0x2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x1

    return p1

    const/4 v0, 0x4
.end method

.method public GetTypeCount()I
    .locals 2

    const/4 v1, 0x6

    const/16 v0, 0x64

    const/4 v1, 0x3

    return v0

    const/4 v1, 0x1
.end method

.method public GetViewHolder(I)Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    const/4 v0, 0x4

    return-object p1

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    move-result-object p1

    return-object p1

    const/4 v0, 0x3
.end method

.method public add(Lcom/arcai/netcut/JExpandListView/JListItemBase;Z)V
    .locals 6

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->AddType(I)V

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->bHasHashCode()Z

    move-result v0

    const/4 v5, 0x5

    const/4 v1, 0x0

    const/4 v5, 0x3

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_HashItems:Ljava/util/Map;

    iget-object v3, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v5, 0x7

    check-cast v0, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    if-eqz v0, :cond_0

    const/4 v5, 0x3

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->UpdateBufferFrom(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    move v0, v1

    move v0, v1

    goto :goto_0

    const/4 v5, 0x4

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_HashItems:Ljava/util/Map;

    const/4 v5, 0x3

    iget-object v3, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    invoke-interface {v0, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    move v0, v2

    move v0, v2

    :goto_0
    if-eqz v0, :cond_3

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v0

    const/4 v5, 0x5

    if-ne v0, v2, :cond_3

    move-object v0, p1

    move-object v0, p1

    const/4 v5, 0x2

    check-cast v0, Lcom/arcai/netcut/JNetWorkNode2;

    iget-object v3, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x1

    check-cast v3, Ljava/lang/Integer;

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v5, 0x5

    add-int/2addr v3, v2

    const/4 v5, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x7

    goto :goto_1

    const/4 v0, 0x7

    :cond_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_1
    iget-object v3, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    const/4 v5, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x3

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    const/4 v5, 0x5

    if-eqz p2, :cond_4

    const/4 v5, 0x5

    iget-boolean p2, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bNeedSort:Z

    const/4 v5, 0x3

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    const/4 v5, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->CompareBy()Ljava/util/Comparator;

    move-result-object p1

    const/4 v5, 0x0

    invoke-static {p2, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_4
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v5, 0x2

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v5, 0x7

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v5, 0x0

    iput p2, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_nGroupCount:I

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public clear()V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_TypeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_HashItems:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->m_BrandCount:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void

    const/4 v0, 0x7
.end method

.method public move(Ljava/util/HashMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
            ">;)V"
        }
    .end annotation

    const/4 v7, 0x3

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x3

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v7, 0x1

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    const/4 v7, 0x6

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v7, 0x7

    const/4 v3, 0x0

    move v4, v3

    move v4, v3

    :goto_0
    const/4 v7, 0x3

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    const/4 v7, 0x6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x4

    check-cast v5, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v7, 0x5

    if-ne v4, v0, :cond_0

    const/4 v7, 0x4

    move v6, v1

    goto :goto_1

    const/4 v6, 0x1

    :cond_0
    move v6, v3

    :goto_1
    invoke-virtual {p0, v5, v6}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->add(Lcom/arcai/netcut/JExpandListView/JListItemBase;Z)V

    add-int/lit8 v4, v4, 0x1

    const/4 v7, 0x5

    goto :goto_0

    const/4 v4, 0x1

    :cond_1
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    return-void

    const/4 v5, 0x7
.end method
