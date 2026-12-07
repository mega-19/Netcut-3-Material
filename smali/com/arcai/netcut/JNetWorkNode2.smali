.class public Lcom/arcai/netcut/JNetWorkNode2;
.super Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;


# static fields
.field public static final m_sImgPath:Ljava/lang/String; = "android.resource://com.arcai.netcut/drawable/"

.field public static m_sSearchStr:Ljava/lang/String; = ""


# instance fields
.field public m_BlackListImg:Landroid/net/Uri;

.field public m_IconImg:Landroid/net/Uri;

.field public m_OnOffImg:Landroid/net/Uri;

.field public m_TimerImg:Landroid/net/Uri;

.field public m_attackImg:Landroid/net/Uri;

.field public m_bBodyUIExpand:Z

.field public m_bSpeedUIExpand:Z

.field public m_nScheduleCountDownTimerSecond:I

.field public m_protectImg:Landroid/net/Uri;

.field public m_sAttackerStr:Ljava/lang/String;

.field public m_sDefenderStr:Ljava/lang/String;

.field public m_sScheDuleCountDownStr:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    return-void

    const/4 v0, 0x5
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;-><init>()V

    const/4 v1, 0x4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bSpeedUIExpand:Z

    const/4 v1, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bBodyUIExpand:Z

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetWorkNode2;->iniNode()V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method private iniNode()V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public CompareValue()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getOfflineStr()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    return-object v0

    const/4 v0, 0x2
.end method

.method public Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x6

    new-instance v0, Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v1, 0x5

    invoke-direct {v0}, Lcom/arcai/netcut/JNetWorkNode2;-><init>()V

    return-object v0

    const/4 v0, 0x6
.end method

.method public bridge synthetic Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageInterface;
    .locals 2

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->Create()Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v1, 0x0

    return-object v0

    const/4 v0, 0x7
.end method

.method public GetAttackImgUri()Landroid/net/Uri;
    .locals 2

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_attackImg:Landroid/net/Uri;

    return-object v0

    const/4 v1, 0x5
.end method

.method public GetIconImgUri()Landroid/net/Uri;
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_IconImg:Landroid/net/Uri;

    const/4 v1, 0x0

    return-object v0

    const/4 v1, 0x3
.end method

.method public GetName()Ljava/lang/String;
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sNickname:Ljava/lang/String;

    const-string v1, ""

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x4

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sNickname:Ljava/lang/String;

    return-object v0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sHostname:Ljava/lang/String;

    const/4 v2, 0x3

    return-object v0

    const/4 v1, 0x0
.end method

.method public GetOnOffImgUri()Landroid/net/Uri;
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_OnOffImg:Landroid/net/Uri;

    const/4 v1, 0x6

    return-object v0

    const/4 v0, 0x3
.end method

.method public GetOnOffSpeedValue()I
    .locals 3

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->GetSpeedLimit()I

    move-result v0

    const/4 v2, 0x4

    const/4 v1, 0x4

    const/4 v2, 0x5

    if-eq v0, v1, :cond_0

    const/4 v2, 0x2

    return v1

    const/4 v0, 0x4

    :cond_0
    const/4 v0, 0x0

    return v0

    const/4 v0, 0x6
.end method

.method public GetOneTimeLeftScheduleOffMinutes()I
    .locals 3

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    const/4 v2, 0x7

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x5

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result v1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x5

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result v1

    const/4 v2, 0x2

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x3c

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    return v0

    const/4 v1, 0x4

    :cond_0
    const/4 v2, 0x6

    const/4 v0, 0x0

    return v0

    const/4 v2, 0x3
.end method

.method public GetProtectionImgUri()Landroid/net/Uri;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_protectImg:Landroid/net/Uri;

    return-object v0

    const/4 v0, 0x3
.end method

.method public GetScheduleEndHour()I
    .locals 3

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    return v0

    const/4 v1, 0x6
.end method

.method public GetScheduleEndMin()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    const/4 v2, 0x5

    return v0

    const/4 v2, 0x6
.end method

.method public GetScheduleStartHour()I
    .locals 3

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x3

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    const/4 v2, 0x3

    int-to-long v0, v0

    const/4 v2, 0x6

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    const/4 v2, 0x7

    return v0

    const/4 v2, 0x3
.end method

.method public GetScheduleStartMin()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    const/4 v2, 0x4

    int-to-long v0, v0

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools;->safeLongToInt(J)I

    move-result v0

    const/4 v2, 0x4

    return v0

    const/4 v1, 0x5
