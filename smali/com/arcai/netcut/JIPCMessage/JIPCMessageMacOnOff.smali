.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;
.super Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;


# instance fields
.field public m_MacBuff:[B

.field public m_bOff:Z

.field public m_nMacOffType:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const/4 v1, 0x6

    const/4 v0, 0x6

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MacBuff:[B

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V
    .locals 2

    const/4 v1, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const/4 v1, 0x1

    const/4 v0, 0x6

    const/4 v1, 0x5

    new-array v0, v0, [B

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MacBuff:[B

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x13

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_nTotalSize:I

    const/4 v1, 0x7

    const/16 v0, 0x8

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_nTypeID:I

    const/4 v1, 0x5

    return-void

    const/4 v1, 0x2
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x5

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;

    const/4 v1, 0x1

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;-><init>()V

    return-object v0

    const/4 v1, 0x1
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x3

    return-object v0

    const/4 v1, 0x7
.end method

.method public IsSame(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;)Z
    .locals 4

    const/4 v3, 0x2

    iget-object v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MacBuff:[B

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MacBuff:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    const/4 v3, 0x0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    const/4 v1, 0x6

    :cond_0
    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_nMacOffType:I

    const/4 v3, 0x4

    iget v2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_nMacOffType:I

    const/4 v3, 0x4

    if-ne v0, v2, :cond_2

    const/4 v3, 0x4

    iget-boolean v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_bOff:Z

    const/4 v3, 0x3

    iget-boolean p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_bOff:Z

    const/4 v3, 0x4

    if-eq v0, p1, :cond_1

    const/4 v3, 0x4

    goto :goto_0

    const/4 v1, 0x4

    :cond_1
    const/4 v3, 0x2

    const/4 p1, 0x1

    const/4 v3, 0x7

    return p1

    const/4 v3, 0x5

    :cond_2
    :goto_0
    const/4 v3, 0x3

    return v1

    const/4 v0, 0x0
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/4 p1, 0x2

    const/4 p1, 0x1

    return p1

    const/4 v0, 0x7
.end method

.method public SetValue([BIZ)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MacBuff:[B

    const/4 v0, 0x1

    iput p2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_nMacOffType:I

    iput-boolean p3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_bOff:Z

    const/4 v0, 0x1

    return-void

    const/4 v0, 0x4
.end method

.method public WriteBuffer()Z
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x1

    const/16 v1, 0x8

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_nMacOffType:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MacBuff:[B

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x1

    iget-boolean v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_bOff:Z

    const/4 v2, 0x0

    int-to-byte v0, v0

    const/4 v2, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x4

    const/4 v0, 0x0

    const/4 v2, 0x1

    return v0

    const/4 v0, 0x6
.end method
