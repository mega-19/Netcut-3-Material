.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# instance fields
.field public m_bSuccess:Z

.field public m_sOrderToken:Ljava/lang/String;

.field public m_sRequest:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x1213

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_nTotalSize:I

    const/16 v0, 0x11

    const/4 v1, 0x0

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_nTypeID:I

    return-void

    const/4 v1, 0x6
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x3

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrder;

    const/4 v1, 0x1

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrder;-><init>()V

    const/4 v1, 0x7

    return-object v0

    const/4 v1, 0x3
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x6

    return-object v0

    const/4 v1, 0x2
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 6

    const/4 v5, 0x4

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v5, 0x6

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_nTotalSize:I

    if-eq v2, v1, :cond_0

    const/4 v5, 0x3

    return v0

    const/4 v1, 0x0

    :cond_0
    const/4 v5, 0x1

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->TypeID()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    const/4 v4, 0x7

    :cond_1
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v5, 0x7

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v5, 0x2

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/4 v5, 0x4

    const/16 p1, 0x8

    const/4 v5, 0x6

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x6

    const/16 v3, 0x9

    const/4 v5, 0x6

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v5, 0x1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    const/4 v5, 0x2

    move p1, v2

    goto :goto_0

    const/4 v0, 0x5

    :cond_2
    move p1, v0

    move p1, v0

    :goto_0
    const/4 v5, 0x2

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_bSuccess:Z

    const/4 v5, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    const/16 v4, 0x209

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x2

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v1, v3, p1}, Ljava/lang/String;-><init>([BII)V

    const/4 v5, 0x5

    iput-object v4, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_sOrderToken:Ljava/lang/String;

    const/4 v5, 0x5

    const/16 p1, 0x20d

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v4, 0x120f

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    const/4 v5, 0x4

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v1, p1, v3}, Ljava/lang/String;-><init>([BII)V

    const/4 v5, 0x1

    iput-object v4, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;->m_sRequest:Ljava/lang/String;
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x3

    return v2

    const/4 v3, 0x2

    :catch_0
    return v0

    const/4 v1, 0x3
.end method

.method public WriteBuffer()Z
    .locals 2

    const/4 v0, 0x7

    const/4 v0, 0x1

    return v0

    const/4 v0, 0x2
.end method
