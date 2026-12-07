.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# instance fields
.field public m_Address:Landroid/location/Address;

.field public m_Location:Landroid/location/Location;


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

    const/16 v0, 0x9c

    const/4 v1, 0x1

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_nTotalSize:I

    const/4 v1, 0x1

    const/16 v0, 0x13

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x3

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;

    const/4 v1, 0x3

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;-><init>()V

    return-object v0

    const/4 v0, 0x0
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x3

    return-object v0

    const/4 v0, 0x7
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/4 p1, 0x0

    const/4 p1, 0x1

    const/4 v0, 0x2

    return p1

    const/4 v0, 0x0
.end method

.method public WriteBuffer()Z
    .locals 5

    const/4 v4, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_Location:Landroid/location/Location;

    const/4 v4, 0x4

    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    const/4 v4, 0x5

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_Location:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    const/4 v4, 0x6

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putDouble(D)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x6

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v4, 0x7

    add-int/lit16 v0, v0, 0x80

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_Address:Landroid/location/Address;

    if-eqz v1, :cond_0

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_Address:Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getCountryName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/4 v4, 0x5

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v4, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_0

    const/4 v3, 0x1

    :cond_0
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v4, 0x1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_0
    const/4 v4, 0x0

    const/4 v0, 0x1

    const/4 v4, 0x6

    return v0

    const/4 v2, 0x2
.end method
