.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# instance fields
.field public m_bAdd:Z

.field public m_sMacBuf:[B

.field public m_sMacStr:Ljava/lang/String;

.field public m_sName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v0, 0x6

    return-void

    const/4 v0, 0x1
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v0, 0x1

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x46

    const/4 v1, 0x3

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_nTotalSize:I

    const/4 v1, 0x4

    const/16 v0, 0x14

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x4

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;-><init>()V

    return-object v0

    const/4 v1, 0x0
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    return-object v0

    const/4 v0, 0x3
.end method

.method public GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;

    const/4 v1, 0x4

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;-><init>()V

    const/4 v1, 0x2

    return-object v0

    const/4 v1, 0x3
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 5

    const/4 v4, 0x3

    const/4 v0, 0x0

    :try_start_0
    const/4 v4, 0x1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v4, 0x5

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_nTotalSize:I

    const/4 v4, 0x7

    if-eq v2, v1, :cond_0

    const/4 v4, 0x4

    return v0

    const/4 v0, 0x5

    :cond_0
    const/4 v1, 0x0

    const/4 v1, 0x4

    const/4 v4, 0x5

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->TypeID()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    const/4 v4, 0x6

    :cond_1
    const/4 v4, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v4, 0x1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v4, 0x5

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/4 v4, 0x1

    const/16 p1, 0x8

    const/16 v2, 0xe

    invoke-static {v1, p1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sMacBuf:[B

    const/4 v4, 0x2

    new-instance p1, Ljava/lang/String;

    const/4 v4, 0x3

    const/16 v3, 0x13

    const/4 v4, 0x5

    invoke-direct {p1, v1, v2, v3}, Ljava/lang/String;-><init>([BII)V

    const/4 v4, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sMacStr:Ljava/lang/String;

    const/16 p1, 0x21

    const/4 v4, 0x1

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x1

    const/16 v3, 0x41

    const/4 v4, 0x4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    const/4 v4, 0x5

    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x2

    invoke-direct {v3, v1, p1, v2}, Ljava/lang/String;-><init>([BII)V

    const/4 v4, 0x6

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sName:Ljava/lang/String;

    const/16 p1, 0x45

    const/4 v4, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v4, 0x2

    const/4 v1, 0x1

    const/4 v4, 0x4

    if-ne p1, v1, :cond_2

    move p1, v1

    goto :goto_0

    const/4 v4, 0x0

    :cond_2
    move p1, v0

    :goto_0
    const/4 v4, 0x1

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_bAdd:Z
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    const/4 v0, 0x7

    :catch_0
    return v0

    const/4 v0, 0x7
.end method

.method public WriteBuffer()Z
    .locals 2

    const/4 v1, 0x5

    const/4 v0, 0x0

    const/4 v1, 0x6

    return v0

    const/4 v0, 0x1
.end method
