.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# instance fields
.field public m_sHostname:Ljava/lang/String;

.field public m_sMacBuf:[B


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v1, 0x0

    const/4 v0, 0x6

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sMacBuf:[B

    const/4 v1, 0x7

    const-string v0, ""

    const/4 v1, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sHostname:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x111

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_nTotalSize:I

    const/16 v0, 0xa

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;-><init>()V

    const/4 v1, 0x5

    return-object v0

    const/4 v0, 0x4
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x2

    return-object v0

    const/4 v1, 0x4
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_nTotalSize:I

    if-eq v2, v1, :cond_0

    return v0

    const/4 v1, 0x4

    :cond_0
    const/4 v4, 0x7

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->TypeID()I

    move-result v2

    const/4 v4, 0x4

    if-eq v1, v2, :cond_1

    return v0

    const/4 v4, 0x7

    :cond_1
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v4, 0x4

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/4 v4, 0x4

    const/16 p1, 0x8

    const/16 v2, 0xe

    const/4 v4, 0x2

    invoke-static {v1, p1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    const/4 v4, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sMacBuf:[B

    const/4 v4, 0x6

    const/16 p1, 0x10d

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x0

    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x7

    invoke-direct {v3, v1, v2, p1}, Ljava/lang/String;-><init>([BII)V

    const/4 v4, 0x3

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sHostname:Ljava/lang/String;
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x1

    const/4 p1, 0x1

    const/4 v4, 0x6

    return p1

    const/4 v3, 0x5

    :catch_0
    return v0

    const/4 v2, 0x5
.end method

.method public WriteBuffer()Z
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x3

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sMacBuf:[B

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/lit16 v0, v0, 0xff

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x1

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sHostname:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x3

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sHostname:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/4 v3, 0x5

    return v0

    const/4 v3, 0x6
.end method
