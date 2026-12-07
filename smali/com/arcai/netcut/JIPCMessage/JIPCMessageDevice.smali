.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;
.super Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;


# instance fields
.field public m_bMonitorOn:Z

.field public m_bUp:Z

.field public m_nGateIP:I

.field public m_nIPCount:I

.field public m_nIPList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public m_sDevName:Ljava/lang/String;

.field public m_sGateIPStr:Ljava/lang/String;

.field public m_sIPStr:Ljava/lang/String;

.field private final m_sImgPath:Ljava/lang/String;

.field public m_sMacBuf:[B

.field public m_sMacStr:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const/4 v1, 0x2

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sImgPath:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nIPList:Ljava/util/ArrayList;

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sImgPath:Ljava/lang/String;

    const/4 v1, 0x0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nIPList:Ljava/util/ArrayList;

    const/4 v1, 0x2

    iget-object p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x235

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nTotalSize:I

    const/4 v1, 0x7

    const/4 v0, 0x6

    const/4 v1, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sMacBuf:[B

    const/4 v1, 0x3

    const/4 v0, 0x4

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nTypeID:I

    return-void

    const/4 v1, 0x5
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x5

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    const/4 v1, 0x5

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;-><init>()V

    return-object v0

    const/4 v1, 0x4
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x4

    return-object v0

    const/4 v1, 0x0
.end method

.method public GetConnectionStr()Ljava/lang/String;
    .locals 3

    const/4 v2, 0x4

    const-string v0, "Disconnected"

    const/4 v2, 0x4

    iget-boolean v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bUp:Z

    const/4 v2, 0x3

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    const-string v0, "Connected"

    :cond_0
    return-object v0

    const/4 v0, 0x7
.end method

.method public GetImageUri()Landroid/net/Uri;
    .locals 5

    const/4 v4, 0x5

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v4, 0x5

    const-string v1, "off"

    const/4 v4, 0x5

    iget-boolean v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bUp:Z

    if-eqz v2, :cond_0

    const/4 v4, 0x3

    const-string v1, "on"

    :cond_0
    const/4 v4, 0x6

    iget-boolean v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bMonitorOn:Z

    if-eqz v2, :cond_1

    const-string v1, "workon"

    :cond_1
    iget-boolean v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bUp:Z

    const/4 v4, 0x7

    if-nez v2, :cond_2

    const/4 v4, 0x4

    const-string v1, "off"

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "connection_"

    const/4 v4, 0x5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v4, 0x3

    return-object v0

    const/4 v1, 0x7
.end method

.method public GetSniffRequest()Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;
    .locals 3

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;

    const/4 v2, 0x0

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;-><init>()V

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v2, 0x7

    return-object v0

    const/4 v0, 0x1

    :cond_0
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sDevName:Ljava/lang/String;

    const/4 v2, 0x0

    iput-object v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_sDevName:Ljava/lang/String;

    const/4 v2, 0x7

    return-object v0

    const/4 v0, 0x1
.end method

.method public GetWorkingStr()Ljava/lang/String;
    .locals 3

    const-string v0, "No"

    const/4 v2, 0x0

    iget-boolean v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bMonitorOn:Z

    if-eqz v1, :cond_0

    const-string v0, "Yes"

    :cond_0
    const/4 v2, 0x2

    return-object v0

    const/4 v2, 0x4
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 7

    const/4 v6, 0x3

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v6, 0x4

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nTotalSize:I

    const/4 v6, 0x2

    if-eq v2, v1, :cond_0

    return v0

    const/4 v6, 0x2

    :cond_0
    const/4 v1, 0x4

    const/4 v6, 0x5

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->TypeID()I

    move-result v2

    const/4 v6, 0x2

    if-eq v1, v2, :cond_1

    return v0

    const/4 v5, 0x1

    :cond_1
    const/4 v6, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v6, 0x2

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v6, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v6, 0x2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v6, 0x3

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/4 v6, 0x3

    const/16 p1, 0x108

    const/4 v6, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v6, 0x6

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v6, 0x7

    new-instance v2, Ljava/lang/String;

    const/4 v6, 0x5

    const/16 v3, 0x8

    invoke-direct {v2, v1, v3, p1}, Ljava/lang/String;-><init>([BII)V

    const/4 v6, 0x5

    iput-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sDevName:Ljava/lang/String;

    const/16 p1, 0x10c

    const/4 v6, 0x7

    const/16 v2, 0x112

    const/4 v6, 0x6

    invoke-static {v1, p1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    const/4 v6, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sMacBuf:[B

    new-instance p1, Ljava/lang/String;

    const/16 v3, 0x13

    invoke-direct {p1, v1, v2, v3}, Ljava/lang/String;-><init>([BII)V

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sMacStr:Ljava/lang/String;

    const/4 v6, 0x5

    const/16 p1, 0x125

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v6, 0x2

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nIPCount:I

    const/4 v6, 0x6

    const/16 p1, 0x129

    const/4 v6, 0x2

    move v2, v0

    move v2, v0

    :goto_0
    iget v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nIPCount:I

    const/4 v6, 0x3

    if-ge v2, v3, :cond_2

    const/4 v6, 0x1

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nIPList:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    mul-int/lit8 v5, v2, 0x4

    const/4 v6, 0x7

    add-int/2addr v5, p1

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    const/4 v2, 0x3

    :cond_2
    const/4 v6, 0x0

    const/16 p1, 0x227

    const/4 v6, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v6, 0x5

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v6, 0x5

    new-instance v2, Ljava/lang/String;

    const/16 v3, 0x1a9

    invoke-direct {v2, v1, v3, p1}, Ljava/lang/String;-><init>([BII)V

    const/4 v6, 0x4

    iput-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sIPStr:Ljava/lang/String;

    const/4 v6, 0x3

    const/16 p1, 0x22b

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nGateIP:I

    iget p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nGateIP:I

    invoke-static {p1}, Lcom/arcai/netcut/tools;->IntToIp(I)Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sGateIPStr:Ljava/lang/String;

    const/4 v6, 0x1

    const/16 p1, 0x233

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v6, 0x4

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v6, 0x1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_3

    const/4 v6, 0x4

    move p1, v1

    move p1, v1

    const/4 v6, 0x5

    goto :goto_1

    const/4 v3, 0x3

    :cond_3
    move p1, v0

    move p1, v0

    :goto_1
    const/4 v6, 0x4

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bUp:Z

    const/4 v6, 0x7

    const/16 p1, 0x234

    const/4 v6, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v6, 0x6

    if-ne p1, v1, :cond_4

    const/4 v6, 0x0

    move p1, v1

    move p1, v1

    goto :goto_2

    const/4 v1, 0x3

    :cond_4
    const/4 v6, 0x2

    move p1, v0

    move p1, v0

    :goto_2
    const/4 v6, 0x0

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bMonitorOn:Z
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    const/4 v3, 0x5

    :catch_0
    return v0

    const/4 v4, 0x3
.end method

.method public WriteBuffer()Z
    .locals 2

    const/4 v1, 0x5

    const/4 v0, 0x0

    return v0

    const/4 v0, 0x0
.end method

.method public isMyIP(I)Z
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_nIPList:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x3

    return p1

    const/4 v0, 0x6
.end method
