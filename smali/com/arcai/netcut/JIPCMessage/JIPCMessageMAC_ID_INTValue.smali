.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# instance fields
.field public m_nID:I

.field public m_nValue:I

.field public m_sMacBuf:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v0, 0x7

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x16

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nTotalSize:I

    const/16 v0, 0xc

    const/4 v1, 0x1

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v1, 0x6

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    return-object v0

    const/4 v1, 0x1
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    return-object v0

    const/4 v1, 0x4
.end method

.method public IsSame(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;)Z
    .locals 4

    const/4 v3, 0x4

    iget-object v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_sMacBuf:[B

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_sMacBuf:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    const/4 v1, 0x3

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    const/4 v1, 0x6

    :cond_0
    const/4 v3, 0x0

    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nID:I

    iget v2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nID:I

    if-ne v0, v2, :cond_2

    const/4 v3, 0x6

    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nValue:I

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nValue:I

    if-eq v0, p1, :cond_1

    goto :goto_0

    const/4 v1, 0x3

    :cond_1
    const/4 p1, 0x0

    const/4 p1, 0x1

    return p1

    const/4 v0, 0x6

    :cond_2
    :goto_0
    const/4 v3, 0x4

    return v1

    const/4 v1, 0x2
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 4

    const/4 v0, 0x3

    const/4 v0, 0x0

    :try_start_0
    const/4 v3, 0x5

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v3, 0x4

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nTotalSize:I

    if-eq v2, v1, :cond_0

    const/4 v3, 0x0

    return v0

    const/4 v2, 0x2

    :cond_0
    const/4 v3, 0x4

    const/4 v1, 0x4

    const/4 v3, 0x0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->TypeID()I

    move-result v2

    const/4 v3, 0x5

    if-eq v1, v2, :cond_1

    const/4 v3, 0x4

    return v0

    const/4 v3, 0x7

    :cond_1
    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x2

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v3, 0x3

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/16 p1, 0x8

    const/4 v3, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v3, 0x6

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nID:I

    const/4 v3, 0x1

    const/16 p1, 0xc

    const/4 v3, 0x0

    const/16 v2, 0x12

    invoke-static {v1, p1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    const/4 v3, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_sMacBuf:[B

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v3, 0x7

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nValue:I
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x6

    const/4 p1, 0x1

    const/4 v3, 0x0

    return p1

    const/4 v0, 0x1

    :catch_0
    const/4 v3, 0x2

    return v0

    const/4 v3, 0x5
.end method

.method public WriteBuffer()Z
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nID:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_sMacBuf:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x7

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nValue:I

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    const/4 v0, 0x0

    return v0

    const/4 v1, 0x3
.end method
