.class public Lcom/arcai/netcut/JActionManager2;
.super Ljava/lang/Object;


# instance fields
.field private m_Context:Lcom/arcai/netcut/UI/MainActivity2;

.field private m_Driver:Lcom/arcai/netcut/JNetCutDriver2;

.field private m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

.field private m_bDoneShowFastScan:Z

.field private m_bDoneShowMethodSuggestion:Z

.field private m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

.field private m_lastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

.field private final m_lock:Ljava/lang/Object;

.field public final m_nCutWaitSeconds:I

.field public final m_nDefaultWaitSeconds:I

.field private m_nDisplayMessageTime:I

.field private m_nLastActionTime:J

.field private m_nLastCutOffActionTime:J

.field private m_nLastSCanActionTime:J

.field public final m_nOperationWaitTime:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final m_nRepeatActionWaitSeconds:I

.field public final m_nRepeatCutActionSeconds:I

.field public final m_nRepeatScanActionWaitSeconds:I

.field public final m_nRepeatScanWaitSeconds:I

.field private m_sMessage:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    iput v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nCutWaitSeconds:I

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nRepeatActionWaitSeconds:I

    const/4 v2, 0x6

    const/16 v0, 0xbb8

    iput v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nRepeatScanActionWaitSeconds:I

    const/4 v2, 0x3

    const v0, 0xea60

    const/4 v2, 0x2

    iput v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nRepeatCutActionSeconds:I

    const/4 v2, 0x5

    const/4 v1, 0x5

    iput v1, p0, Lcom/arcai/netcut/JActionManager2;->m_nDefaultWaitSeconds:I

    const/4 v2, 0x2

    iput v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nRepeatScanWaitSeconds:I

    new-instance v0, Ljava/util/HashMap;

    const/4 v2, 0x7

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nOperationWaitTime:Ljava/util/Map;

    const/4 v2, 0x5

    const-wide/16 v0, 0x0

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastSCanActionTime:J

    iput-wide v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastActionTime:J

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_lock:Ljava/lang/Object;

    const/4 v0, 0x7

    const/4 v0, 0x0

    const/4 v2, 0x4

    iput-boolean v0, p0, Lcom/arcai/netcut/JActionManager2;->m_bDoneShowMethodSuggestion:Z

    iput-boolean v0, p0, Lcom/arcai/netcut/JActionManager2;->m_bDoneShowFastScan:Z

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager2;->m_Driver:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-virtual {p0}, Lcom/arcai/netcut/JActionManager2;->Init()V

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method GetMessage()Ljava/lang/String;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_sMessage:Ljava/lang/String;

    const/4 v1, 0x5

    return-object v0

    const/4 v0, 0x3
.end method

.method GetMessageDisplayTime()I
    .locals 2

    const/4 v1, 0x3

    iget v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nDisplayMessageTime:I

    const/4 v1, 0x2

    return v0

    const/4 v0, 0x3
.end method

.method Init()V
    .locals 3

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    iput-wide v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastActionTime:J

    const/4 v0, 0x0

    const/4 v2, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v2, 0x7

    const-string v0, ""

    const/4 v2, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_sMessage:Ljava/lang/String;

    nop

    return-void

    const/4 v2, 0x5
.end method

.method IsPassMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)Z
    .locals 5

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v1, 0x6

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    const/4 v4, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v0

    const/4 v4, 0x7

    const/4 v2, 0x6

    const/4 v4, 0x5

    if-ne v0, v2, :cond_1

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v0

    const/4 v4, 0x6

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v4, 0x3

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    move-object v1, p1

    const/4 v4, 0x4

    check-cast v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x6

    invoke-virtual {p0, v0, v1}, Lcom/arcai/netcut/JActionManager2;->OnOptionMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Z

    move-result v1

    :cond_1
    const/4 v4, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v0

    const/4 v4, 0x7

    const/16 v3, 0xc

    const/4 v4, 0x1

    if-ne v0, v3, :cond_2

    move-object v0, p1

    move-object v0, p1

    const/4 v4, 0x7

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    const/4 v4, 0x4

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JActionManager2;->OnSpeedControlMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;)Z

    move-result v0

    const/4 v4, 0x0

    move v1, v0

    :cond_2
    const/4 v4, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v0

    const/4 v4, 0x0

    if-ne v0, v2, :cond_3

    move-object v0, p1

    move-object v0, p1

    const/4 v4, 0x5

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget v2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v4, 0x6

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JActionManager2;->OnScanMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Z

    move-result v1

    :cond_3
    :goto_0
    const/4 v4, 0x3

    if-eqz v1, :cond_4

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager2;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v4, 0x4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastActionTime:J

    :cond_4
    const/4 v4, 0x1

    return v1

    const/4 v0, 0x4
.end method

