.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v0, 0x7

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x130

    const/4 v1, 0x3

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->m_nTotalSize:I

    const/16 v0, 0x15

    const/4 v1, 0x4

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x7

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;

    const/4 v1, 0x0

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;-><init>()V

    const/4 v1, 0x5

    return-object v0

    const/4 v1, 0x4
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x6

    return-object v0

    const/4 v1, 0x7
.end method

.method public GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 2

    const/4 v1, 0x5

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;-><init>()V

    const/4 v1, 0x0

    return-object v0

    const/4 v1, 0x7
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v3, 0x0

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->m_nTotalSize:I

    const/4 v3, 0x5

    if-eq v2, v1, :cond_0

    const/4 v3, 0x5

    return v0

    const/4 v0, 0x0

    :cond_0
    const/4 v1, 0x3

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->TypeID()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    const/4 v2, 0x7

    :cond_1
    const/4 v3, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x4

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v3, 0x6

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x3

    const/4 p1, 0x1

    return p1

    const/4 v0, 0x5

    :catch_0
    const/4 v3, 0x1

    return v0

    const/4 v1, 0x2
.end method

.method public WriteBuffer()Z
    .locals 2

    const/4 v1, 0x6

    const/4 v0, 0x0

    return v0

    const/4 v0, 0x2
.end method
