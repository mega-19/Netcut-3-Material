.class public Lcom/arcai/netcut/JExpandListView/JListItemManager;
.super Ljava/lang/Object;


# instance fields
.field public m_GroupItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JExpandListView/JArrayListGroup;",
            ">;"
        }
    .end annotation
.end field

.field public m_GroupOrder:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field m_HashItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
            ">;"
        }
    .end annotation
.end field

.field m_MapGroup2ItemList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JExpandListView/JArrayListGroup;",
            ">;"
        }
    .end annotation
.end field

.field m_TypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_TypeMap:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x7

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupOrder:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_HashItems:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    const/4 v1, 0x0

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x6

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_MapGroup2ItemList:Ljava/util/Map;

    const/4 v1, 0x5

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    move v1, v0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    const/4 v2, 0x0

    :try_start_0
    const/4 v4, 0x0

    iget-object v3, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    iget-object v3, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    const/4 v4, 0x4

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x7

    check-cast v3, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    const/4 v4, 0x6

    invoke-virtual {v3}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->size()I

    move-result v3

    const/4 v4, 0x4

    add-int/2addr v3, v1

    if-ge p1, v3, :cond_0

    const/4 v4, 0x2

    iget-object v3, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x4

    check-cast v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    const/4 v4, 0x3

    sub-int/2addr p1, v1

    const/4 v4, 0x2

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v4, 0x4

    return-object p1

    const/4 v4, 0x7

    :cond_0
    iget-object v3, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    const/4 v4, 0x4

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x5

    check-cast v3, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    invoke-virtual {v3}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->size()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x3

    add-int/2addr v1, v3

    const/4 v4, 0x3

    add-int/lit8 v0, v0, 0x1

    const/4 v4, 0x3

    goto :goto_0

    const/4 v4, 0x1

    :cond_1
    const/4 v4, 0x6

    return-object v2

    const/4 v4, 0x0

    :catch_0
    return-object v2

    const/4 v2, 0x1
.end method

.method public GetAt(Ljava/lang/String;)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 2

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_HashItems:Ljava/util/Map;

    const/4 v1, 0x2

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v1, 0x3

    return-object p1

    const/4 v0, 0x5
.end method

.method public GetCount()I
    .locals 4

    const/4 v0, 0x7

    const/4 v0, 0x0

    const/4 v3, 0x5

    move v1, v0

    :goto_0
    const/4 v3, 0x4

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    check-cast v2, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    invoke-virtual {v2}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->size()I

    move-result v2

    const/4 v3, 0x0

    add-int/2addr v1, v2

    const/4 v3, 0x4

    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x2

    goto :goto_0

    const/4 v2, 0x0

    :cond_0
    return v1

    const/4 v3, 0x0
.end method

.method public GetType(I)I
    .locals 2

    const/4 v1, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    const/4 v0, 0x0

    :cond_0
    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_TypeMap:Ljava/util/Map;

    const/4 v1, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x5

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    const/4 v1, 0x3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    const/4 v0, 0x2
.end method

.method public GetTypeCount()I
    .locals 2

    const/16 v0, 0x64

    return v0

    const/4 v0, 0x2
.end method

.method public GetViewHolder(I)Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 1

    const/4 v0, 0x6

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    const/4 v0, 0x2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    const/4 p1, 0x0

    return-object p1

    const/4 v0, 0x3

    :cond_0
    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    move-result-object p1

    const/4 v0, 0x7

    return-object p1

    const/4 v0, 0x1
.end method

.method public SetGroupOrder(Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupOrder:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    return-void

    const/4 v1, 0x7
.end method

.method public add(Lcom/arcai/netcut/JExpandListView/JListItemBase;Z)V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_TypeMap:Ljava/util/Map;

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x6

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_TypeMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v1

    const/4 v3, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_TypeMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 v3, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->bHasHashCode()Z

    move-result v0

    const/4 v3, 0x5

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_HashItems:Ljava/util/Map;

    const/4 v3, 0x4

    iget-object v1, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x3

    check-cast v0, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v3, 0x3

    if-eqz v0, :cond_1

    const/4 v3, 0x4

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->UpdateBufferFrom(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    return-void

    const/4 v2, 0x1

    :cond_1
    const/4 v3, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_HashItems:Ljava/util/Map;

    iget-object v1, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 v3, 0x4

    iget-boolean v0, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHasGroup:Z

    if-nez v0, :cond_3

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_MapGroup2ItemList:Ljava/util/Map;

    const/4 v3, 0x7

    const-string v1, ""

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x0

    check-cast v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    const/4 v3, 0x2

    goto :goto_0

    const/4 v0, 0x3

    :cond_3
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_MapGroup2ItemList:Ljava/util/Map;

    iget-object v1, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sGroupName:Ljava/lang/String;

    const/4 v3, 0x4

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x5

    check-cast v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    if-nez v0, :cond_5

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    const/4 v3, 0x2

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;-><init>()V

    iget-object v1, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sGroupName:Ljava/lang/String;

    iput-object v1, v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_sGroupName:Ljava/lang/String;

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupOrder:Ljava/util/Map;

    iget-object v2, v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_sGroupName:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x3

    iput v1, v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_nPosition:I

    :cond_4
    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_MapGroup2ItemList:Ljava/util/Map;

    iget-object v2, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sGroupName:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    invoke-static {}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->getCompByName()Ljava/util/Comparator;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_5
    :goto_0
    const/4 v3, 0x7

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_6

    iget-boolean p2, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bNeedSort:Z

    if-eqz p2, :cond_6

    const/4 v3, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->CompareBy()Ljava/util/Comparator;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_6
    const/4 v3, 0x3

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v3, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->size()I

    move-result p2

    const/4 v3, 0x1

    iput p2, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_nGroupCount:I

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public clear()V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_TypeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupOrder:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_MapGroup2ItemList:Ljava/util/Map;

    const/4 v3, 0x2

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_HashItems:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_GroupItems:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemManager;->m_MapGroup2ItemList:Ljava/util/Map;

    iget-object v2, v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_sGroupName:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x2

    iget-object v0, v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_sGroupName:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v3, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->SetGroupOrder(Ljava/lang/String;Ljava/lang/Integer;)V

    nop

    return-void

    const/4 v0, 0x1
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

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v7, 0x6

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    const/4 v7, 0x0

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v7, 0x2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v7, 0x7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v7, 0x2

    if-ne v4, v0, :cond_0

    const/4 v7, 0x6

    move v6, v1

    move v6, v1

    goto :goto_1

    const/4 v5, 0x2

    :cond_0
    move v6, v3

    :goto_1
    const/4 v7, 0x7

    invoke-virtual {p0, v5, v6}, Lcom/arcai/netcut/JExpandListView/JListItemManager;->add(Lcom/arcai/netcut/JExpandListView/JListItemBase;Z)V

    const/4 v7, 0x4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    const/4 v0, 0x6

    :cond_1
    const/4 v7, 0x3

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    nop

    return-void

    const/4 v7, 0x6
.end method
