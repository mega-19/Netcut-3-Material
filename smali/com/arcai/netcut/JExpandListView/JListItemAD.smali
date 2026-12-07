.class public Lcom/arcai/netcut/JExpandListView/JListItemAD;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/16 v0, 0x3e9

    const/4 v1, 0x5

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemAD;->m_nTypeID:I

    return-void

    const/4 v1, 0x5
.end method


# virtual methods
.method public GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;

    const/4 v2, 0x0

    iget v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemAD;->m_nTypeID:I

    invoke-direct {v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;-><init>(I)V

    const/4 v2, 0x0

    return-object v0

    const/4 v0, 0x3
.end method

.method public SetAdID(I)V
    .locals 1

    iput p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemAD;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public UpdateBufferFrom(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 1

    return-void

    const/4 v0, 0x6
.end method
