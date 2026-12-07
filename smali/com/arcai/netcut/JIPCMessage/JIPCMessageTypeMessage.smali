.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# static fields
.field public static final EVENT_MAX_MESSAGESIZE:I = 0x400

.field public static final IPCMESSAGE_ID_MESSAGE_TYPE_CHECKSIGN:I = 0x2

.field public static final IPCMESSAGE_ID_MESSAGE_TYPE_SEARCHNAME:I = 0x1


# instance fields
.field public m_nMessageType:I

.field public m_sMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x410

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_nTotalSize:I

    const/4 v1, 0x5

    const/16 v0, 0xd

    const/4 v1, 0x4

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x7

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;-><init>()V

    return-object v0

    const/4 v0, 0x4
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    return-object v0

    const/4 v1, 0x5
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/4 p1, 0x7

    const/4 p1, 0x1

    return p1

    const/4 v0, 0x1
.end method

.method public WriteBuffer()Z
    .locals 6

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8

    const/4 v5, 0x7

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_nMessageType:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v5, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_sMessage:Ljava/lang/String;

    const/4 v5, 0x2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v5, 0x1

    const/16 v1, 0x400

    if-le v0, v1, :cond_0

    move v0, v1

    move v0, v1

    const/4 v5, 0x3

    goto :goto_0

    const/4 v0, 0x6

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_sMessage:Ljava/lang/String;

    const/4 v5, 0x6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    const/4 v5, 0x2

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v5, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_sMessage:Ljava/lang/String;

    const/4 v5, 0x5

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/4 v5, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v1, v3, v4, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x5

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v0, 0x0

    const/4 v0, 0x1

    const/4 v5, 0x5

    return v0

    const/4 v4, 0x6
.end method
