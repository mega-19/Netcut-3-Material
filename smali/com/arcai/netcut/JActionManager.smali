.class public Lcom/arcai/netcut/JActionManager;
.super Ljava/lang/Object;


# instance fields
.field private m_Context:Lcom/arcai/netcut/UI/MainActivity2;

.field private m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

.field private m_bDoneShowFastScan:Z

.field private m_bDoneShowMethodSuggestion:Z

.field private m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

.field private final m_lock:Ljava/lang/Object;

.field public final m_nCutWaitSeconds:I

.field public final m_nDefaultWaitSeconds:I

.field private m_nDisplayMessageTime:I

.field private m_nLastActionTime:J

.field private m_nLastCutOffActionTime:J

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

.field private m_sMessage:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x12c

    iput v0, p0, Lcom/arcai/netcut/JActionManager;->m_nCutWaitSeconds:I

    const/16 v0, 0x1f4

    const/4 v2, 0x4

    iput v0, p0, Lcom/arcai/netcut/JActionManager;->m_nRepeatActionWaitSeconds:I

    const/4 v2, 0x6

    const v0, 0xea60

    iput v0, p0, Lcom/arcai/netcut/JActionManager;->m_nRepeatCutActionSeconds:I

    const/4 v0, 0x3

    const/4 v0, 0x5

    iput v0, p0, Lcom/arcai/netcut/JActionManager;->m_nDefaultWaitSeconds:I

    const/4 v2, 0x0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_nOperationWaitTime:Ljava/util/Map;

    const-wide/16 v0, 0x0

    const-wide/16 v0, 0x0

    const/4 v2, 0x6

    iput-wide v0, p0, Lcom/arcai/netcut/JActionManager;->m_nLastActionTime:J

    const/4 v2, 0x0

    new-instance v0, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_lock:Ljava/lang/Object;

    const/4 v2, 0x7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/JActionManager;->m_bDoneShowMethodSuggestion:Z

    const/4 v2, 0x4

    iput-boolean v0, p0, Lcom/arcai/netcut/JActionManager;->m_bDoneShowFastScan:Z

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/JActionManager;->Init()V

    nop

    return-void

    const/4 v2, 0x5
.end method

.method static synthetic access$000(Lcom/arcai/netcut/JActionManager;)Lcom/arcai/netcut/UI/MainActivity2;
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/arcai/netcut/JActionManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    return-object p0

    const/4 v0, 0x1
.end method


# virtual methods
.method GetMessage()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_sMessage:Ljava/lang/String;

    return-object v0

    const/4 v0, 0x7
.end method

.method GetMessageDisplayTime()I
    .locals 2

    const/4 v1, 0x3

    iget v0, p0, Lcom/arcai/netcut/JActionManager;->m_nDisplayMessageTime:I

    const/4 v1, 0x1

    return v0

    const/4 v0, 0x2
.end method

.method Init()V
    .locals 3

    const-wide/16 v0, 0x0

    const/4 v2, 0x6

    iput-wide v0, p0, Lcom/arcai/netcut/JActionManager;->m_nLastActionTime:J

    const/4 v2, 0x6

    const/4 v0, 0x0

    const/4 v2, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    nop

    return-void

    const/4 v2, 0x7
.end method

