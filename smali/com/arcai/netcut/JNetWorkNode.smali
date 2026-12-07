.class public Lcom/arcai/netcut/JNetWorkNode;
.super Lcom/arcai/netcut/JExpandListView/JListItemBase;


# static fields
.field public static final GROUP_ID_GATEWAYS:Ljava/lang/String; = "Gateways:"

.field public static final GROUP_ID_NETWORK_USERS:Ljava/lang/String; = "Other Network Users"

.field public static final GROUP_ID_THIS_DEVICE:Ljava/lang/String; = "This Device:"


# instance fields
.field public m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

.field public m_IconImg:Landroid/net/Uri;

.field public m_OnOffImg:Landroid/net/Uri;

.field public m_TimerImg:Landroid/net/Uri;

.field public m_attackImg:Landroid/net/Uri;

.field public m_bIsAttacker:Z

.field public m_bIsGateway:Z

.field public m_bIsMyself:Z

.field public m_bIsNetCutDefender:Z

.field public m_bIsOffLine:Z

.field public m_bNeedHeader:Z

.field public m_nScheduleCountDownTimerSecond:I

.field public m_nType:I

.field public m_protectImg:Landroid/net/Uri;

.field public m_sAttackerStr:Ljava/lang/String;

.field public m_sBrand:Ljava/lang/String;

.field public m_sDefenderStr:Ljava/lang/String;

.field public m_sGroupName:Ljava/lang/String;

.field public m_sHeaderName:Ljava/lang/String;

.field public m_sIPs:Ljava/lang/String;

.field private final m_sImgPath:Ljava/lang/String;

