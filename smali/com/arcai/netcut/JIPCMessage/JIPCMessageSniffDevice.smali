.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;
.super Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;


# instance fields
.field public m_sDevName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x10c

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_nTotalSize:I

    const/4 v1, 0x7

    const/4 v0, 0x2

    const/4 v1, 0x6

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_nTypeID:I

    nop

    return-void

    const/4 v1, 0x4
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;-><init>()V

    const/4 v1, 0x3

    return-object v0

    const/4 v0, 0x6
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x1

    return-object v0

    const/4 v1, 0x4
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/4 v0, 0x3

    const/4 p1, 0x1

    const/4 v0, 0x0

    return p1

    const/4 v0, 0x6
.end method

.method public WriteBuffer()Z
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x2

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v3, 0x5

    add-int/lit16 v0, v0, 0x100

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x2

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_sDevName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_sDevName:Ljava/lang/String;

    const/4 v3, 0x7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v0, 0x1

    const/4 v3, 0x7

    return v0

    const/4 v3, 0x6
.end method