.end method

.method public GetSpeedLimit()I
    .locals 2

    const/4 v1, 0x7

    iget v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_nSpeedLimit:I

    return v0

    const/4 v1, 0x4
.end method

.method public GetTitle()Ljava/lang/String;
    .locals 3

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sIPStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sBrandName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 v2, 0x5

    return-object v0

    const/4 v0, 0x4
.end method

.method public IsContainName()Z
    .locals 4

    sget-object v0, Lcom/arcai/netcut/JNetWorkNode2;->m_sSearchStr:Ljava/lang/String;

    const/4 v3, 0x0

    const-string v1, ""

    const/4 v3, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v3, 0x5

    return v1

    const/4 v0, 0x0

    :cond_0
    sget-object v0, Lcom/arcai/netcut/JNetWorkNode2;->m_sSearchStr:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    const/4 v3, 0x6

    :cond_1
    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->GetTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    return v1

    const/4 v1, 0x4

    :cond_2
    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x6

    if-eqz v2, :cond_3

    const/4 v3, 0x5

    return v1

    const/4 v2, 0x7

    :cond_3
    const/4 v3, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v3, 0x4

    return v1

    const/4 v0, 0x2

    :cond_4
    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v3, 0x6

    if-eqz v0, :cond_5

    return v1

    const/4 v1, 0x5

    :cond_5
    const/4 v0, 0x0

    return v0

    const/4 v2, 0x3
.end method

