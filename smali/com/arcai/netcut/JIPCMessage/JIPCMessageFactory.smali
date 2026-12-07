.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;
.super Ljava/lang/Object;


# instance fields
.field private m_MessageMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x5

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->RegisterMessage()V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method private RegisterMessage()V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    const/4 v3, 0x3

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;-><init>()V

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    const/4 v3, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->TypeID()I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x2

    new-instance v0, Lcom/arcai/netcut/JNetWorkNode2;

    invoke-direct {v0}, Lcom/arcai/netcut/JNetWorkNode2;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->TypeID()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x4

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v3, 0x7

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->TypeID()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x7

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->TypeID()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x6

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;-><init>()V

    const/4 v3, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->TypeID()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->TypeID()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->TypeID()I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x7

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;-><init>()V

    const/4 v3, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->TypeID()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x3

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageStatus;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageStatus;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageStatus;->TypeID()I

    move-result v2

    const/4 v3, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;

    const/4 v3, 0x5

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;-><init>()V

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->TypeID()I

    move-result v2

    const/4 v3, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x7

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;-><init>()V

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->TypeID()I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLogin;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLogin;-><init>()V

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    const/4 v3, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLogin;->TypeID()I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    const/4 v3, 0x3

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    const/4 v3, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->TypeID()I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;-><init>()V

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageONOFFLine;->TypeID()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x6

    return-void

    const/4 v2, 0x0
.end method


# virtual methods
.method public GetMessage(Ljava/io/DataInputStream;)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    const/4 v9, 0x4

    invoke-static {p1}, Lcom/arcai/netcut/tools2;->ReadLittleInt(Ljava/io/DataInputStream;)I

    move-result v0

    const/4 v9, 0x6

    const/16 v1, 0xbb8

    const/4 v9, 0x6

    const/4 v2, 0x0

    const/4 v9, 0x0

    if-le v0, v1, :cond_0

    const-string p1, "GETMESSAGE"

    const/4 v9, 0x7

    const-string v0, "Wrong Message Size too big."

    const/4 v9, 0x0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    const/4 v3, 0x3

    :cond_0
    const/4 v9, 0x7

    if-nez v0, :cond_1

    const/4 v9, 0x0

    const-string p1, "GETMESSAGE"

    const-string v0, "Wrong Message Size too Small."

    const/4 v9, 0x1

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    const/4 v1, 0x3

    :cond_1
    const/4 v9, 0x5

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v9, 0x5

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v3, 0x4

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    const/4 v9, 0x7

    add-int/lit8 v4, v0, -0x4

    const/4 v9, 0x0

    const/4 v5, 0x4

    const/4 v9, 0x6

    move v6, v5

    :cond_2
    const/4 v9, 0x2

    if-lez v4, :cond_4

    const/4 v9, 0x0

    invoke-virtual {p1, v3, v6, v4}, Ljava/io/DataInputStream;->read([BII)I

    move-result v7

    sub-int/2addr v4, v7

    const/4 v9, 0x5

    add-int/2addr v6, v7

    const/4 v8, -0x1

    const/4 v9, 0x4

    if-eq v7, v8, :cond_3

    const/4 v9, 0x4

    if-nez v7, :cond_2

    :cond_3
    const/4 v9, 0x5

    const-string p1, "GETMESSAGE"

    const-string v3, "Socket has end of data "

    const/4 v9, 0x5

    invoke-static {p1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    const/4 v9, 0x2

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v9, 0x6

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v3

    const/4 v9, 0x6

    if-nez v3, :cond_5

    const-string v0, "GETMESSAGE"

    const/4 v9, 0x6

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v9, 0x1

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x1

    const-string v2, "NO SUCH TYPE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v9, 0x7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v9, 0x4

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    const/4 v0, 0x4

    :cond_5
    invoke-virtual {v3, v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->RightSizeBuffer(I)Z

    move-result v4

    if-nez v4, :cond_6

    const/4 v9, 0x6

    const-string v1, "GETMESSAGE"

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v9, 0x4

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x6

    const-string v5, "Message Type: "

    const/4 v9, 0x3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " Wrong size "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "Expecting "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x0

    iget p1, v3, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_nTotalSize:I

    const/4 v9, 0x1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v9, 0x4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v9, 0x6

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    const/4 v0, 0x5

    :cond_6
    const/4 v9, 0x0

    invoke-virtual {v3, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "GETMESSAGE"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x5

    const-string v3, "Unable to prase message type "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v9, 0x4

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    const/4 v0, 0x6

    :cond_7
    :goto_0
    move-object v2, v3

    move-object v2, v3

    :goto_1
    const/4 v9, 0x2

    return-object v2

    const/4 v8, 0x4

    :catch_0
    move-exception p1

    const-string v0, "GETMESSAGE"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x4

    const-string v2, "Read IO Error:"

    const/4 v9, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x5

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v9, 0x5

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v9, 0x4

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 v9, 0x1

    throw p1
.end method

.method public GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->m_MessageMap:Ljava/util/Map;

    const/4 v1, 0x5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x7

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v1, 0x3

    if-eqz p1, :cond_0

    const/4 v1, 0x4

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object p1

    const/4 v1, 0x6

    return-object p1

    const/4 v1, 0x0

    :cond_0
    const/4 v1, 0x2

    const/4 p1, 0x0

    const/4 v1, 0x3

    return-object p1

    const/4 v1, 0x2
.end method
