.class public Lcom/arcai/netcut/JDeviceManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/JDeviceManager$ThreadMonitor;
    }
.end annotation


# instance fields
.field private m_Context:Lcom/arcai/netcut/UI/MainActivity2;

.field public m_DevArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;",
            ">;"
        }
    .end annotation
.end field

.field private m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

.field m_DeviceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;",
            ">;"
        }
    .end annotation
.end field

.field private final m_lock:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 2

    const/4 v1, 0x5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x6

    const/4 v0, 0x0

    const/4 v1, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 v1, 0x5

    new-instance v0, Ljava/lang/Object;

    const/4 v1, 0x2

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_lock:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    const/4 v1, 0x6

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x6

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    return-void

    const/4 v0, 0x7
.end method

.method private ThreadMonitorRun()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0xbb8

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v1, 0x4

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v1, 0x1

    :cond_0
    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JDeviceManager;->HasWorkingDev()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JDeviceManager;->ShowDeviceDlg()V

    :cond_1
    return-void

    const/4 v0, 0x1
.end method

.method static synthetic access$000(Lcom/arcai/netcut/JDeviceManager;)Lcom/arcai/netcut/JMonitorDeviceDlg;
    .locals 1

    iget-object p0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    return-object p0

    const/4 v0, 0x0
.end method

.method static synthetic access$100(Lcom/arcai/netcut/JDeviceManager;)Lcom/arcai/netcut/UI/MainActivity2;
    .locals 1

    iget-object p0, p0, Lcom/arcai/netcut/JDeviceManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x4

    return-object p0

    const/4 v0, 0x4
.end method

.method static synthetic access$200(Lcom/arcai/netcut/JDeviceManager;)V
    .locals 1

    const/4 v0, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JDeviceManager;->ThreadMonitorRun()V

    const/4 v0, 0x7

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public GetTitleTxt()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 v2, 0x5

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    const/4 v0, 0x2

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    invoke-virtual {v0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x2

    const v1, 0x7f0d0066

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/JDeviceManager;->HasWorkingDev()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0d0068

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JDeviceManager;->HasOnlineDev()Z

    move-result v1

    const/4 v2, 0x4

    if-nez v1, :cond_2

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    invoke-virtual {v0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0d0069

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const/4 v2, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/JDeviceManager;->HasAnyDevice()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 v2, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x0

    const v1, 0x7f0d0067

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_3
    const/4 v2, 0x0

    return-object v0

    const/4 v2, 0x7
.end method

.method HasAnyDevice()Z
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x6

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    const/4 v0, 0x2

    const/4 v0, 0x0

    :goto_0
    return v0

    const/4 v1, 0x4
.end method

.method HasOnlineDev()Z
    .locals 3

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    const/4 v2, 0x6

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    const/4 v2, 0x3

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    check-cast v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    const/4 v2, 0x6

    iget-boolean v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bUp:Z

    const/4 v2, 0x6

    if-eqz v1, :cond_0

    const/4 v2, 0x3

    const/4 v0, 0x1

    return v0

    const/4 v2, 0x0

    :cond_1
    const/4 v0, 0x0

    return v0

    const/4 v0, 0x7
.end method

.method HasWorkingDev()Z
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    const/4 v2, 0x4

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    const/4 v2, 0x7

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x5

    check-cast v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    const/4 v2, 0x4

    iget-boolean v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_bMonitorOn:Z

    if-eqz v1, :cond_0

    const/4 v0, 0x7

    const/4 v0, 0x1

    return v0

    const/4 v2, 0x5

    :cond_1
    const/4 v2, 0x5

    const/4 v0, 0x0

    return v0

    const/4 v0, 0x5
.end method

.method OnDeviceMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    iget-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sDevName:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    new-instance v0, Lcom/arcai/netcut/JDeviceManager$1;

    const/4 v2, 0x7

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JDeviceManager$1;-><init>(Lcom/arcai/netcut/JDeviceManager;)V

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    nop

    return-void

    const/4 v1, 0x3
.end method

.method public OnNoNetCard()Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;
    .locals 5

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-static {v0}, Lcom/arcai/netcut/tools;->GetWIFIIP(Landroid/app/Activity;)I

    move-result v0

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x2

    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    invoke-virtual {v2, v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->isMyIP(I)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_0

    return-object v2

    const/4 v2, 0x0

    :cond_1
    const/4 v0, 0x0

    const/4 v4, 0x1

    return-object v0

    const/4 v1, 0x4
.end method

.method SetMainContext(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    nop

    return-void

    const/4 v0, 0x0
.end method

.method SetMonitorContext(Lcom/arcai/netcut/JMonitorDeviceDlg;)V
    .locals 2

    const/4 v1, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevManagerContext:Lcom/arcai/netcut/JMonitorDeviceDlg;

    iget-object p1, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    nop

    return-void

    const/4 v1, 0x1
.end method

.method public ShowDeviceDlg()V
    .locals 3

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x7

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v0, 0x1

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    new-instance v1, Lcom/arcai/netcut/JDeviceManager$2;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JDeviceManager$2;-><init>(Lcom/arcai/netcut/JDeviceManager;)V

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    const/4 v0, 0x5
.end method

.method Start()V
    .locals 1

    nop

    return-void

    const/4 v0, 0x3
.end method
