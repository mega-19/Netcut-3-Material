.class public Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;
.super Lcom/arcai/netcut/JExpandListView/JListItemManager;


# instance fields
.field m_Items:Ljava/util/ArrayList;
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

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemManager;-><init>()V

    const/4 v1, 0x3

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    const/4 v1, 0x5

    return-void

    const/4 v1, 0x2
.end method


# virtual methods
.method public GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x7

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    return-object p1

    const/4 v0, 0x1
.end method

.method public GetAt(Ljava/lang/String;)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_HashItems:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x1

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v1, 0x3

    return-object p1

    const/4 v0, 0x5
.end method

.method public GetCount()I
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    return v0

    const/4 v1, 0x2
.end method

.method public GetType(I)I
    .locals 2

    const/4 v1, 0x5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    const/4 v1, 0x1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    const/4 v0, 0x5

    :cond_0
    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_TypeMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x6

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Ljava/lang/Integer;

    const/4 v1, 0x7

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    const/4 v1, 0x0
.end method

.method public GetTypeCount()I
    .locals 2

    const/16 v0, 0x64

    return v0

    const/4 v0, 0x6
.end method

.method public GetViewHolder(I)Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    const/4 v0, 0x3

    if-nez p1, :cond_0

    const/4 p1, 0x5

    const/4 p1, 0x0

    const/4 v0, 0x3

    return-object p1

    const/4 v0, 0x3

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    move-result-object p1

    const/4 v0, 0x3

    return-object p1

    const/4 v0, 0x5
.end method

.method public add(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_TypeMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x0

    if-nez v0, :cond_0

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_TypeMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_TypeMap:Ljava/util/Map;

    const/4 v3, 0x4

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 v3, 0x2

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->bHasHashCode()Z

    move-result v0

    const/4 v3, 0x2

    if-eqz v0, :cond_2

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_HashItems:Ljava/util/Map;

    const/4 v3, 0x2

    iget-object v1, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x7

    check-cast v0, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    if-eqz v0, :cond_1

    const/4 v3, 0x6

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->UpdateBufferFrom(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v3, 0x2

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_HashItems:Ljava/util/Map;

    iget-object v1, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    const/4 v3, 0x1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x4

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    const/4 v3, 0x5

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x6

    iput v0, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_nGroupCount:I

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public clear()V
    .locals 2

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_TypeMap:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_HashItems:Ljava/util/Map;

    const/4 v1, 0x7

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    const/4 v1, 0x6

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x5

    return-void

    const/4 v0, 0x0
.end method

.method public remove(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 2

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->bHasHashCode()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_HashItems:Ljava/util/Map;

    const/4 v1, 0x1

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_HashItems:Ljava/util/Map;

    const/4 v1, 0x4

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    const/4 v1, 0x6

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x3

    if-lez p1, :cond_1

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    const/4 v1, 0x2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x7

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->m_Items:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    iput v0, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_nGroupCount:I

    :cond_1
    nop

    return-void

    const/4 v0, 0x5
.end method
