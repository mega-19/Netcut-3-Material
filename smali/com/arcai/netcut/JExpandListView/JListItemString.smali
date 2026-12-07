.class public Lcom/arcai/netcut/JExpandListView/JListItemString;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# instance fields
.field public m_sUrl:Ljava/lang/String;

.field public m_sUrlName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v0, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x1

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_nTypeID:I

    nop

    return-void

    const/4 v1, 0x5
.end method


# virtual methods
.method public GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListItemViewString;

    const/4 v1, 0x1

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListItemViewString;-><init>()V

    return-object v0

    const/4 v0, 0x5
.end method

.method public SetUrls(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrl:Ljava/lang/String;

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrlName:Ljava/lang/String;

    const/4 v0, 0x4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrl:Ljava/lang/String;

    const/4 v0, 0x6

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ":"

    const/4 v0, 0x4

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x5

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrlName:Ljava/lang/String;

    const/4 v0, 0x5

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemString;->SetHashCode(Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public UpdateBufferFrom(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 2

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemString;

    const/4 v1, 0x4

    iget-object v0, p1, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrlName:Ljava/lang/String;

    const/4 v1, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrlName:Ljava/lang/String;

    const/4 v1, 0x7

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrl:Ljava/lang/String;

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemString;->m_sUrl:Ljava/lang/String;

    return-void

    const/4 v1, 0x2
.end method
