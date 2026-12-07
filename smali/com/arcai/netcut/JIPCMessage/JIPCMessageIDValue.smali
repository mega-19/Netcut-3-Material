.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# instance fields
.field public m_nID:I

.field public m_nValue:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x7
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v0, 0x3

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x10

    const/4 v1, 0x6

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nTotalSize:I

    const/4 v0, 0x4

    const/4 v0, 0x6

    const/4 v1, 0x3

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x0

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    return-object v0

    const/4 v1, 0x4
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x7

    return-object v0

    const/4 v0, 0x1
.end method

.method public GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 3

    const/4 v2, 0x5

    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v2, 0x4

    const/16 v1, 0x8

    if-eq v0, v1, :cond_2

    const/16 v1, 0xb

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    const/16 v1, 0x16

    const/4 v2, 0x5

    if-eq v0, v1, :cond_0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    const/4 v2, 0x4

    const/4 v0, 0x0

    const/4 v2, 0x0

    return-object v0

    const/4 v1, 0x0

    :pswitch_0
    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListViewFakeMac;

    const/4 v2, 0x6

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListViewFakeMac;-><init>()V

    const/4 v2, 0x4

    return-object v0

    const/4 v1, 0x5

    :pswitch_1
    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;-><init>()V

    return-object v0

    const/4 v1, 0x1

    :cond_0
    const/4 v2, 0x7

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;-><init>()V

    const/4 v2, 0x4

    return-object v0

    const/4 v1, 0x1

    :cond_1
    const/4 v2, 0x1

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListViewRootStatus;-><init>()V

    const/4 v2, 0x1

    return-object v0

    const/4 v2, 0x1

    :cond_2
    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListViewSlowScan;

    const/4 v2, 0x6

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListViewSlowScan;-><init>()V

    return-object v0

    const/4 v1, 0x5

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    const/4 v3, 0x2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v3, 0x3

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nTotalSize:I

    const/4 v3, 0x4

    if-eq v2, v1, :cond_0

    const/4 v3, 0x1

    return v0

    const/4 v1, 0x1

    :cond_0
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v3, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->TypeID()I

    move-result v2

    const/4 v3, 0x6

    if-eq v1, v2, :cond_1

    const/4 v3, 0x1

    return v0

    const/4 v1, 0x5

    :cond_1
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v3, 0x6

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/16 p1, 0x8

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v3, 0x2

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/16 p1, 0xc

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x6

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v3, 0x2

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->TypeID()I

    move-result v0

    const/4 v3, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    const-string v0, ":"

    const/4 v3, 0x2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->SetHashCode(Ljava/lang/String;)V

    const/4 v3, 0x4

    const/4 p1, 0x1

    return p1

    const/4 v3, 0x6

    :catch_0
    return v0

    const/4 v2, 0x6
.end method

.method public WriteBuffer()Z
    .locals 3

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v2, 0x6

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v2, 0x7

    const/4 v0, 0x0

    return v0

    const/4 v0, 0x0
.end method
