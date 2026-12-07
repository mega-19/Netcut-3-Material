.class public Lcom/arcai/netcut/JExpandListView/JOptionItemManager;
.super Lcom/arcai/netcut/JExpandListView/JListItemManager;


# instance fields
.field public m_Context:Landroid/content/Context;

.field public m_SettingArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
            ">;"
        }
    .end annotation
.end field

.field m_SettingMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/arcai/netcut/JExpandListView/JArrayListGroup;",
            ">;"
        }
    .end annotation
.end field

.field public m_SettingPositionMap:Ljava/util/Map;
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
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    const/4 v3, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemManager;-><init>()V

    const/4 v3, 0x5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    const/4 v3, 0x4

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingMap:Ljava/util/Map;

    const/4 v3, 0x3

    new-instance v0, Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x2

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingArray:Ljava/util/ArrayList;

    const/4 v3, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_Context:Landroid/content/Context;

    const/4 v3, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v3, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x6

    const/16 v1, 0x16

    const/4 v3, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v3, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x3

    const/4 v1, 0x5

    const/4 v3, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v3, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x7

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x6

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v3, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x5

    const/16 v1, 0x8

    const/4 v3, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x7

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v3, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x6

    const/16 v1, 0xb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x3

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v3, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x6

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JListItemString;

    const/4 v3, 0x3

    invoke-direct {p1}, Lcom/arcai/netcut/JExpandListView/JListItemString;-><init>()V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_Context:Landroid/content/Context;

    const v1, 0x7f0d0082

    const/4 v3, 0x3

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x3

    const-string v1, "local://speedtest"

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemString;->SetUrls(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->OnMessage(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V


    nop

    return-void

    const/4 v3, 0x1
.end method


# virtual methods
.method public GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x4

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    return-object p1

    const/4 v0, 0x3
.end method

.method public GetCount()I
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x6

    return v0

    const/4 v0, 0x6
.end method

.method public GetID(Lcom/arcai/netcut/JExpandListView/JListItemBase;)I
    .locals 3

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->TypeID()I

    move-result v0

    const/4 v2, 0x0

    const/4 v1, 0x6

    const/4 v2, 0x2

    if-ne v0, v1, :cond_0

    const/4 v2, 0x5

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x7

    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    :cond_0
    return v0

    const/4 v2, 0x3
.end method

.method public GetType(I)I
    .locals 2

    const/4 v1, 0x7

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x2

    const/4 p1, 0x1

    const/4 v1, 0x7

    return p1

    const/4 v0, 0x6

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->GetID(Lcom/arcai/netcut/JExpandListView/JListItemBase;)I

    move-result p1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_TypeMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x5

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x6

    check-cast p1, Ljava/lang/Integer;

    const/4 v1, 0x5

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x2

    return p1

    const/4 v1, 0x2
.end method

.method public OnMessage(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->GetID(Lcom/arcai/netcut/JExpandListView/JListItemBase;)I

    move-result v0

    const/4 v4, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_TypeMap:Ljava/util/Map;

    const/4 v4, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v4, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_TypeMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x5

    iget-object v3, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_TypeMap:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x7

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->bHasHashCode()Z

    move-result v1

    const/4 v4, 0x7

    if-eqz v1, :cond_2

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_HashItems:Ljava/util/Map;

    iget-object v2, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    const/4 v4, 0x7

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x1

    check-cast v1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v4, 0x5

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->UpdateBufferFrom(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v1, 0x5

    :cond_1
    const/4 v4, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_HashItems:Ljava/util/Map;

    iget-object v2, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 v4, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x7

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x0

    check-cast v1, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    const/4 v4, 0x2

    if-nez v1, :cond_3

    new-instance v1, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    const/4 v4, 0x5

    invoke-direct {v1}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;-><init>()V

    const/4 v4, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x7

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-virtual {v1, p1}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->ReloadMap2Array()V

    nop

    return-void

    const/4 v3, 0x2
.end method

.method ReloadMap2Array()V
    .locals 1

    invoke-virtual {p0}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->ReloadMap2ArrayUI()V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method ReloadMap2ArrayUI()V
    .locals 4

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingArray:Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x5

    check-cast v1, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->m_SettingArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_0
    const/4 v3, 0x3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    const/4 v0, 0x1

    :cond_1
    return-void

    const/4 v1, 0x7
.end method
