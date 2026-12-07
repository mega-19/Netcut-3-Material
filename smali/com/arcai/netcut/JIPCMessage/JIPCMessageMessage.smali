.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;
.super Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;


# instance fields
.field public m_sMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const/4 v0, 0x5

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    nop

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x40c

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_nTotalSize:I

    const/4 v1, 0x2

    const/4 v0, 0x5

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_nTypeID:I

    return-void

    const/4 v1, 0x7
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x4

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;

    const/4 v1, 0x4

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;-><init>()V

    return-object v0

    const/4 v1, 0x0
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x7

    return-object v0

    const/4 v1, 0x5
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 5

    const/4 v4, 0x1

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v4, 0x1

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_nTotalSize:I

    if-eq v2, v1, :cond_0

    const/4 v4, 0x7

    return v0

    const/4 v0, 0x1

    :cond_0
    const/4 v4, 0x0

    const/4 v1, 0x4

    const/4 v4, 0x6

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->TypeID()I

    move-result v2

    const/4 v4, 0x2

    if-eq v1, v2, :cond_1

    return v0

    const/4 v2, 0x5

    :cond_1
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x4

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v4, 0x6

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/16 p1, 0x8

    const/4 v4, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x7

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v4, 0x0

    const/16 v2, 0xc

    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x6

    invoke-direct {v3, v1, v2, p1}, Ljava/lang/String;-><init>([BII)V

    const/4 v4, 0x7

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_sMessage:Ljava/lang/String;
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x2

    const/4 p1, 0x1

    return p1

    const/4 v3, 0x2

    :catch_0
    const/4 v4, 0x5

    return v0

    const/4 v3, 0x3
.end method

.method public WriteBuffer()Z
    .locals 2

    const/4 v1, 0x6

    const/4 v0, 0x1

    const/4 v1, 0x0

    return v0

    const/4 v0, 0x7
.end method
