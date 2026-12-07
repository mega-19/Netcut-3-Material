.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;


# instance fields
.field public m_MemberBuf:Ljava/nio/ByteBuffer;

.field public m_nTotalSize:I

.field public m_nTypeID:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v0, 0x8

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTotalSize:I

    const/4 v0, 0x6

    const/4 v0, 0x0

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTypeID:I

    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->ChildInit()V

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->CoreIniBuffer()V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    const/4 v0, 0x0

    const/4 v1, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v0, 0x8

    const/4 v1, 0x6

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTotalSize:I

    const/4 v0, 0x6

    const/4 v0, 0x0

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTypeID:I

    const/4 v1, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->UpdateBufferFrom(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v1, 0x4
.end method

.method private CoreIniBuffer()V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTotalSize:I

    const/4 v3, 0x0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v3, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x7

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTotalSize:I

    const/4 v3, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v1

    const/4 v3, 0x0

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    const/4 v3, 0x7

    return-void

    const/4 v3, 0x1
.end method


# virtual methods
.method public ChildInit()V
    .locals 1

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    return-object v0

    const/4 v1, 0x2
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x7

    return-object v0

    const/4 v0, 0x0
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/4 v0, 0x6

    const/4 p1, 0x0

    return p1

    const/4 v0, 0x4
.end method

.method public RightSizeBuffer(I)Z
    .locals 2

    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTotalSize:I

    const/4 v1, 0x5

    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    const/4 p1, 0x1

    const/4 v1, 0x4

    goto :goto_0

    const/4 v1, 0x2

    :cond_0
    const/4 p1, 0x3

    const/4 p1, 0x0

    :goto_0
    return p1

    const/4 v0, 0x0
.end method

.method public TypeID()I
    .locals 2

    const/4 v1, 0x7

    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTypeID:I

    return v0

    const/4 v0, 0x1
.end method

.method public UpdateBufferFrom(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 1

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->ChildInit()V

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public WriteBuffer()Z
    .locals 2

    const/4 v1, 0x4

    const/4 v0, 0x0

    return v0

    const/4 v1, 0x5
.end method