.method OnOptionMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Z
    .locals 8

    iget p2, p2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v7, 0x4

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v7, 0x0

    const/4 v0, 0x1

    if-eq p2, p1, :cond_0

    const/4 v7, 0x4

    return v0

    const/4 v1, 0x5

    :cond_0
    const-string p1, "Netcut is busy actioning on previous Operation. Please wait"

    const/4 v7, 0x6

    iget-object p2, p0, Lcom/arcai/netcut/JActionManager2;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    check-cast p2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastActionTime:J

    const/4 v7, 0x3

    sub-long v5, v1, v3

    const-wide/16 v1, 0x3e8

    cmp-long v3, v5, v1

    if-lez v3, :cond_1

    const/4 v7, 0x0

    return v0

    const/4 v0, 0x1

    :cond_1
    const/4 v7, 0x2

    iget p2, p2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v1, 0x0

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    const/4 v7, 0x0

    move v1, v0

    move v1, v0

    const/4 v7, 0x7

    goto :goto_0

    const/4 v0, 0x7

    :pswitch_1
    const-string p1, "Netcut is busy setting to use FAKE MAC address when cut off. Please wait"

    goto :goto_0

    const/4 v6, 0x3

    :pswitch_2
    const-string p1, "Netcut is busy setting CUT OFF METHOD. Please wait"

    goto :goto_0

    const/4 v6, 0x5

    :pswitch_3
    const/4 v7, 0x6

    const-string p1, "Netcut is busy scanning network. Please wait"

    const/4 v7, 0x6

    goto :goto_0

    const/4 v6, 0x5

    :pswitch_4
    const-string p1, "Netcut is busy setting up DEFENDER. Please wait"

    :goto_0
    const/4 v7, 0x0

    if-nez v1, :cond_2

    const/4 p2, 0x5

    invoke-virtual {p0, p1, p2}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    :cond_2
    const/4 v7, 0x7

    return v1

    const/4 v3, 0x4

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method OnScanMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Z
    .locals 10

    const/4 v9, 0x1

    iget-boolean v0, p0, Lcom/arcai/netcut/JActionManager2;->m_bDoneShowFastScan:Z

    const/4 v9, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v9, 0x5

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_lastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v9, 0x0

    iget-wide v5, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastSCanActionTime:J

    sub-long v7, v3, v5

    const-wide/32 v3, 0xea60

    const-wide/32 v3, 0xea60

    cmp-long v0, v7, v3

    const/4 v9, 0x5

    if-gez v0, :cond_0

    const/4 v9, 0x6

    iput-boolean v2, p0, Lcom/arcai/netcut/JActionManager2;->m_bDoneShowFastScan:Z

    const-string p1, "Is Scan not fast enough? Please try FAST SCAN option (PRO) , Go to Option--> FAST Scan to enable ."

    const/4 v9, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    const/4 v9, 0x7

    return v2

    const/4 v9, 0x0

    :cond_0
    const/4 v9, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v9, 0x4

    iget-wide v5, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastSCanActionTime:J

    const/4 v9, 0x2

    sub-long v7, v3, v5

    const-wide/16 v3, 0xbb8

    const/4 v9, 0x0

    cmp-long v0, v7, v3

    if-gez v0, :cond_1

    const-string p1, "Netcut is busy scanning network. Please wait"

    const/4 v0, 0x5

    const/4 v9, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    return v1

    const/4 v2, 0x6

    :cond_1
    const/4 v9, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager2;->m_lastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v9, 0x0

    iput-wide v0, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastSCanActionTime:J

    const/4 v9, 0x1

    return v2

    const/4 v1, 0x5
.end method

.method OnSniffMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;)Z
    .locals 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v6, 0x6

    iget-wide v2, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastActionTime:J

    const/4 v6, 0x7

    sub-long v4, v0, v2

    const/4 v6, 0x4

    const-wide/16 v0, 0x3e8

    const-wide/16 v0, 0x3e8

    const/4 v6, 0x2

    cmp-long p1, v4, v0

    if-lez p1, :cond_0

    const/4 v6, 0x6

    const/4 p1, 0x1

    const/4 v6, 0x6

    return p1

    const/4 v1, 0x7

    :cond_0
    const/4 v6, 0x1

    const-string p1, "Netcut is busy actioning on previous Changing netcard. Please wait"

    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    const/4 v6, 0x6

    const/4 p1, 0x0

    const/4 v6, 0x0

    return p1

    const/4 v6, 0x2
.end method

.method OnSpeedControlMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;)Z
    .locals 9

    iget-boolean v0, p0, Lcom/arcai/netcut/JActionManager2;->m_bDoneShowMethodSuggestion:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    if-eqz v0, :cond_0

    const/4 v8, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager2;->m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    const/4 v8, 0x4

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->IsSame(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;)Z

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastCutOffActionTime:J

    sub-long v6, v2, v4

    const-wide/32 v2, 0xea60

    const/4 v8, 0x6

    cmp-long v0, v6, v2

    const/4 v8, 0x5

    if-gez v0, :cond_0

    iput-boolean v1, p0, Lcom/arcai/netcut/JActionManager2;->m_bDoneShowMethodSuggestion:Z

    const/4 v8, 0x7

    const-string p1, "Is Speed Control/CUT OFF not working? Suggest tune up Cut off methods in  Netcut PRO Options, try different combination of Fake MAC or send message only to target User"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    const/4 v8, 0x2

    return v1

    const/4 v6, 0x5

    :cond_0
    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nID:I

    const/4 v8, 0x0

    if-ne v0, v1, :cond_1

    const/4 v8, 0x6

    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nValue:I

    const/4 v8, 0x3

    if-nez v0, :cond_1

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager2;->m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    const/4 v8, 0x4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v8, 0x6

    iput-wide v2, p0, Lcom/arcai/netcut/JActionManager2;->m_nLastCutOffActionTime:J

    :cond_1
    const/4 v8, 0x4

    return v1

    const/4 v0, 0x1
.end method

.method SetMainContext(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager2;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public ShowMessage(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x5

    iget-object p2, p0, Lcom/arcai/netcut/JActionManager2;->m_sMessage:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager2;->m_sMessage:Ljava/lang/String;

    iget-object p2, p0, Lcom/arcai/netcut/JActionManager2;->m_Driver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v0, 0x3

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/JNetCutDriver2;->NotifyUIMessageNoTimeOut(Ljava/lang/String;)V

    :cond_0
    nop

    return-void

    const/4 v0, 0x6
.end method