.method public LoadBuffer(Ljava/nio/ByteBuffer;)Z
    .locals 1

    invoke-super {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;->LoadBuffer(Ljava/nio/ByteBuffer;)Z

    move-result p1

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->SetImgs()V

    :cond_0
    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->SetCurrentScheduleOffLeftStr()V

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->SetCompareValue()V

    const/4 v0, 0x5

    return p1

    const/4 v0, 0x7
.end method

.method public SetCurrentScheduleOffLeftStr()V
    .locals 7

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v6, 0x0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v6, 0x5

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    div-int/lit16 v0, v0, 0xe10

    const/4 v6, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v6, 0x2

    rem-int/lit16 v1, v1, 0xe10

    div-int/lit8 v1, v1, 0x3c

    const/4 v6, 0x7

    const/4 v1, 0x0

    const/4 v6, 0x7

    const/4 v2, 0x1

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "%02d H"

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v6, 0x7

    iget v5, v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v6, 0x6

    div-int/lit16 v5, v5, 0xe10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x4

    aput-object v5, v4, v1

    const/4 v6, 0x6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x5

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "%02d M"

    const/4 v6, 0x7

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v6, 0x5

    iget v4, v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    rem-int/lit16 v4, v4, 0xe10

    const/4 v6, 0x0

    div-int/lit8 v4, v4, 0x3c

    const/4 v6, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x3

    aput-object v4, v2, v1

    const/4 v6, 0x0

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x4

    goto :goto_0

    const/4 v2, 0x4

    :cond_0
    const/4 v6, 0x7

    const-string v0, "%02d Minutes"

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v6, 0x6

    iget-object v3, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v3, v3, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    const/4 v6, 0x6

    rem-int/lit16 v3, v3, 0xe10

    div-int/lit8 v3, v3, 0x3c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x6

    aput-object v3, v2, v1

    const/4 v6, 0x5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v6, 0x2

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sScheDuleCountDownStr:Ljava/lang/String;

    const/4 v6, 0x2

    goto :goto_1

    const/4 v2, 0x1

    :cond_1
    const/4 v6, 0x1

    const-string v0, ""

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sScheDuleCountDownStr:Ljava/lang/String;

    :goto_1
    const/4 v6, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->SetImgs()V

    nop

    return-void

    const/4 v2, 0x2
.end method

.method public SetImgs()V
    .locals 8

    const/4 v7, 0x0

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v7, 0x5

    const-string v1, "base"

    iget-boolean v2, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bAttacker:Z

    if-eqz v2, :cond_0

    const/4 v7, 0x1

    const-string v1, "warning"

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x5

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_attackImg:Landroid/net/Uri;

    const/4 v7, 0x0

    const-string v1, "base"

    iget-boolean v2, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bDefender:Z

    if-eqz v2, :cond_1

    const/4 v7, 0x2

    const-string v1, "protect"

    :cond_1
    const/4 v7, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x4

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_protectImg:Landroid/net/Uri;

    const/4 v7, 0x6

    const-string v1, "google"

    const/4 v7, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    const-string v3, "\\s"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x2

    const-string v3, "[^A-Za-z0-9]"

    const/4 v7, 0x5

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getOfflineStr()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x1

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    sget-object v5, Lcom/arcai/netcut/tools;->IconNames:Ljava/util/List;

    const/4 v7, 0x2

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    sget-object v5, Lcom/arcai/netcut/tools;->IconNames:Ljava/util/List;

    const/4 v7, 0x5

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_2

    move-object v1, v5

    const/4 v7, 0x4

    goto :goto_1

    const/4 v7, 0x7

    :cond_2
    const/4 v7, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    const/4 v4, 0x1

    :cond_3
    :goto_1
    sget-object v2, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const/4 v7, 0x6

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v7, 0x5

    if-eqz v2, :cond_4

    sget-object v2, Lcom/arcai/netcut/tools;->Name2File:Ljava/util/HashMap;

    const/4 v7, 0x7

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v7, 0x5

    check-cast v1, Ljava/lang/String;

    :cond_4
    const/4 v7, 0x7

    const-string v2, "google"

    const/4 v7, 0x4

    if-ne v1, v2, :cond_5

    iget-object v2, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sHostname:Ljava/lang/String;

    const-string v4, "Windows"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v7, 0x1

    if-eqz v2, :cond_5

    const/4 v7, 0x5

    const-string v1, "microsoft"

    :cond_5
    const/4 v7, 0x2

    const-string v2, "google"

    if-ne v1, v2, :cond_6

    const/4 v7, 0x4

    iget-object v2, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sHostname:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x6

    const-string v4, "-hp-"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v7, 0x4

    if-eqz v2, :cond_6

    const/4 v7, 0x6

    const-string v1, "hp"

    :cond_6
    const/4 v7, 0x3

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    const-string v1, "_"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x7

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v7, 0x5

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_IconImg:Landroid/net/Uri;

    const/4 v7, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getOfflineStr()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x4

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v7, 0x3

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    const-string v2, "online"

    const/4 v7, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->GetSpeedLimit()I

    move-result v2

    const/4 v7, 0x0

    mul-int/lit8 v2, v2, 0x19

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x6

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v7, 0x3

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "android.resource://com.arcai.netcut/drawable/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_OnOffImg:Landroid/net/Uri;

    iget-boolean v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bIsBlackList:Z

    const/4 v7, 0x1

    if-eqz v1, :cond_7

    const-string v1, "blacklist_on"

    const/4 v7, 0x5

    goto :goto_2

    const/4 v2, 0x3

    :cond_7
    const-string v1, "blacklist_off"

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "android.resource://com.arcai.netcut/drawable/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x6

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v7, 0x1

    iput-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_BlackListImg:Landroid/net/Uri;

    const/4 v7, 0x3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x5

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->getTimerStr()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x7

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x6

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v7, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_TimerImg:Landroid/net/Uri;

    const/4 v7, 0x2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bAttacker:Z

    const/4 v7, 0x3

    if-eqz v0, :cond_8

    const-string v0, "Yes"

    goto :goto_3

    const/4 v3, 0x0

    :cond_8
    const/4 v7, 0x7

    const-string v0, "No"

    :goto_3
    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sAttackerStr:Ljava/lang/String;

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bDefender:Z

    const/4 v7, 0x4

    if-eqz v0, :cond_9

    const/4 v7, 0x4

    const-string v0, "Yes"

    goto :goto_4

    const/4 v3, 0x7

    :cond_9
    const-string v0, "No"

    :goto_4
    const/4 v7, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sDefenderStr:Ljava/lang/String;

    nop

    return-void

    const/4 v3, 0x0
.end method

.method public SetSchedule(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v0, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetWorkNode2;->SetCurrentScheduleOffLeftStr()V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public SetScheduleTime(IIIII)V
    .locals 3

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacBuf:[B

    iput-object v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacBuf:[B

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacStr:Ljava/lang/String;

    iput-object v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacStr:Ljava/lang/String;

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x6

    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x5

    iput p2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iput p3, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x1

    iput p4, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x7

    iput p5, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v2, 0x4

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result p2

    iput p2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeStartTime:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    invoke-static {}, Lcom/arcai/netcut/tools;->GetCurrentTimeSecondsGMT()I

    move-result p2

    add-int/2addr p2, p5

    iput p2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nOneTimeEndTime:I

    return-void

    const/4 v2, 0x5
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v2, 0x6

    if-ne p0, p1, :cond_0

    const/4 v2, 0x0

    const/4 p1, 0x1

    return p1

    const/4 v2, 0x2

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x3

    if-eq v0, v1, :cond_1

    goto :goto_0

    const/4 v2, 0x5

    :cond_1
    check-cast p1, Lcom/arcai/netcut/JNetWorkNode2;

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacBuf:[B

    iget-object p1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacBuf:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    const/4 v2, 0x7

    return p1

    const/4 v0, 0x0

    :cond_2
    :goto_0
    const/4 v2, 0x0

    const/4 p1, 0x0

    const/4 v2, 0x4

    return p1

    const/4 v0, 0x5
.end method

.method public getAttackerStr()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bAttacker:Z

    if-eqz v0, :cond_0

    const-string v0, "Yes"

    goto :goto_0

    const/4 v0, 0x2

    :cond_0
    const/4 v1, 0x6

    const-string v0, "No"

    :goto_0
    return-object v0

    const/4 v0, 0x6
.end method

.method public getBrand()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sBrandName:Ljava/lang/String;

    return-object v0

    const/4 v0, 0x0
.end method

.method public getCopyMac()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacStr:Ljava/lang/String;

    const-string v1, "["

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x7

    const-string v1, "]"

    const/4 v3, 0x6

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    return-object v0

    const/4 v0, 0x2
.end method

.method public getDefenderStr()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x6

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bDefender:Z

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v0, "Yes"

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    const-string v0, "No"

    :goto_0
    return-object v0

    const/4 v0, 0x3
.end method

.method public getIP()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sIPStr:Ljava/lang/String;

    return-object v0

    const/4 v0, 0x7
.end method

.method public getMac()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacStr:Ljava/lang/String;

    const/4 v1, 0x4

    return-object v0

    const/4 v0, 0x7
.end method

.method public getMacBuf()[B
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacBuf:[B

    return-object v0

    const/4 v1, 0x6
.end method

.method public getNodeName()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sHostname:Ljava/lang/String;

    const/4 v1, 0x5

    return-object v0

    const/4 v1, 0x5
.end method

.method public getOfflineStr()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bOff:Z

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    const-string v0, "Offline"

    goto :goto_0

    const/4 v1, 0x4

    :cond_0
    const-string v0, "OnLine"

    :goto_0
    const/4 v1, 0x5

    return-object v0

    const/4 v0, 0x4
.end method

.method public getTimerStr()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nLeftSeconds:I

    if-lez v0, :cond_0

    const/4 v1, 0x1

    const-string v0, "Timer_Offline"

    const/4 v1, 0x7

    return-object v0

    const/4 v0, 0x3

    :cond_0
    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v1, 0x0

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartHour:I

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v1, 0x5

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyStartMinues:I

    const/4 v1, 0x7

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v1, 0x4

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndHour:I

    const/4 v1, 0x6

    if-nez v0, :cond_2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_nDailyEndMinutes:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    goto :goto_0

    const/4 v1, 0x2

    :cond_1
    const/4 v1, 0x4

    const-string v0, "Timer_Online"

    const/4 v1, 0x2

    return-object v0

    const/4 v0, 0x6

    :cond_2
    :goto_0
    const/4 v1, 0x2

    const-string v0, "Timer_exist"

    return-object v0

    const/4 v1, 0x1
.end method

.method public hashCode()I
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacBuf:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/4 v1, 0x0

    return v0

    const/4 v1, 0x5
.end method

.method public isActive()Z
    .locals 2

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bOnline:Z

    const/4 v1, 0x4

    return v0

    const/4 v0, 0x2
.end method

.method public isAttacker()Z
    .locals 2

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bAttacker:Z

    const/4 v1, 0x5

    return v0

    const/4 v1, 0x2
.end method

.method public isGateway()Z
    .locals 2

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bIsGateWay:Z

    const/4 v1, 0x6

    return v0

    const/4 v0, 0x0
.end method

.method public isMyself()Z
    .locals 2

    const/4 v1, 0x3

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bIsMyDevice:Z

    const/4 v1, 0x0

    return v0

    const/4 v1, 0x6
.end method

.method public isNetCutDefender()Z
    .locals 2

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bDefender:Z

    const/4 v1, 0x1

    return v0

    const/4 v1, 0x1
.end method

.method public isOffline()Z
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetWorkNode2;->m_bOff:Z

    return v0

    const/4 v0, 0x1
.end method
