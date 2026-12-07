.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# static fields
.field public static final m_nDailyType:I = 0x1

.field public static final m_nOneTimeType:I


# instance fields
.field public m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

.field public m_bAttacker:Z

.field public m_bDefender:Z

.field public m_bIsBlackList:Z

.field public m_bIsGateWay:Z

.field public m_bIsMyDevice:Z

.field public m_bIsMyGoodUsers:Z

.field public m_bOff:Z

.field public m_bOnline:Z

.field public m_nDailyEndHour:I

.field public m_nDailyEndMinutes:I

.field public m_nDailyStartHour:I

.field public m_nDailyStartMinues:I

.field public m_nLeftSeconds:I

.field public m_nOneTimeEndTime:I

.field public m_nOneTimeStartTime:I

.field public m_nSpeedLimit:I

.field public m_sBrandName:Ljava/lang/String;

.field public m_sHostname:Ljava/lang/String;

.field public m_sIPStr:Ljava/lang/String;

.field public m_sMacBuf:[B

.field public m_sMacStr:Ljava/lang/String;

.field public m_sNickname:Ljava/lang/String;

.field public nLastOfflineTime:I

.field public nLastOnlineTime:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v1, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x3

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nDailyStartHour:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nDailyStartMinues:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nDailyEndHour:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nDailyEndMinutes:I

    const/4 v1, 0x1

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nOneTimeStartTime:I

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nOneTimeEndTime:I

    const/4 v1, 0x4

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nLeftSeconds:I

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public ChildInit()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x14f

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nTotalSize:I

    const/4 v0, 0x6

    const/4 v0, 0x6

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sMacBuf:[B

    const/4 v1, 0x6

    const/4 v0, 0x1

    iput v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nTypeID:I

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v1, 0x2

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;-><init>()V

    const/4 v1, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    nop

    return-void

    const/4 v1, 0x4
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;-><init>()V

    return-object v0

    const/4 v1, 0x0
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x2

    return-object v0

    const/4 v1, 0x7
.end method

.method public GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 2

    const/4 v1, 0x1

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;-><init>()V

    return-object v0

    const/4 v1, 0x7
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 6

    const/4 v5, 0x0

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    const/4 v5, 0x7

    iget v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nTotalSize:I

    const/4 v5, 0x0

    if-eq v2, v1, :cond_0

    const/4 v5, 0x1

    return v0

    const/4 v1, 0x5

    :cond_0
    const/4 v1, 0x7

    const/4 v1, 0x4

    const/4 v5, 0x0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->TypeID()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    const/4 v1, 0x0

    :cond_1
    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x3

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v5, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v5, 0x3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    const/4 v5, 0x3

    invoke-virtual {p1, v1, v0, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    const/4 v5, 0x7

    const/16 p1, 0x8

    const/4 v5, 0x5

    iget-object v2, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v3, 0x9

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v2, 0x2

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    const/4 v5, 0x4

    move p1, v2

    move p1, v2

    const/4 v5, 0x1

    goto :goto_0

    const/4 v0, 0x7

    :cond_2
    move p1, v0

    :goto_0
    const/4 v5, 0x2

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bOff:Z

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    const/16 v4, 0xa

    const/4 v5, 0x4

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v5, 0x7

    if-ne p1, v2, :cond_3

    const/4 v5, 0x3

    move p1, v2

    goto :goto_1

    const/4 v2, 0x2

    :cond_3
    const/4 v5, 0x1

    move p1, v0

    move p1, v0

    :goto_1
    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bDefender:Z

    const/4 v5, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v3, 0xb

    const/4 v5, 0x2

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v5, 0x0

    if-ne p1, v2, :cond_4

    const/4 v5, 0x7

    move p1, v2

    move p1, v2

    const/4 v5, 0x4

    goto :goto_2

    const/4 v3, 0x0

    :cond_4
    const/4 v5, 0x2

    move p1, v0

    move p1, v0

    :goto_2
    const/4 v5, 0x0

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bAttacker:Z

    const/4 v5, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x2

    const/16 v4, 0xc

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v5, 0x7

    if-ne p1, v2, :cond_5

    const/4 v5, 0x1

    move p1, v2

    move p1, v2

    const/4 v5, 0x6

    goto :goto_3

    const/4 v5, 0x2

    :cond_5
    const/4 v5, 0x6

    move p1, v0

    move p1, v0

    :goto_3
    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bIsGateWay:Z

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/16 v3, 0xd

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v5, 0x2

    if-ne p1, v2, :cond_6

    const/4 v5, 0x3

    move p1, v2

    move p1, v2

    const/4 v5, 0x4

    goto :goto_4

    const/4 v3, 0x7

    :cond_6
    move p1, v0

    :goto_4
    const/4 v5, 0x1

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bIsMyDevice:Z

    const/4 v5, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x3

    const/16 v4, 0xe

    const/4 v5, 0x4

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-ne p1, v2, :cond_7

    move p1, v2

    move p1, v2

    goto :goto_5

    const/4 v0, 0x5

    :cond_7
    move p1, v0

    move p1, v0

    :goto_5
    const/4 v5, 0x7

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bIsBlackList:Z

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x4

    const/16 v3, 0xf

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v5, 0x2

    if-ne p1, v2, :cond_8

    const/4 v5, 0x6

    move p1, v2

    goto :goto_6

    const/4 v2, 0x6

    :cond_8
    move p1, v0

    :goto_6
    const/4 v5, 0x3

    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bIsMyGoodUsers:Z

    const/16 p1, 0x15

    invoke-static {v1, v3, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sMacBuf:[B

    const/4 v5, 0x5

    new-instance v3, Ljava/lang/String;

    const/16 v4, 0x13

    invoke-direct {v3, v1, p1, v4}, Ljava/lang/String;-><init>([BII)V

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sMacStr:Ljava/lang/String;

    const/4 v5, 0x2

    const/16 p1, 0xa6

    const/4 v5, 0x1

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x6

    new-instance v3, Ljava/lang/String;

    const/16 v4, 0x28

    invoke-direct {v3, v1, v4, p1}, Ljava/lang/String;-><init>([BII)V

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sIPStr:Ljava/lang/String;

    const/4 v5, 0x2

    const/16 p1, 0xca

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x7

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x4

    new-instance v3, Ljava/lang/String;

    const/4 v5, 0x3

    const/16 v4, 0xaa

    invoke-direct {v3, v1, v4, p1}, Ljava/lang/String;-><init>([BII)V

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sBrandName:Ljava/lang/String;

    const/4 v5, 0x7

    const/16 p1, 0xee

    const/4 v5, 0x7

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x6

    new-instance v3, Ljava/lang/String;

    const/16 v4, 0xce

    const/4 v5, 0x4

    invoke-direct {v3, v1, v4, p1}, Ljava/lang/String;-><init>([BII)V

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sHostname:Ljava/lang/String;

    const/16 p1, 0x112

    const/4 v5, 0x1

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x4

    new-instance v3, Ljava/lang/String;

    const/16 v4, 0xf2

    const/4 v5, 0x1

    invoke-direct {v3, v1, v4, p1}, Ljava/lang/String;-><init>([BII)V

    iput-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sNickname:Ljava/lang/String;

    const/16 p1, 0x116

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x5

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_nSpeedLimit:I

    const/4 v5, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sMacBuf:[B

    const/4 v5, 0x2

    iput-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacBuf:[B

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sMacStr:Ljava/lang/String;

    iput-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacStr:Ljava/lang/String;

    const/4 v5, 0x7

    const/16 p1, 0x11e

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x3

    iput p1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    const/16 p1, 0x122

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x6

    iput p1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    const/16 p1, 0x126

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    iput p1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    const/16 p1, 0x12a

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v5, 0x3

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x5

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    iput p1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    const/4 v5, 0x0

    const/16 p1, 0x132

    const/4 v5, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x7

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x4

    iput p1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeStartTime:I

    const/4 v5, 0x2

    const/16 p1, 0x13a

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x3

    iput p1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    const/16 p1, 0x142

    const/4 v5, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v5, 0x4

    iget-object v3, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x3

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x0

    iput p1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v5, 0x6

    const/16 p1, 0x146

    const/4 v5, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x7

    const/16 v3, 0x147

    const/4 v5, 0x1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    const/4 v5, 0x4

    if-ne p1, v2, :cond_9

    move p1, v2

    move p1, v2

    const/4 v5, 0x5

    goto :goto_7

    const/4 v4, 0x3

    :cond_9
    const/4 v5, 0x6

    move p1, v0

    move p1, v0

    :goto_7
    iput-boolean p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bOnline:Z

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x6

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->nLastOnlineTime:I

    const/16 p1, 0x14b

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result p1

    const/4 v5, 0x4

    iput p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->nLastOfflineTime:I
    :try_end_0
    .catch Ljava/nio/BufferUnderflowException; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    const/4 v3, 0x7

    :catch_0
    const/4 v5, 0x5

    return v0

    const/4 v1, 0x5
.end method

.method public WriteBuffer()Z
    .locals 2

    const/4 v0, 0x2

    const/4 v0, 0x0

    return v0

    const/4 v1, 0x7
.end method