.field m_sMacBuf:[B

.field public m_sMacString:Ljava/lang/String;

.field public m_sNodeName:Ljava/lang/String;

.field public m_sPacketBuffer:[B

.field public m_sScheDuleCountDownStr:Ljava/lang/String;

.field private selected:Z


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZZZZZ[B)V
    .locals 13

    move-object v12, p0

    invoke-direct {v12}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    iput-object v0, v12, Lcom/arcai/netcut/JNetWorkNode;->m_sImgPath:Ljava/lang/String;

    invoke-direct {v12}, Lcom/arcai/netcut/JNetWorkNode;->iniNode()V

    move-object v0, p2

    iput-object v0, v12, Lcom/arcai/netcut/JNetWorkNode;->m_sMacString:Ljava/lang/String;

    const-string v11, "Other Network Users"

    move-object v0, v12

    move v1, p1

    move v1, p1

    move-object/from16 v2, p3

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v5, p6

    move/from16 v6, p7

    move/from16 v6, p7

    move/from16 v7, p8

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v10, p11

    invoke-virtual/range {v0 .. v11}, Lcom/arcai/netcut/JNetWorkNode;->CopyValue(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZZZZZLjava/lang/String;)V

    nop

    return-void

    const/4 v9, 0x2
.end method

.method public constructor <init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;)V
    .locals 14

    const/4 v13, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const/4 v13, 0x5

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v13, 0x2

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sImgPath:Ljava/lang/String;

    const/4 v13, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JNetWorkNode;->iniNode()V

    const/4 v13, 0x7

    iget-object v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sMacStr:Ljava/lang/String;

    const/4 v13, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacString:Ljava/lang/String;

    const/4 v13, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->TypeID()I

    move-result v2

    const/4 v13, 0x0

    iget-object v3, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sIPStr:Ljava/lang/String;

    const/4 v13, 0x5

    iget-object v4, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sHostname:Ljava/lang/String;

    const/4 v13, 0x4

    iget-object v5, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sBrandName:Ljava/lang/String;

    iget-object v6, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_sMacBuf:[B

    const/4 v13, 0x0

    iget-boolean v7, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bOff:Z

    const/4 v13, 0x2

    iget-boolean v8, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bAttacker:Z

    iget-boolean v9, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bDefender:Z

    iget-boolean v10, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bIsMyDevice:Z

    const/4 v13, 0x6

    iget-boolean v11, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->m_bIsGateWay:Z

    const-string v12, "Other Network Users"

    move-object v1, p0

    const/4 v13, 0x6

    invoke-virtual/range {v1 .. v12}, Lcom/arcai/netcut/JNetWorkNode;->CopyValue(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZZZZZLjava/lang/String;)V

    return-void

    const/4 v5, 0x0
.end method

.method public constructor <init>(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 2

    const/4 v1, 0x4

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase;-><init>()V

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sImgPath:Ljava/lang/String;

    invoke-direct {p0}, Lcom/arcai/netcut/JNetWorkNode;->iniNode()V

    const/4 v1, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacString:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JNetWorkNode;->CopyObject(Lcom/arcai/netcut/JNetWorkNode;)V

    nop

    return-void

    const/4 v1, 0x3
.end method

.method private iniNode()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x6

    const/4 v2, 0x2

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    const/4 v2, 0x1

    new-instance v0, Ljava/lang/String;

    const/4 v2, 0x3

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    const/4 v2, 0x2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->selected:Z

    const/4 v2, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bNeedHeader:Z

    const/4 v2, 0x3

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x1

    return-void

    const/4 v1, 0x0
.end method


# virtual methods
.method public CopyObject(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 13

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->GetType()I

    move-result v1

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getIP()Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getNodeName()Ljava/lang/String;

    move-result-object v3

    const/4 v12, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getBrand()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getMacBuf()[B

    move-result-object v5

    const/4 v12, 0x5

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isOffline()Z

    move-result v6

    const/4 v12, 0x2

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isAttacker()Z

    move-result v7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isNetCutDefender()Z

    move-result v8

    const/4 v12, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isMyself()Z

    move-result v9

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isGateway()Z

    move-result v10

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getGroupName()Ljava/lang/String;

    move-result-object v11

    move-object v0, p0

    const/4 v12, 0x3

    invoke-virtual/range {v0 .. v11}, Lcom/arcai/netcut/JNetWorkNode;->CopyValue(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZZZZZLjava/lang/String;)V

    const/4 v12, 0x1

    iget-boolean p1, p1, Lcom/arcai/netcut/JNetWorkNode;->m_bNeedHeader:Z

    const/4 v12, 0x7

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bNeedHeader:Z

    return-void

    const/4 v11, 0x2
.end method

.method public CopyValue(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZZZZZLjava/lang/String;)V
    .locals 1

    const/4 v0, 0x5

    iput p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_nType:I

    iput-object p2, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sIPs:Ljava/lang/String;

    iput-object p3, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    iput-object p4, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sBrand:Ljava/lang/String;

    const/4 v0, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    const/4 p2, 0x0

    const/4 v0, 0x4

    const/4 p3, 0x6

    invoke-static {p5, p2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x7

    iput-boolean p6, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsOffLine:Z

    iput-boolean p7, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsAttacker:Z

    iput-boolean p8, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsNetCutDefender:Z

    iput-boolean p9, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsMyself:Z

    const/4 v0, 0x3

    iput-boolean p10, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsGateway:Z

    iput-object p11, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sGroupName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->SetImgs()V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public GetAttackImgUri()Landroid/net/Uri;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_attackImg:Landroid/net/Uri;

    const/4 v1, 0x1

    return-object v0

    const/4 v1, 0x0
.end method

.method public GetDesc()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->getAttackerStr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->getDefenderStr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->getOfflineStr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    return-object v0

    const/4 v2, 0x2
.end method

.method public GetIconImgUri()Landroid/net/Uri;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_IconImg:Landroid/net/Uri;

    return-object v0

    const/4 v1, 0x2
.end method

.method public GetOnOffImgUri()Landroid/net/Uri;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_OnOffImg:Landroid/net/Uri;

    const/4 v1, 0x0

    return-object v0

    const/4 v1, 0x0
.end method

.method public GetOneTimeLeftScheduleOffMinutes()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x3

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x4

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    const/4 v2, 0x0

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result v1

    const/4 v2, 0x2

    sub-int/2addr v0, v1

    const/4 v2, 0x7

    div-int/lit8 v0, v0, 0x3c

    const/4 v2, 0x6

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    const/4 v2, 0x2

    return v0

    const/4 v1, 0x7

    :cond_0
    const/4 v2, 0x2

    const/4 v0, 0x0

    return v0

    const/4 v2, 0x7
.end method

.method public GetProtectionImgUri()Landroid/net/Uri;
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_protectImg:Landroid/net/Uri;

    return-object v0

    const/4 v1, 0x6
.end method

.method public GetScheduleEndHour()I
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    return v0

    const/4 v2, 0x4
.end method

.method public GetScheduleEndMin()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    int-to-long v0, v0

    const/4 v2, 0x0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    return v0

    const/4 v0, 0x4
.end method

.method public GetScheduleStartHour()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x3

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    const/4 v2, 0x3

    int-to-long v0, v0

    const/4 v2, 0x7

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    const/4 v2, 0x4

    return v0

    const/4 v2, 0x7
.end method

.method public GetScheduleStartMin()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x1

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    const/4 v2, 0x7

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    const/4 v2, 0x6

    return v0

    const/4 v2, 0x4
.end method

.method public GetTitle()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    const-string v1, " "

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sIPs:Ljava/lang/String;

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sBrand:Ljava/lang/String;

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    const/4 v2, 0x2
.end method

.method public GetType()I
    .locals 2

    iget v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_nType:I

    return v0

    const/4 v0, 0x0
.end method

.method public SetCurrentScheduleOffLeftStr()V
    .locals 7

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v6, 0x1

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    if-lez v0, :cond_1

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v6, 0x7

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v6, 0x7

    div-int/lit16 v0, v0, 0xe10

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    rem-int/lit16 v1, v1, 0xe10

    div-int/lit8 v1, v1, 0x3c

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v2, 0x1

    const/4 v6, 0x7

    if-lez v0, :cond_0

    const/4 v6, 0x3

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "%02d H"

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v5, v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    div-int/lit16 v5, v5, 0xe10

    const/4 v6, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x4

    aput-object v5, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x3

    const-string v3, " "

    const/4 v6, 0x3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "%02d M"

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v6, 0x1

    iget-object v4, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v6, 0x7

    iget v4, v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    rem-int/lit16 v4, v4, 0xe10

    const/4 v6, 0x5

    div-int/lit8 v4, v4, 0x3c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v2, v1

    const/4 v6, 0x5

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x5

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    const/4 v6, 0x1

    const-string v0, "%02d Minutes"

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v6, 0x4

    iget v3, v3, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v6, 0x7

    rem-int/lit16 v3, v3, 0xe10

    div-int/lit8 v3, v3, 0x3c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v6, 0x5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v6, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sScheDuleCountDownStr:Ljava/lang/String;

    goto :goto_1

    const/4 v0, 0x2

    :cond_1
    const-string v0, ""

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sScheDuleCountDownStr:Ljava/lang/String;

    :goto_1
    const/4 v6, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->SetImgs()V

    nop

    return-void

    const/4 v3, 0x3
.end method

.method public SetGroupName(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sGroupName:Ljava/lang/String;

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sGroupName:Ljava/lang/String;

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sHeaderName:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public SetImgs()V
    .locals 8

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const-string v1, "base"

    const/4 v7, 0x6

    iget-boolean v2, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsAttacker:Z

    const/4 v7, 0x0

    if-eqz v2, :cond_0

    const/4 v7, 0x5

    const-string v1, "warning"

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x2

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_attackImg:Landroid/net/Uri;

    const/4 v7, 0x3

    const-string v1, "base"

    iget-boolean v2, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsNetCutDefender:Z

    const/4 v7, 0x5

    if-eqz v2, :cond_1

    const-string v1, "protect"

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v7, 0x7

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_protectImg:Landroid/net/Uri;

    const/4 v7, 0x4

    const-string v1, "google"

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->getBrand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    const-string v3, "\\s"

    const-string v4, ""

    const/4 v7, 0x2

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "[^A-Za-z0-9]"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->getOfflineStr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    const/4 v4, 0x0

    :goto_0
    sget-object v5, Lcom/arcai/netcut/tools;->IconNames:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    sget-object v5, Lcom/arcai/netcut/tools;->IconNames:Ljava/util/List;

    const/4 v7, 0x3

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x2

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x7

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x4

    if-eqz v6, :cond_2

    move-object v1, v5

    const/4 v7, 0x4

    goto :goto_1

    const/4 v2, 0x6

    :cond_2
    const/4 v7, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    const/4 v0, 0x0

    :cond_3
    :goto_1
    const/4 v7, 0x6

    sget-object v2, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const/4 v7, 0x0

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v7, 0x1

    check-cast v1, Ljava/lang/String;

    :cond_4
    const/4 v7, 0x3

    const-string v2, "google"

    const/4 v7, 0x2

    if-ne v1, v2, :cond_5

    iget-object v2, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    const-string v4, "Windows"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v1, "microsoft"

    :cond_5
    const/4 v7, 0x7

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    const/4 v7, 0x2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x3

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x3

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v7, 0x2

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_IconImg:Landroid/net/Uri;

    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->getOfflineStr()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x7

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x7

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x3

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v7, 0x6

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_OnOffImg:Landroid/net/Uri;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->getTimerStr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x7

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x4

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_TimerImg:Landroid/net/Uri;

    const/4 v7, 0x4

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsAttacker:Z

    const/4 v7, 0x1

    if-eqz v0, :cond_6

    const-string v0, "Yes"

    const/4 v7, 0x7

    goto :goto_2

    const/4 v5, 0x2

    :cond_6
    const-string v0, "No"

    :goto_2
    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sAttackerStr:Ljava/lang/String;

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsNetCutDefender:Z

    if-eqz v0, :cond_7

    const/4 v7, 0x3

    const-string v0, "Yes"

    const/4 v7, 0x5

    goto :goto_3

    const/4 v1, 0x3

    :cond_7
    const/4 v7, 0x0

    const-string v0, "No"

    :goto_3
    const/4 v7, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sDefenderStr:Ljava/lang/String;

    const/4 v7, 0x4

    return-void

    const/4 v3, 0x0
.end method

.method public SetSchedule(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v0, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode;->SetCurrentScheduleOffLeftStr()V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public SetScheduleTime(IIIII)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    const/4 v2, 0x7

    iput-object v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacBuf:[B

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacString:Ljava/lang/String;

    const/4 v2, 0x4

    iput-object v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacStr:Ljava/lang/String;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x1

    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x5

    iput p2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x1

    iput p3, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x3

    iput p4, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iput p5, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result p2

    const/4 v2, 0x2

    iput p2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeStartTime:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x0

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result p2

    const/4 v2, 0x7

    add-int/2addr p2, p5

    iput p2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    nop

    return-void

    const/4 v2, 0x6
.end method

.method public SetType(I)V
    .locals 1

    iput p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_nType:I

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-ne p0, p1, :cond_0

    const/4 v2, 0x0

    const/4 p1, 0x1

    const/4 v2, 0x1

    return p1

    const/4 v0, 0x6

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x7

    if-eq v0, v1, :cond_1

    goto :goto_0

    const/4 v2, 0x0

    :cond_1
    const/4 v2, 0x3

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode;

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    const/4 v2, 0x6

    iget-object p1, p1, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    const/4 v2, 0x6

    return p1

    const/4 v0, 0x7

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1

    const/4 v2, 0x3
.end method

.method public getAttackerStr()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x5

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsAttacker:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v0, "Yes"

    const/4 v1, 0x1

    goto :goto_0

    const/4 v1, 0x4

    :cond_0
    const/4 v1, 0x3

    const-string v0, "No"

    :goto_0
    const/4 v1, 0x4

    return-object v0

    const/4 v0, 0x7
.end method

.method public getBrand()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sBrand:Ljava/lang/String;

    const/4 v1, 0x1

    return-object v0

    const/4 v1, 0x1
.end method

.method public getDefenderStr()Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsNetCutDefender:Z

    if-eqz v0, :cond_0

    const/4 v1, 0x6

    const-string v0, "Yes"

    const/4 v1, 0x7

    goto :goto_0

    const/4 v1, 0x0

    :cond_0
    const/4 v1, 0x6

    const-string v0, "No"

    :goto_0
    const/4 v1, 0x0

    return-object v0

    const/4 v1, 0x0
.end method

.method public getGroupName()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sGroupName:Ljava/lang/String;

    return-object v0

    const/4 v1, 0x2
.end method

.method public getIP()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sIPs:Ljava/lang/String;

    const/4 v1, 0x0

    return-object v0

    const/4 v1, 0x4
.end method

.method public getMac()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacString:Ljava/lang/String;

    const/4 v1, 0x3

    return-object v0

    const/4 v1, 0x4
.end method

.method public getMacBuf()[B
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    return-object v0

    const/4 v1, 0x6
.end method

.method public getNodeName()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    const/4 v1, 0x1

    return-object v0

    const/4 v0, 0x3
.end method

.method public getOfflineStr()Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsOffLine:Z

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    const/4 v1, 0x7

    const-string v0, "Offline"

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    const/4 v1, 0x6

    const-string v0, "OnLine"

    :goto_0
    return-object v0

    const/4 v1, 0x4
.end method

.method public getTimerStr()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    if-lez v0, :cond_0

    const-string v0, "Timer_Offline"

    const/4 v1, 0x5

    return-object v0

    const/4 v1, 0x1

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    if-nez v0, :cond_2

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v1, 0x5

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    if-nez v0, :cond_2

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    if-nez v0, :cond_2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    goto :goto_0

    const/4 v0, 0x3

    :cond_1
    const/4 v1, 0x3

    const-string v0, "Timer_Online"

    const/4 v1, 0x0

    return-object v0

    const/4 v1, 0x4

    :cond_2
    :goto_0
    const/4 v1, 0x3

    const-string v0, "Timer_exist"

    const/4 v1, 0x5

    return-object v0

    const/4 v1, 0x4
.end method

.method public hashCode()I
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/4 v1, 0x6

    return v0

    const/4 v1, 0x1
.end method

.method public isAttacker()Z
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsAttacker:Z

    return v0

    const/4 v1, 0x6
.end method

.method public isGateway()Z
    .locals 2

    const/4 v1, 0x6

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsGateway:Z

    const/4 v1, 0x4

    return v0

    const/4 v0, 0x0
.end method

.method public isMyself()Z
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsMyself:Z

    const/4 v1, 0x2

    return v0

    const/4 v1, 0x2
.end method

.method public isNetCutDefender()Z
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsNetCutDefender:Z

    return v0

    const/4 v0, 0x3
.end method

.method public isOffline()Z
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsOffLine:Z

    return v0

    const/4 v1, 0x0
.end method

.method public isSelected()Z
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode;->selected:Z

    return v0

    const/4 v1, 0x6
.end method

.method public setAttacker(Z)V
    .locals 1

    const/4 v0, 0x4

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsAttacker:Z

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public setBrand(Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sBrand:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public setGateway(Z)V
    .locals 1

    const/4 v0, 0x4

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsGateway:Z

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public setIP(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sIPs:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public setMac(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sMacString:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public setMyself(Z)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsMyself:Z

    return-void

    const/4 v0, 0x2
.end method

.method public setNetCutDefender(Z)V
    .locals 1

    const/4 v0, 0x7

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsNetCutDefender:Z

    const/4 v0, 0x0

    return-void

    const/4 v0, 0x0
.end method

.method public setNodeName(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public setOffline(Z)V
    .locals 1

    const/4 v0, 0x6

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetWorkNode;->m_bIsOffLine:Z

    return-void

    const/4 v0, 0x1
.end method

.method public setSelected(Z)V
    .locals 1

    const/4 v0, 0x7

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetWorkNode;->selected:Z

    nop

    return-void

    const/4 v0, 0x6
.end method