.method IsPassMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)Z
    .locals 5

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v1, 0x1

    const/4 v4, 0x3

    if-eqz v0, :cond_2

    const/4 v4, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v0

    const/4 v4, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v2

    const/4 v4, 0x5

    if-eq v0, v2, :cond_0

    goto :goto_1

    const/4 v4, 0x2

    :cond_0
    const/4 v4, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    invoke-virtual {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v0

    const/16 v2, 0xc

    const/4 v4, 0x4

    if-ne v0, v2, :cond_1

    move-object v0, p1

    move-object v0, p1

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JActionManager;->OnSpeedControlMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;)Z

    move-result v0

    const/4 v4, 0x3

    goto :goto_0

    const/4 v3, 0x5

    :cond_1
    const/4 v4, 0x6

    move v0, v1

    :goto_0
    const/4 v4, 0x2

    iget-boolean v2, p0, Lcom/arcai/netcut/JActionManager;->m_bDoneShowFastScan:Z

    if-nez v2, :cond_3

    const/4 v4, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JActionManager;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    invoke-virtual {v2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v2

    const/4 v4, 0x0

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    const/4 v4, 0x4

    iput-boolean v1, p0, Lcom/arcai/netcut/JActionManager;->m_bDoneShowFastScan:Z

    const/4 v4, 0x1

    const-string p1, "Scan too slow? Try FAST SCAN option (PRO)."

    const/4 v4, 0x6

    const/4 v0, 0x0

    const/4 v4, 0x7

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V

    return v1

    const/4 v4, 0x4

    :cond_2
    :goto_1
    move v0, v1

    move v0, v1

    :cond_3
    const/4 v4, 0x3

    if-eqz v0, :cond_4

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v4, 0x2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/arcai/netcut/JActionManager;->m_nLastActionTime:J

    :cond_4
    const/4 v4, 0x0

    return v0

    const/4 v0, 0x2
.end method

.method OnOptionMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Z
    .locals 8

    const/4 v7, 0x2

    const-string p1, "Netcut is busy actioning on previous Operation. Please wait"

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_lastAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v7, 0x0

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v7, 0x5

    iget-wide v3, p0, Lcom/arcai/netcut/JActionManager;->m_nLastActionTime:J

    sub-long v5, v1, v3

    const/4 v7, 0x1

    const-wide/16 v1, 0x1f4

    cmp-long v3, v5, v1

    if-lez v3, :cond_0

    const/4 p1, 0x1

    return p1

    const/4 v4, 0x2

    :cond_0
    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    const/4 v6, 0x2

    :pswitch_1
    const/4 v7, 0x7

    const-string p1, "Netcut is busy setting to use FAKE MAC address when cut off. Please wait"

    const/4 v7, 0x5

    goto :goto_0

    const/4 v1, 0x0

    :pswitch_2
    const-string p1, "Netcut is busy setting CUT OFF METHOD. Please wait"

    goto :goto_0

    const/4 v5, 0x4

    :pswitch_3
    const/4 v7, 0x2

    const-string p1, "Netcut is busy scanning network. Please wait"

    const/4 v7, 0x4

    goto :goto_0

    const/4 v1, 0x1

    :pswitch_4
    const/4 v7, 0x2

    const-string p1, "Netcut is busy setting up DEFENDER. Please wait"

    :goto_0
    const/4 v0, 0x5

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V

    const/4 v7, 0x1

    const/4 p1, 0x0

    const/4 v7, 0x5

    return p1

    const/4 v0, 0x7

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

.method OnSniffMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;)Z
    .locals 7

    const/4 v6, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v6, 0x6

    iget-wide v2, p0, Lcom/arcai/netcut/JActionManager;->m_nLastActionTime:J

    const/4 v6, 0x2

    sub-long v4, v0, v2

    const/4 v6, 0x6

    const-wide/16 v0, 0x1f4

    const-wide/16 v0, 0x1f4

    cmp-long p1, v4, v0

    if-lez p1, :cond_0

    const/4 v6, 0x1

    const/4 p1, 0x1

    const/4 v6, 0x5

    return p1

    const/4 v4, 0x0

    :cond_0
    const/4 v6, 0x7

    const-string p1, "Netcut is busy actioning on previous Changing netcard. Please wait"

    const/4 v0, 0x1

    const/4 v0, 0x5

    const/4 v6, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V

    const/4 p1, 0x0

    const/4 v6, 0x7

    return p1

    const/4 v6, 0x6
.end method

.method OnSpeedControlMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;)Z
    .locals 9

    const/4 v8, 0x3

    iget-boolean v0, p0, Lcom/arcai/netcut/JActionManager;->m_bDoneShowMethodSuggestion:Z

    const/4 v8, 0x4

    const/4 v1, 0x1

    const/4 v8, 0x1

    if-nez v0, :cond_0

    const/4 v8, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager;->m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    const/4 v8, 0x5

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->IsSame(Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;)Z

    move-result v0

    const/4 v8, 0x3

    if-eqz v0, :cond_0

    const/4 v8, 0x2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v8, 0x1

    iget-wide v4, p0, Lcom/arcai/netcut/JActionManager;->m_nLastCutOffActionTime:J

    const/4 v8, 0x4

    sub-long v6, v2, v4

    const-wide/32 v2, 0xea60

    const-wide/32 v2, 0xea60

    cmp-long v0, v6, v2

    const/4 v8, 0x6

    if-gez v0, :cond_0

    iput-boolean v1, p0, Lcom/arcai/netcut/JActionManager;->m_bDoneShowMethodSuggestion:Z

    const-string p1, "Is it not working? Please Try tune up Cut off method in Pro setting, try different combination of Fake MAC or send message only to target User"

    const/4 v0, 0x1

    const/4 v0, 0x0

    const/4 v8, 0x6

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V

    return v1

    const/4 v6, 0x7

    :cond_0
    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nID:I

    if-ne v0, v1, :cond_1

    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nValue:I

    if-nez v0, :cond_1

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager;->m_LastCutOffAction:Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v8, 0x6

    iput-wide v2, p0, Lcom/arcai/netcut/JActionManager;->m_nLastCutOffActionTime:J

    :cond_1
    const/4 v8, 0x0

    return v1

    const/4 v7, 0x5
.end method

.method SetMainContext(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    nop

    return-void

    const/4 v0, 0x2
.end method

.method ShowMessage(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager;->m_sMessage:Ljava/lang/String;

    const/4 v0, 0x0

    iput p2, p0, Lcom/arcai/netcut/JActionManager;->m_nDisplayMessageTime:I

    const/4 v0, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JActionManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    if-nez p1, :cond_0

    nop

    return-void

    const/4 v0, 0x5

    :cond_0
    const/4 v0, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JActionManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    new-instance p2, Lcom/arcai/netcut/JActionManager$1;

    invoke-direct {p2, p0}, Lcom/arcai/netcut/JActionManager$1;-><init>(Lcom/arcai/netcut/JActionManager;)V

    const/4 v0, 0x2

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x3

    return-void

    const/4 v0, 0x1
.end method
