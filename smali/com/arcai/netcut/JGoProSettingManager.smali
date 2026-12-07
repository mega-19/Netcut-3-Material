.class public Lcom/arcai/netcut/JGoProSettingManager;
.super Ljava/lang/Object;


# instance fields
.field private m_Context:Lcom/arcai/netcut/UI/MainActivity2;

.field public m_SettingArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;"
        }
    .end annotation
.end field

.field private m_SettingContext:Lcom/arcai/netcut/JGoProDlg;

.field m_SettingMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;"
        }
    .end annotation
.end field

.field public m_SettingPositionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x5

    new-instance v0, Ljava/util/HashMap;

    const/4 v3, 0x4

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingMap:Ljava/util/Map;

    const/4 v3, 0x1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingArray:Ljava/util/ArrayList;

    const/4 v0, 0x6

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingContext:Lcom/arcai/netcut/JGoProDlg;

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x3

    const/16 v2, 0x16

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x0

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x4

    const/4 v2, 0x5

    const/4 v3, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x7

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v3, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v3, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    const/4 v3, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    return-void

    const/4 v1, 0x7
.end method

.method static synthetic access$000(Lcom/arcai/netcut/JGoProSettingManager;)Lcom/arcai/netcut/JGoProDlg;
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingContext:Lcom/arcai/netcut/JGoProDlg;

    return-object p0

    const/4 v0, 0x6
.end method


# virtual methods
.method GetAt(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    .locals 2

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingArray:Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x7

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    return-object p1

    const/4 v1, 0x1
.end method

.method GetCount()I
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingArray:Ljava/util/ArrayList;

    const/4 v1, 0x7

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0

    const/4 v0, 0x7
.end method

.method GetType(I)I
    .locals 1

    return p1

    const/4 v0, 0x3
.end method

.method GetTypeCount()I
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingArray:Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x7

    if-nez v0, :cond_0

    const/4 v1, 0x5

    const/4 v0, 0x1

    const/4 v1, 0x2

    return v0

    const/4 v0, 0x2

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    return v0

    const/4 v0, 0x5
.end method

.method GetViewHolder(I)Lcom/arcai/netcut/JIPCMessageViewBase;
    .locals 2

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x4

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x7

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 p1, 0x0

    const/4 v1, 0x5

    return-object p1

    const/4 v1, 0x4

    :pswitch_1
    const/4 v1, 0x4

    new-instance p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewSlowScan;

    invoke-direct {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewSlowScan;-><init>()V

    const/4 v1, 0x7

    return-object p1

    const/4 v1, 0x6

    :pswitch_2
    const/4 v1, 0x2

    new-instance p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewFakeMac;

    invoke-direct {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewFakeMac;-><init>()V

    return-object p1

    const/4 v1, 0x5

    :pswitch_3
    const/4 v1, 0x5

    new-instance p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;

    invoke-direct {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;-><init>()V

    return-object p1

    const/4 v1, 0x6

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method OnMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 3

    const/4 v2, 0x5

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v0

    const/4 v2, 0x2

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    move-object v0, p1

    const/4 v2, 0x2

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x6

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    :cond_0
    const/4 v2, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingMap:Ljava/util/Map;

    const/4 v2, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x3

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/JGoProSettingManager;->ReloadMap2Array()V

    return-void

    const/4 v2, 0x4
.end method

.method ReloadMap2Array()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingContext:Lcom/arcai/netcut/JGoProDlg;

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingContext:Lcom/arcai/netcut/JGoProDlg;

    new-instance v1, Lcom/arcai/netcut/JGoProSettingManager$1;

    const/4 v2, 0x6

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JGoProSettingManager$1;-><init>(Lcom/arcai/netcut/JGoProSettingManager;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JGoProDlg;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    const/4 v2, 0x0
.end method

.method ReloadMap2ArrayUI()V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x4

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingPositionMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    iget-object v2, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingMap:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x5

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x4

    check-cast v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    if-eqz v1, :cond_0

    const/4 v3, 0x3

    iget-object v2, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x6

    goto :goto_0

    const/4 v2, 0x7

    :cond_1
    nop

    return-void

    const/4 v0, 0x3
.end method

.method SetMainContext(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    const/4 v0, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    nop

    return-void

    const/4 v0, 0x2
.end method

.method SetMonitorContext(Lcom/arcai/netcut/JGoProDlg;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JGoProSettingManager;->m_SettingContext:Lcom/arcai/netcut/JGoProDlg;

    invoke-virtual {p0}, Lcom/arcai/netcut/JGoProSettingManager;->ReloadMap2ArrayUI()V

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x2
.end method
