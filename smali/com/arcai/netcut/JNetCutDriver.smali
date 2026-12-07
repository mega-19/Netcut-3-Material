.class public Lcom/arcai/netcut/JNetCutDriver;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;,
        Lcom/arcai/netcut/JNetCutDriver$InitThread;,
        Lcom/arcai/netcut/JNetCutDriver$UIThread;,
        Lcom/arcai/netcut/JNetCutDriver$StartNetCutThread;,
        Lcom/arcai/netcut/JNetCutDriver$ClientSocketThread;,
        Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;,
        Lcom/arcai/netcut/JNetCutDriver$SocketWriterThread;
    }
.end annotation


# static fields
.field private static final ERROR_LOG_FILENAME:Ljava/lang/String; = "NetCutDriver-debug-error.log"

.field public static final EVENT_FIXED_MACNAME:I = 0x13

.field public static final EVENT_MAX_BRANDNAME:I = 0x20

.field public static final EVENT_MAX_HOSTNAME:I = 0x20

.field public static final EVENT_MAX_IPADDRESS:I = 0x7e

.field public static final EVENT_MAX_REQUEST_BUFFER:I = 0x30

.field public static final EVENT_TYPE_GATEWAY_UPDATE:I = 0x2

.field public static final EVENT_TYPE_GROUNDED_INFO:I = 0xb

.field public static final EVENT_TYPE_NETWORKDOWN:I = 0x4

.field public static final EVENT_TYPE_NEWNODE:I = 0x1

.field public static final EVENT_TYPE_NEWNODE_NAME:I = 0x8

.field public static final EVENT_TYPE_NODE_CUT:I = 0x4

.field public static final EVENT_TYPE_NODE_DEFENDER:I = 0x1

.field public static final EVENT_TYPE_NODE_SCAN:I = 0x2

.field public static final EVENT_TYPE_PID:I = 0x3

.field public static final EVENT_TYPE_REQUIRE_REG:I = 0xa

.field public static final EVENT_TYPE_SERVER_MESSAGE:I = 0x7

.field private static final TAG:Ljava/lang/String; = "JNetCutDriver"

.field private static m_sLastError:Ljava/lang/String; = ""


# instance fields
.field private Updater:Lcom/arcai/netcut/JUpdater;

.field private m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;"
        }
    .end annotation
.end field

.field private m_Context:Lcom/arcai/netcut/UI/MainActivity2;

.field public m_DevManager:Lcom/arcai/netcut/JDeviceManager;

.field public m_ManagerAction:Lcom/arcai/netcut/JActionManager;

.field public m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

.field private m_MessageQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;"
        }
    .end annotation
.end field

.field private m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;"
        }
    .end annotation
.end field

.field public m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode;

.field private m_NetworkNodes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;"
        }
    .end annotation
.end field

.field private m_NodeBrandGroupUsers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;",
            ">;"
        }
    .end annotation
.end field

.field private m_NodeGateways:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;"
        }
    .end annotation
.end field

.field private m_NodeMyself:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;"
        }
    .end annotation
.end field

.field private m_NodeUsers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;"
        }
    .end annotation
.end field

.field public m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

.field private m_SocketClient:Ljava/net/Socket;

.field private m_WriterMessages:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private m_bConnected:Z

.field m_bHasWarnedNoRoot:Z

.field m_bHasWarnedRoot:Z

.field public m_bIsAdShow:Z

.field private m_bIsProUser:Z

.field private m_bIsRoot:Z

.field private m_bNetworkDown:Z

.field private final m_lock:Ljava/lang/Object;

.field private m_nHeadPosition_Gateways:I

.field private m_nHeadPosition_Myself:I

.field private m_nHeadPosition_Users:I

.field private m_nLastScanTime:J

.field private m_nNetcutPid:I

.field private m_nNodeCount:I

.field private m_nTotalUsers:I

.field private m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    return-void

    const/4 v0, 0x7
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x1

    const/4 v0, 0x0

    const/4 v2, 0x4

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsAdShow:Z

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    const/4 v2, 0x7

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bConnected:Z

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nNetcutPid:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v2, 0x4

    iput-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v2, 0x4

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bNetworkDown:Z

    const/4 v2, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bHasWarnedNoRoot:Z

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bHasWarnedRoot:Z

    const/4 v2, 0x3

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsRoot:Z

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsProUser:Z

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nNodeCount:I

    new-instance v0, Lcom/arcai/netcut/JDeviceManager;

    invoke-direct {v0}, Lcom/arcai/netcut/JDeviceManager;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v2, 0x7

    new-instance v0, Lcom/arcai/netcut/JActionManager;

    const/4 v2, 0x6

    invoke-direct {v0}, Lcom/arcai/netcut/JActionManager;-><init>()V

    const/4 v2, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    const/4 v2, 0x7

    new-instance v0, Lcom/arcai/netcut/JGoProSettingManager;

    invoke-direct {v0}, Lcom/arcai/netcut/JGoProSettingManager;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    const/4 v2, 0x5

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    nop

    return-void

    const/4 v1, 0x1
.end method

.method private AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 2

    :try_start_0
    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    const/4 v0, 0x4

    :catch_0
    move-exception p1

    const/4 v1, 0x1

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    nop

    return-void

    const/4 v1, 0x3
.end method

.method private CheckUpdate()Ljava/io/InputStream;
    .locals 2

    const/4 v1, 0x4

    const/4 v0, 0x0

    const/4 v1, 0x0

    return-object v0

    const/4 v1, 0x4
.end method

.method private GetPid()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    const/4 v2, 0x6

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nNetcutPid:I

    const/4 v2, 0x1

    monitor-exit v0

    return v1

    const/4 v1, 0x3

    :catchall_0
    move-exception v1

    const/4 v2, 0x3

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private HandleIPCBatch2(Ljava/util/ArrayList;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v7, 0x4

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    nop

    return-void

    const/4 v3, 0x0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x2

    const/4 v2, 0x0

    move v3, v2

    move v3, v2

    :goto_0
    const/4 v7, 0x2

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v7, 0x3

    if-ge v2, v4, :cond_4

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x1

    check-cast v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v7, 0x1

    invoke-virtual {v4}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v5

    const/4 v7, 0x4

    if-eq v5, v1, :cond_3

    const/4 v6, 0x2

    const/4 v6, 0x4

    const/4 v7, 0x5

    if-eq v5, v6, :cond_2

    const/16 v6, 0xb

    if-eq v5, v6, :cond_1

    packed-switch v5, :pswitch_data_0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    const/4 v1, 0x5

    :pswitch_0
    check-cast v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    invoke-direct {p0, v4}, Lcom/arcai/netcut/JNetCutDriver;->OnNodeSceduleUpdate2(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V

    const/4 v7, 0x4

    goto :goto_1

    const/4 v3, 0x1

    :pswitch_1
    check-cast v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v7, 0x2

    invoke-direct {p0, v4}, Lcom/arcai/netcut/JNetCutDriver;->OnIdValueMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V

    goto :goto_2

    const/4 v5, 0x3

    :cond_1
    check-cast v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageStatus;

    iget-object v5, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v7, 0x0

    iget-object v4, v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageStatus;->m_sMessage:Ljava/lang/String;

    invoke-virtual {v5, v4}, Lcom/arcai/netcut/UI/MainActivity2;->OnStatus(Ljava/lang/String;)V

    const/4 v7, 0x0

    goto :goto_2

    const/4 v6, 0x5

    :cond_2
    const/4 v7, 0x0

    check-cast v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    iget-object v5, p0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v7, 0x1

    invoke-virtual {v5, v4}, Lcom/arcai/netcut/JDeviceManager;->OnDeviceMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V

    goto :goto_2

    const/4 v5, 0x7

    :cond_3
    const/4 v7, 0x2

    new-instance v3, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v7, 0x3

    check-cast v4, Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;

    const/4 v7, 0x1

    invoke-direct {v3, v4}, Lcom/arcai/netcut/JNetWorkNode;-><init>(Lcom/arcai/netcut/JIPCMessage/JIPCMessagePCInfo;)V

    invoke-direct {p0, v3}, Lcom/arcai/netcut/JNetCutDriver;->OnNewNodeUpdate(Lcom/arcai/netcut/JNetWorkNode;)V

    :goto_1
    const/4 v7, 0x6

    move v3, v1

    :goto_2
    add-int/lit8 v2, v2, 0x1

    const/4 v7, 0x6

    goto :goto_0

    const/4 v3, 0x4

    :cond_4
    const/4 v7, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver$7;

    const/4 v7, 0x0

    invoke-direct {v1, p0, v3, v0}, Lcom/arcai/netcut/JNetCutDriver$7;-><init>(Lcom/arcai/netcut/JNetCutDriver;ZLjava/util/ArrayList;)V

    invoke-virtual {p1, v1}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v2, 0x7

    nop

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private InitThreadRun()V
    .locals 4

    const/4 v3, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->extractNetcut()V

    const-string v0, "macdata"

    const/4 v3, 0x6

    const/4 v1, 0x0

    const v2, 0x7f0c0001

    invoke-virtual {p0, v2, v0, v1, v1}, Lcom/arcai/netcut/JNetCutDriver;->extractBinary(ILjava/lang/String;ZI)V

    const/4 v3, 0x5

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver$StartNetCutThread;

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver$StartNetCutThread;-><init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V

    const/4 v3, 0x2

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver$UIThread;

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver$UIThread;-><init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    nop

    return-void

    const/4 v2, 0x7
.end method

.method private KillDeletedNetCut(Ljava/util/ArrayList;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JProcess;",
            ">;)Z"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v7, 0x5

    const/4 v1, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x1

    const/4 v7, 0x2

    if-le v0, v2, :cond_0

    move v0, v2

    move v0, v2

    goto :goto_0

    const/4 v3, 0x5

    :cond_0
    const/4 v7, 0x3

    move v0, v1

    move v0, v1

    :goto_0
    const/4 v7, 0x1

    move v3, v1

    const/4 v7, 0x4

    move v4, v3

    :goto_1
    const/4 v7, 0x2

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_3

    const/4 v7, 0x1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x5

    check-cast v5, Lcom/arcai/netcut/JProcess;

    const/4 v7, 0x5

    if-nez v0, :cond_1

    iget-boolean v6, v5, Lcom/arcai/netcut/JProcess;->m_bDeleted:Z

    if-eqz v6, :cond_2

    :cond_1
    invoke-static {v5}, Lcom/arcai/netcut/JProcessList;->KillProcess(Lcom/arcai/netcut/JProcess;)Z

    const/4 v7, 0x5

    add-int/lit8 v4, v4, 0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    const/4 v1, 0x3

    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v4, p1, :cond_4

    return v2

    const/4 v7, 0x7

    :cond_4
    const/4 v7, 0x3

    return v1

    const/4 v4, 0x2
.end method

.method private KillNetCut()V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v1, "netcut"

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->GetProcessArray(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v3, 0x7

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x4

    if-ge v1, v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/JProcess;

    invoke-static {v2}, Lcom/arcai/netcut/JProcessList;->KillProcess(Lcom/arcai/netcut/JProcess;)Z

    const/4 v3, 0x2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    const/4 v1, 0x2

    :cond_0
    nop

    return-void

    const/4 v1, 0x5
.end method

.method private LoadMap2List()V
    .locals 5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v4, 0x4

    const/4 v0, 0x0

    const/4 v4, 0x1

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Myself:I

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Gateways:I

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v4, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeGateways:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    const/4 v4, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Users:I

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v4, 0x6

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v4, 0x7

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nTotalUsers:I

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeGateways:Ljava/util/HashMap;

    const/4 v4, 0x3

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const/4 v4, 0x3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v4, 0x4

    new-instance v0, Ljava/util/ArrayList;

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v4, 0x7

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const/4 v4, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v4, 0x0

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver$5;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JNetCutDriver$5;-><init>(Lcom/arcai/netcut/JNetCutDriver;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    const/4 v4, 0x0

    iget v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Myself:I

    const/4 v4, 0x4

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x5

    check-cast v0, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v4, 0x5

    const/4 v1, 0x1

    const/4 v4, 0x2

    iput-boolean v1, v0, Lcom/arcai/netcut/JNetWorkNode;->m_bNeedHeader:Z

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    iget v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Gateways:I

    const/4 v4, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    const/4 v4, 0x7

    iget v3, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Users:I

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x6

    check-cast v2, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v4, 0x6

    iput-boolean v1, v0, Lcom/arcai/netcut/JNetWorkNode;->m_bNeedHeader:Z

    iput-boolean v1, v2, Lcom/arcai/netcut/JNetWorkNode;->m_bNeedHeader:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v4, 0x4

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v2, Lcom/arcai/netcut/JNetWorkNode;->m_sGroupName:Ljava/lang/String;

    const/4 v4, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    const/4 v4, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver;->GetTotalNetWorkUsers()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/arcai/netcut/JNetWorkNode;->m_sHeaderName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    nop

    return-void

    const/4 v0, 0x4
.end method

.method private NotifyUIDataChange()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver$4;

    const/4 v2, 0x3

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JNetCutDriver$4;-><init>(Lcom/arcai/netcut/JNetCutDriver;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v2, 0x1
.end method

.method private NotifyUIMessage(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x1

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver$3;

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/JNetCutDriver$3;-><init>(Lcom/arcai/netcut/JNetCutDriver;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v2, 0x3

    return-void

    const/4 v2, 0x1
.end method

.method private NotifyUIMessageNoTimeOut(Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x1

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver$1;

    const/4 v2, 0x7

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/JNetCutDriver$1;-><init>(Lcom/arcai/netcut/JNetCutDriver;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v2, 0x3
.end method

.method private OnIdValueMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V
    .locals 4

    const/4 v3, 0x7

    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v1, 0x4

    const/4 v1, 0x0

    const/4 v3, 0x3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x4

    packed-switch v0, :pswitch_data_0

    const-string v0, "ID_VALUE_MESSAGE"

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not understanding INT message type "

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    goto :goto_1

    const/4 v1, 0x1

    :pswitch_0
    const/4 v3, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v3, 0x2

    invoke-virtual {p1}, Lcom/arcai/netcut/JDeviceManager;->OnNoNetCard()Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    move-result-object p1

    const/4 v3, 0x7

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JNetCutDriver;->Sniff(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V

    const/4 v3, 0x6

    goto :goto_1

    const/4 v1, 0x3

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    invoke-virtual {p1}, Lcom/arcai/netcut/JDeviceManager;->ShowDeviceDlg()V

    goto :goto_1

    const/4 v0, 0x7

    :pswitch_1
    const/4 v3, 0x1

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    if-nez p1, :cond_1

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver;->onNoRoot()V

    goto :goto_1

    const/4 v0, 0x0

    :cond_1
    const/4 v3, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver;->onRoot()V

    goto :goto_1

    const/4 v3, 0x1

    :pswitch_2
    const/4 v3, 0x1

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v3, 0x4

    if-nez p1, :cond_2

    const/4 v3, 0x4

    goto :goto_0

    const/4 v2, 0x0

    :cond_2
    move v1, v2

    :goto_0
    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JNetCutDriver;->SetIsProUser(Z)V

    const/4 v3, 0x2

    goto :goto_1

    const/4 v2, 0x2

    :pswitch_3
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->ResetNetworkNodes()V

    const/4 v3, 0x1

    goto :goto_1

    const/4 v0, 0x4

    :pswitch_4
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JGoProSettingManager;->OnMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    goto :goto_1

    const/4 v3, 0x7

    :pswitch_5
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->ResetNetworkNodes()V

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    const-string v0, "Wireless Network Down, Netcut will keep watch network and rescan upon network back"

    const/4 v3, 0x6

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V

    goto :goto_1

    const/4 v2, 0x0

    :pswitch_6
    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver;->SetPid(I)V

    const/4 v3, 0x3

    goto :goto_1

    const/4 v1, 0x7

    :cond_3
    const/4 v3, 0x3

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    if-ne p1, v2, :cond_4

    move v1, v2

    move v1, v2

    :cond_4
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver$6;

    invoke-direct {v0, p0, v1}, Lcom/arcai/netcut/JNetCutDriver$6;-><init>(Lcom/arcai/netcut/JNetCutDriver;Z)V

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1
    :pswitch_7
    nop

    return-void

    const/4 v1, 0x6

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_7
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private OnListNodeUpdate(Ljava/util/ArrayList;Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v2, 0x1

    invoke-direct {v0, p2}, Lcom/arcai/netcut/JNetWorkNode;-><init>(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v2, 0x7

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p2

    const/4 v1, -0x1

    const/4 v2, 0x6

    if-ne p2, v1, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x5

    goto :goto_0

    const/4 v2, 0x6

    :cond_0
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x2

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode;

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetWorkNode;->CopyObject(Lcom/arcai/netcut/JNetWorkNode;)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x3
.end method

.method private OnNewNodeUpdate(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 5

    const/4 v4, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isMyself()Z

    move-result v0

    const/4 v4, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/arcai/netcut/JNetWorkNode;

    invoke-direct {v0, p1}, Lcom/arcai/netcut/JNetWorkNode;-><init>(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v4, 0x0

    const-string v2, "This Device:"

    const/4 v4, 0x5

    invoke-virtual {v0, v2}, Lcom/arcai/netcut/JNetWorkNode;->SetGroupName(Ljava/lang/String;)V

    const/4 v4, 0x3

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    const/4 v4, 0x0

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v4, 0x6

    if-eqz v2, :cond_0

    invoke-virtual {v2, v0}, Lcom/arcai/netcut/JNetWorkNode;->CopyObject(Lcom/arcai/netcut/JNetWorkNode;)V

    goto :goto_0

    const/4 v3, 0x6

    :cond_0
    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    const/4 v4, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    const/4 v4, 0x4

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v1

    goto :goto_1

    const/4 v1, 0x0

    :cond_1
    const/4 v0, 0x1

    :goto_1
    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isGateway()Z

    move-result v2

    const/4 v4, 0x6

    if-eqz v2, :cond_3

    const/4 v4, 0x5

    new-instance v0, Lcom/arcai/netcut/JNetWorkNode;

    invoke-direct {v0, p1}, Lcom/arcai/netcut/JNetWorkNode;-><init>(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v4, 0x2

    const-string v2, "Gateways:"

    const/4 v4, 0x5

    invoke-virtual {v0, v2}, Lcom/arcai/netcut/JNetWorkNode;->SetGroupName(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeGateways:Ljava/util/HashMap;

    const/4 v4, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x0

    check-cast v2, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v4, 0x6

    if-eqz v2, :cond_2

    const/4 v4, 0x5

    invoke-virtual {v2, v0}, Lcom/arcai/netcut/JNetWorkNode;->CopyObject(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v4, 0x3

    goto :goto_2

    const/4 v0, 0x4

    :cond_2
    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeGateways:Ljava/util/HashMap;

    const/4 v4, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2
    const/4 v4, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v4, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x3

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x5

    move v0, v1

    :cond_3
    if-eqz v0, :cond_6

    const/4 v4, 0x1

    new-instance v0, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v4, 0x6

    invoke-direct {v0, p1}, Lcom/arcai/netcut/JNetWorkNode;-><init>(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v4, 0x3

    const-string p1, "Other Network Users"

    const/4 v4, 0x5

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetWorkNode;->SetGroupName(Ljava/lang/String;)V

    const/4 v4, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v4, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x5

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v4, 0x1

    if-eqz p1, :cond_4

    const/4 v4, 0x2

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetWorkNode;->CopyObject(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v4, 0x1

    goto :goto_3

    const/4 v1, 0x1

    :cond_4
    const/4 v4, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x3

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeBrandGroupUsers:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getBrand()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;

    if-nez v0, :cond_5

    const/4 v4, 0x4

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getBrand()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    invoke-direct {v0, p0, v1}, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;-><init>(Lcom/arcai/netcut/JNetCutDriver;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeBrandGroupUsers:Ljava/util/HashMap;

    const/4 v4, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getBrand()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;->AddNodes(Lcom/arcai/netcut/JNetWorkNode;)V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeGateways:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    const/4 v4, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    const/4 v4, 0x3

    return-void

    const/4 v4, 0x7
.end method

.method private OnNodeSceduleUpdate2(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    iget-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacStr:Ljava/lang/String;

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Lcom/arcai/netcut/JNetWorkNode;

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v0, 0x3

    :cond_0
    const/4 v2, 0x3

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetWorkNode;->SetSchedule(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V

    nop

    return-void

    const/4 v1, 0x0
.end method

.method private OnNullMessage()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x2

    const-string v1, "Err: System memory low, please free some of your app and try"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->OnStatus(Ljava/lang/String;)V

    nop

    return-void

    const/4 v1, 0x2
.end method

.method private ResetNetworkNodes()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver$2;

    const/4 v2, 0x1

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JNetCutDriver$2;-><init>(Lcom/arcai/netcut/JNetCutDriver;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    const/4 v1, 0x6
.end method

.method private declared-synchronized SetLastScanTime()V
    .locals 3

    const/4 v2, 0x7

    monitor-enter p0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x5

    iput-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nLastScanTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    nop

    return-void

    const/4 v1, 0x0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized SetLastScanTime(J)V
    .locals 1

    const/4 v0, 0x0

    monitor-enter p0

    :try_start_0
    iput-wide p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nLastScanTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x6

    monitor-exit p0

    nop

    return-void

    const/4 v0, 0x4

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private SetPid(I)V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nNetcutPid:I

    const/4 v3, 0x6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver;->SetLastScanTime(J)V

    monitor-exit v0

    return-void

    const/4 v3, 0x6

    :catchall_0
    move-exception p1

    const/4 v3, 0x5

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x7

    throw p1
.end method

.method private SetSocketConnected(Z)V
    .locals 2

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    const/4 v1, 0x1

    monitor-enter v0

    :try_start_0
    const/4 v1, 0x2

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bConnected:Z

    iget-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bConnected:Z

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    invoke-virtual {p1}, Lcom/arcai/netcut/JDeviceManager;->Start()V

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->ResetNetworkNodes()V

    :goto_0
    monitor-exit v0

    nop

    return-void

    const/4 v0, 0x4

    :catchall_0
    move-exception p1

    const/4 v1, 0x6

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private StartClientNet()V
    .locals 2

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver$ClientSocketThread;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver$ClientSocketThread;-><init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method private StartNetCut()V
    .locals 5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v4, 0x1

    const-string v1, "netcut"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v4, 0x6

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v4, 0x3

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v4, 0x2

    if-nez v1, :cond_0

    const/4 v4, 0x5

    const/16 v1, 0x3e8

    invoke-static {v1}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_0

    const/4 v4, 0x3

    :cond_0
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v4, 0x6

    const-string v2, "netcut.log"

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    const-string v3, " "

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    const-string v3, " 2>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x2

    const-string v3, "chmod 755 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    const-string v0, "\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x5

    const/4 v3, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x1

    invoke-static {v0, v3, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(Ljava/lang/String;ZI)Z

    const/4 v0, 0x3

    const/4 v0, 0x0

    const/4 v4, 0x3

    invoke-static {v3, v1, v0}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v0, v1, v0}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    :cond_1
    const/16 v2, 0x1388

    const/4 v4, 0x2

    invoke-static {v2}, Lcom/arcai/netcut/tools;->Sleep(I)V

    const/4 v4, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->isSocketConnected()Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_2

    const/4 v4, 0x5

    invoke-static {v0, v1, v0}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    :cond_2
    const/16 v0, 0x12c

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    const/4 v4, 0x2

    return-void

    const/4 v1, 0x5
.end method

.method private StartNetCutThreadRun()V
    .locals 3

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->StartClientNet()V

    const/4 v2, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->StartNetCut()V

    :cond_0
    :goto_0
    const/4 v2, 0x5

    const/16 v0, 0x1388

    const/4 v2, 0x0

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->GetPid()I

    move-result v0

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->isSocketConnected()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const/4 v2, 0x3

    goto :goto_1

    const/4 v2, 0x5

    :cond_1
    const/4 v2, 0x6

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->SetPid(I)V

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->StartNetCut()V

    const/4 v2, 0x2

    goto :goto_0

    const/4 v0, 0x2

    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->StartNetCut()V

    const/4 v2, 0x4

    goto :goto_0

    const/4 v2, 0x6
.end method

.method private ThreadUIRun()V
    .locals 6

    const/4 v5, 0x4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :catch_0
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    const/4 v5, 0x0

    const-wide/16 v2, 0x32

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v1, v2, v3, v4}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v1

    const/4 v5, 0x2

    check-cast v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    if-eqz v1, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    const/4 v0, 0x0

    :cond_0
    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->HandleIPCBatch2(Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x3

    goto :goto_0

    const/4 v2, 0x5
.end method

.method static synthetic access$000(Lcom/arcai/netcut/JNetCutDriver;)Lcom/arcai/netcut/UI/MainActivity2;
    .locals 1

    const/4 v0, 0x0

    iget-object p0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x7

    return-object p0

    const/4 v0, 0x2
.end method

.method static synthetic access$100(Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->initNodes()V

    const/4 v0, 0x6

    return-void

    const/4 v0, 0x2
.end method

.method static synthetic access$200(Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->LoadMap2List()V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method static synthetic access$300(Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->StartNetCutThreadRun()V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method static synthetic access$400(Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->ThreadUIRun()V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method static synthetic access$500(Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    const/4 v0, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->InitThreadRun()V

    const/4 v0, 0x6

    return-void

    const/4 v0, 0x4
.end method

.method private extractNetcut()V
    .locals 9

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v1, "netcut"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v8, 0x6

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x1

    const-string v1, "netcut"

    const/4 v8, 0x2

    const-string v2, "netcut.part"

    new-instance v3, Ljava/io/File;

    const/4 v8, 0x3

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    const/4 v4, 0x6

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v5, 0x1

    if-nez v3, :cond_0

    const/4 v8, 0x5

    goto :goto_0

    const/4 v7, 0x7

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x4

    const-string v6, "chmod 755 "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x7

    const-string v6, "\n"

    const/4 v8, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x6

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v8, 0x1

    invoke-static {v4, v3, v5}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v8, 0x5

    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v8, 0x6

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x2

    const-string v0, " -v"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Lcom/arcai/netcut/tools;->execCmd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x2

    const-string v3, "[^\\d]"

    const/4 v8, 0x2

    const-string v6, ""

    const/4 v8, 0x4

    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    const/4 v8, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v8, 0x0

    if-eqz v3, :cond_1

    goto :goto_0

    const/4 v6, 0x2

    :cond_1
    const-string v3, "[0-9]+"

    const/4 v8, 0x3

    invoke-virtual {v0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    const/4 v8, 0x1

    if-eqz v3, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v3, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v3}, Lcom/arcai/netcut/UI/MainActivity2;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const/4 v8, 0x2

    const v6, 0x7f080007

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v8, 0x3

    if-ge v0, v3, :cond_2

    const/4 v8, 0x7

    goto :goto_0

    const/4 v1, 0x1

    :cond_2
    const/4 v8, 0x1

    move v5, v4

    move v5, v4

    :catch_0
    :goto_0
    const/4 v8, 0x5

    if-nez v5, :cond_3

    nop

    return-void

    const/4 v8, 0x0

    :cond_3
    const/4 v8, 0x2

    invoke-static {}, Lcom/arcai/netcut/tools;->CpuInfo2()Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    const/4 v8, 0x7

    invoke-static {}, Lcom/arcai/netcut/tools;->IsBeyondPlatForm16()Z

    move-result v5

    const/4 v8, 0x2

    if-nez v5, :cond_4

    const/4 v8, 0x7

    const-string v3, "_15"

    :cond_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x2

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x3

    const-string v0, "_netcut"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x0

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x5

    iget-object v3, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v3}, Lcom/arcai/netcut/UI/MainActivity2;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const/4 v8, 0x4

    const-string v5, "raw"

    const/4 v8, 0x4

    iget-object v6, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v6}, Lcom/arcai/netcut/UI/MainActivity2;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v0, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    const/4 v8, 0x6

    if-nez v3, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x4

    const-string v3, "http://www.arcai.com/netCut/upgrade/android_netcut/"

    const/4 v8, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x0

    const-string v0, ".exe"

    const/4 v8, 0x0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_5
    :goto_1
    const/4 v8, 0x5

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v8, 0x6

    invoke-static {v2}, Lcom/arcai/netcut/tools;->isWifiConnected(Landroid/content/Context;)Z

    move-result v2

    const/4 v8, 0x6

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/tools;->DownLoadFile(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivity2;)Z

    move-result v2

    const/4 v8, 0x0

    if-eqz v2, :cond_5

    return-void

    const/4 v7, 0x1

    :cond_6
    const/4 v8, 0x6

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v3, "Needs WIFI to download lack components for your device"

    invoke-virtual {v2, v3}, Lcom/arcai/netcut/UI/MainActivity2;->OnMessages(Ljava/lang/String;)V

    const/4 v8, 0x1

    const/16 v2, 0x1770

    invoke-static {v2}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_1

    const/4 v3, 0x3

    :cond_7
    const/4 v8, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v8, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v8, 0x4

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0

    const/4 v8, 0x6

    const/4 v3, 0x0

    const/4 v8, 0x2

    const/16 v5, 0x400

    const/4 v8, 0x0

    new-array v5, v5, [B

    :try_start_1
    iget-object v6, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v7, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v8, 0x4

    invoke-virtual {v6, v2, v4}, Lcom/arcai/netcut/UI/MainActivity2;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v6
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    const/4 v8, 0x3

    invoke-virtual {v0, v5}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v8, 0x2

    if-lez v3, :cond_8

    invoke-virtual {v6, v5, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v8, 0x1

    goto :goto_2

    const/4 v0, 0x6

    :catch_1
    move-object v6, v3

    move-object v6, v3

    :catch_2
    :cond_8
    if-eqz v6, :cond_9

    :try_start_3
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :cond_9
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-static {v2, v1, v0}, Lcom/arcai/netcut/tools;->MoveFiles(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivity2;)V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method private declared-synchronized getLastScanTime()J
    .locals 3

    monitor-enter p0

    :try_start_0
    const/4 v2, 0x2

    iget-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nLastScanTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    monitor-exit p0

    return-wide v0

    const/4 v2, 0x3

    :catchall_0
    move-exception v0

    const/4 v2, 0x4

    monitor-exit p0

    throw v0
.end method

.method private initNodes()V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeGateways:Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeBrandGroupUsers:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    nop

    return-void

    const/4 v1, 0x0
.end method

.method private isSocketConnected()Z
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const/4 v2, 0x1

    iget-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bConnected:Z

    monitor-exit v0

    const/4 v2, 0x2

    return v1

    const/4 v2, 0x1

    :catchall_0
    move-exception v1

    const/4 v2, 0x3

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public ActionOnNode(ILcom/arcai/netcut/JNetWorkNode;)V
    .locals 3

    const/4 v2, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    sparse-switch p1, :sswitch_data_0

    const/4 v2, 0x3

    goto :goto_0

    const/4 v1, 0x4

    :sswitch_0
    const/4 v2, 0x5

    invoke-virtual {p0, p2, v1}, Lcom/arcai/netcut/JNetCutDriver;->Gate(Lcom/arcai/netcut/JNetWorkNode;Z)V

    const/4 v2, 0x3

    goto :goto_0

    const/4 v1, 0x7

    :sswitch_1
    const/4 v2, 0x0

    invoke-virtual {p0, p2, v1}, Lcom/arcai/netcut/JNetCutDriver;->Cut(Lcom/arcai/netcut/JNetWorkNode;Z)V

    const/4 v2, 0x7

    goto :goto_0

    const/4 v0, 0x4

    :sswitch_2
    invoke-virtual {p0, p2, v0}, Lcom/arcai/netcut/JNetCutDriver;->Gate(Lcom/arcai/netcut/JNetWorkNode;Z)V

    const/4 v2, 0x2

    goto :goto_0

    const/4 v2, 0x0

    :sswitch_3
    const/4 v2, 0x3

    invoke-virtual {p0, p2, v0}, Lcom/arcai/netcut/JNetCutDriver;->Cut(Lcom/arcai/netcut/JNetWorkNode;Z)V

    :goto_0
    nop

    return-void

    const/4 v2, 0x3

    :sswitch_data_0
    .sparse-switch
        0x7f070011 -> :sswitch_3
        0x7f070012 -> :sswitch_2
        0x7f07001d -> :sswitch_1
        0x7f07001e -> :sswitch_0
    .end sparse-switch
.end method

.method public ActionOnPosition(II)V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x3

    if-lt p2, v0, :cond_0

    nop

    return-void

    const/4 v0, 0x0

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    const/4 v1, 0x6

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    const/4 v1, 0x6

    check-cast p2, Lcom/arcai/netcut/JNetWorkNode;

    invoke-virtual {p0, p1, p2}, Lcom/arcai/netcut/JNetCutDriver;->ActionOnNode(ILcom/arcai/netcut/JNetWorkNode;)V

    const/4 v1, 0x6

    return-void

    const/4 v0, 0x3
.end method

.method public ClientSocketThreadRun()V
    .locals 4

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v0, 0x5

    :cond_0
    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v1, "Connecting Netcut service"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->OnStatus(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->SetSocketConnected(Z)V

    const/4 v3, 0x7

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->SetPid(I)V

    :goto_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v3, 0x7

    if-nez v0, :cond_1

    :try_start_0
    new-instance v0, Ljava/net/Socket;

    const-string v1, "127.0.0.1"

    const/16 v2, 0x120f

    const/4 v3, 0x6

    invoke-direct {v0, v1, v2}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    const/4 v0, 0x4

    :catch_0
    move-exception v0

    const/4 v3, 0x4

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v3, 0x2

    const/4 v0, 0x0

    const/4 v3, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v3, 0x1

    const/16 v0, 0x32

    const/4 v3, 0x0

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_0

    const/4 v2, 0x7

    :cond_1
    const/4 v3, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v1, "Connected Netcut service"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->OnStatus(Ljava/lang/String;)V

    const/4 v3, 0x2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->SetSocketConnected(Z)V

    const/4 v3, 0x4

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;

    const/4 v3, 0x6

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;-><init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V

    const/4 v3, 0x5

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v3, 0x5

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver$SocketWriterThread;

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver$SocketWriterThread;-><init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V

    const/4 v3, 0x3

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    nop

    return-void

    const/4 v2, 0x2
.end method

.method public Cut(Lcom/arcai/netcut/JNetWorkNode;Z)V
    .locals 3

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const/4 v2, 0x6

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->OnNullMessage()V

    const/4 v2, 0x7

    return-void

    const/4 v2, 0x6

    :cond_0
    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getMacBuf()[B

    move-result-object p1

    const/4 v2, 0x4

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1, p2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->SetValue([BIZ)V

    const/4 v2, 0x3

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public ExecActions(I)V
    .locals 5

    sparse-switch p1, :sswitch_data_0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    const/4 v4, 0x0

    goto :goto_0

    const/4 v4, 0x3

    :sswitch_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    :goto_0
    const/4 v0, 0x0

    const/4 v4, 0x1

    move v1, v0

    :goto_1
    const/4 v4, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x4

    if-ge v0, v2, :cond_1

    const/4 v4, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x3

    check-cast v2, Lcom/arcai/netcut/JNetWorkNode;

    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode;->isSelected()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    const/4 v4, 0x1

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x5

    invoke-virtual {p0, p1, v2}, Lcom/arcai/netcut/JNetCutDriver;->ActionOnNode(ILcom/arcai/netcut/JNetWorkNode;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    const/4 v0, 0x1

    :cond_1
    const/4 v4, 0x5

    if-nez v1, :cond_2

    const/4 v4, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const v1, 0x7f0d0001

    const/4 v4, 0x6

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivity2;->OnMessages(Ljava/lang/String;)V

    :cond_2
    return-void

    const/4 v4, 0x5

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f070011 -> :sswitch_0
        0x7f070012 -> :sswitch_0
        0x7f07001d -> :sswitch_0
        0x7f07001e -> :sswitch_0
    .end sparse-switch
.end method

.method public ExecMainAction(II)V
    .locals 3

    const/4 v0, 0x2

    if-ne v0, p1, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->initNodes()V

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->LoadMap2List()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/arcai/netcut/JNetCutDriver;->SetLastScanTime(J)V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->OnDataChanged()V

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/4 v2, 0x0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v2, 0x5

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x2

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->OnNullMessage()V

    return-void

    const/4 v1, 0x6

    :cond_1
    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    iput p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v2, 0x7
.end method

.method public Finish()V
    .locals 1

    const/4 v0, 0x7

    return-void

    const/4 v0, 0x0
.end method

.method public Gate(Lcom/arcai/netcut/JNetWorkNode;Z)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;

    const/4 v2, 0x5

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->OnNullMessage()V

    return-void

    const/4 v0, 0x4

    :cond_0
    const/4 v2, 0x4

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getMacBuf()[B

    move-result-object p1

    const/4 v2, 0x6

    const/4 v1, 0x2

    const/4 v2, 0x2

    invoke-virtual {v0, p1, v1, p2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->SetValue([BIZ)V

    const/4 v2, 0x1

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public GetIsPro()Z
    .locals 3

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const/4 v2, 0x2

    iget-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsProUser:Z

    monitor-exit v0

    return v1

    const/4 v1, 0x2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public GetIsRoot()Z
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    const/4 v2, 0x2

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsRoot:Z

    const/4 v2, 0x4

    monitor-exit v0

    const/4 v2, 0x0

    return v1

    const/4 v2, 0x6

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x4

    throw v1
.end method

.method public GetTotalNetWorkUsers()I
    .locals 2

    const/4 v1, 0x4

    iget v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nTotalUsers:I

    return v0

    const/4 v0, 0x3
.end method

.method public IsNeedHeader(I)Z
    .locals 2

    iget v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Myself:I

    const/4 v1, 0x4

    if-eq v0, p1, :cond_1

    iget v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Gateways:I

    if-eq p1, v0, :cond_1

    iget v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nHeadPosition_Users:I

    const/4 v1, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    const/4 v1, 0x6

    :cond_0
    const/4 p1, 0x5

    const/4 p1, 0x0

    return p1

    const/4 v0, 0x2

    :cond_1
    :goto_0
    const/4 p1, 0x4

    const/4 p1, 0x1

    const/4 v1, 0x7

    return p1

    const/4 v0, 0x7
.end method

.method public IsSuEnabled()Z
    .locals 4

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v3, 0x4

    const-string v1, "netcut"

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chmod 755"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    const/4 v1, 0x1

    const/4 v3, 0x7

    const/4 v2, 0x5

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(Ljava/lang/String;ZI)Z

    move-result v0

    const/4 v3, 0x2

    return v0

    const/4 v1, 0x2
.end method

.method public NodeName(Lcom/arcai/netcut/JNetWorkNode;Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x6

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;-><init>()V

    iget-object p1, p1, Lcom/arcai/netcut/JNetWorkNode;->m_sMacBuf:[B

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sMacBuf:[B

    const/4 v1, 0x3

    iput-object p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sHostname:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public Schedule(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 1

    iget-object p1, p1, Lcom/arcai/netcut/JNetWorkNode;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v0, 0x5

    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public SetContext(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 3

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    new-instance p1, Lcom/arcai/netcut/JUpdater;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-direct {p1, v0}, Lcom/arcai/netcut/JUpdater;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->Updater:Lcom/arcai/netcut/JUpdater;

    const-wide/16 v0, 0x0

    const-wide/16 v0, 0x0

    const/4 v2, 0x4

    iput-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nLastScanTime:J

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x7

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JDeviceManager;->SetMainContext(Lcom/arcai/netcut/UI/MainActivity2;)V

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x0

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JGoProSettingManager;->SetMainContext(Lcom/arcai/netcut/UI/MainActivity2;)V

    const/4 v2, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x1

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JActionManager;->SetMainContext(Lcom/arcai/netcut/UI/MainActivity2;)V

    nop

    return-void

    const/4 v2, 0x5
.end method

.method public SetIsProUser(Z)V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsProUser:Z

    monitor-exit v0

    nop

    return-void

    const/4 v0, 0x1

    :catchall_0
    move-exception p1

    const/4 v1, 0x6

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public SetIsRoot(Z)V
    .locals 2

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_lock:Ljava/lang/Object;

    const/4 v1, 0x6

    monitor-enter v0

    :try_start_0
    iput-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsRoot:Z

    monitor-exit v0

    nop

    return-void

    const/4 v0, 0x2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x7

    throw p1
.end method

.method public Sniff(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->ResetNetworkNodes()V

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->GetSniffRequest()Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;

    move-result-object p1

    const/4 v0, 0x7

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->OnNullMessage()V

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x2

    :cond_0
    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public SocketReaderThreadRun()V
    .locals 4

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->ResetNetworkNodes()V

    :try_start_0
    new-instance v0, Ljava/io/DataInputStream;

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :goto_0
    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/4 v3, 0x1

    invoke-virtual {v1, v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessage(Ljava/io/DataInputStream;)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v3, 0x2

    if-nez v1, :cond_0

    goto :goto_1

    const/4 v1, 0x5

    :cond_0
    :try_start_1
    const/4 v3, 0x1

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    const/4 v3, 0x2

    invoke-interface {v2, v1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    const/4 v3, 0x2

    :catch_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v3, 0x0

    goto :goto_0

    const/4 v0, 0x5

    :catch_1
    move-exception v0

    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    goto :goto_1

    const/4 v0, 0x5

    :catch_2
    move-exception v0

    const/4 v3, 0x1

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_1
    const/4 v3, 0x4

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->StartClientNet()V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public SocketReaderThreadRun2()V
    .locals 19

    move-object/from16 v1, p0

    :try_start_0
    new-instance v2, Ljava/io/DataInputStream;

    iget-object v3, v1, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :goto_0
    invoke-static {v2}, Lcom/arcai/netcut/tools;->ReadLittleInt(Ljava/io/DataInputStream;)I

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v3

    const/16 v4, 0x7e

    if-le v3, v4, :cond_0

    move v3, v4

    :cond_0
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v6

    const/16 v7, 0x20

    if-le v6, v7, :cond_1

    move v6, v7

    move v6, v7

    :cond_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v8

    if-le v8, v7, :cond_2

    move v8, v7

    move v8, v7

    :cond_2
    new-array v15, v4, [B

    new-array v9, v7, [B

    new-array v10, v7, [B

    const/4 v11, 0x1

    const/4 v11, 0x0

    invoke-virtual {v2, v15, v11, v4}, Ljava/io/DataInputStream;->read([BII)I

    new-instance v12, Ljava/lang/String;

    invoke-direct {v12, v15, v11, v3}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v2, v9, v11, v7}, Ljava/io/DataInputStream;->read([BII)I

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v9, v11, v6}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v2, v10, v11, v7}, Ljava/io/DataInputStream;->read([BII)I

    new-instance v9, Ljava/lang/String;

    invoke-direct {v9, v10, v11, v8}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    const/4 v6, 0x1

    if-ne v4, v6, :cond_3

    move v13, v6

    move v13, v6

    goto :goto_1

    const/4 v6, 0x4

    :cond_3
    move v13, v11

    :goto_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    if-ne v4, v6, :cond_4

    move v14, v6

    goto :goto_2

    const/4 v7, 0x3

    :cond_4
    move v14, v11

    :goto_2
    const/4 v4, 0x6

    new-array v10, v4, [B

    invoke-virtual {v2, v10, v11, v4}, Ljava/io/DataInputStream;->read([BII)I

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    if-ne v4, v6, :cond_5

    move/from16 v16, v6

    move/from16 v16, v6

    goto :goto_3

    const/4 v11, 0x6

    :cond_5
    move/from16 v16, v11

    :goto_3
    const/16 v4, 0x13

    new-array v7, v4, [B

    invoke-virtual {v2, v7, v11, v4}, Ljava/io/DataInputStream;->read([BII)I

    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v7}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    if-ne v4, v6, :cond_6

    move/from16 v17, v6

    goto :goto_4

    const/4 v3, 0x7

    :cond_6
    move/from16 v17, v11

    :goto_4
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    if-ne v4, v6, :cond_7

    move/from16 v18, v6

    move/from16 v18, v6

    goto :goto_5

    const/4 v3, 0x3

    :cond_7
    move/from16 v18, v11

    move/from16 v18, v11

    :goto_5
    new-instance v11, Lcom/arcai/netcut/JNetWorkNode;

    move-object v4, v11

    move-object v6, v8

    move-object v7, v12

    move-object v7, v12

    move-object v8, v3

    move-object v8, v3

    move-object v3, v11

    move v11, v13

    move v11, v13

    move/from16 v12, v16

    move/from16 v12, v16

    move v13, v14

    move v13, v14

    move/from16 v14, v17

    move/from16 v14, v17

    move-object/from16 v16, v15

    move-object/from16 v16, v15

    move/from16 v15, v18

    invoke-direct/range {v4 .. v16}, Lcom/arcai/netcut/JNetWorkNode;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BZZZZZ[B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v4, v1, Lcom/arcai/netcut/JNetCutDriver;->m_MessageQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v4, v3}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    const/4 v3, 0x2

    :catch_0
    move-exception v0

    move-object v3, v0

    move-object v3, v0

    :try_start_2
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_0

    const/4 v1, 0x6

    :catch_1
    invoke-direct/range {p0 .. p0}, Lcom/arcai/netcut/JNetCutDriver;->StartClientNet()V

    nop

    return-void

    const/4 v13, 0x2
.end method

.method public SocketWriterThreadRun()V
    .locals 6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v5, 0x7

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v5, 0x0

    :cond_0
    const/4 v5, 0x0

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/DataOutputStream;

    const/4 v5, 0x6

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v5, 0x1

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    const/4 v5, 0x7

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3

    :goto_0
    :try_start_1
    const/4 v5, 0x3

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x2

    check-cast v2, Ljava/nio/ByteBuffer;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_3

    :try_start_2
    const/4 v5, 0x5

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    const/4 v5, 0x1

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    const/4 v5, 0x3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    const/4 v5, 0x3

    invoke-virtual {v1, v0, v3, v4}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, v2

    move-object v0, v2

    goto :goto_0

    const/4 v4, 0x1

    :catch_0
    move-object v0, v2

    goto :goto_1

    const/4 v4, 0x0

    :catch_1
    move-exception v0

    move-object v1, v0

    move-object v1, v0

    move-object v0, v2

    const/4 v5, 0x1

    goto :goto_2

    const/4 v0, 0x0

    :catch_2
    move-exception v1

    :try_start_3
    const/4 v5, 0x5

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_3

    const/4 v5, 0x1

    goto :goto_3

    const/4 v2, 0x0

    :catch_3
    :goto_1
    const/4 v5, 0x3

    if-eqz v0, :cond_1

    :try_start_4
    const/4 v5, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_6

    const/4 v5, 0x6

    goto :goto_3

    const/4 v5, 0x0

    :catch_4
    move-exception v1

    :goto_2
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    if-eqz v0, :cond_1

    :try_start_5
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_3

    const/4 v4, 0x7

    :catch_5
    move-exception v0

    const/4 v5, 0x7

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :catch_6
    :cond_1
    :goto_3
    nop

    return-void

    const/4 v0, 0x2
.end method

.method public SocketWriterThreadRun2()V
    .locals 6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v5, 0x5

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v3, 0x0

    :cond_0
    const/4 v0, 0x7

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    invoke-virtual {v1}, Lcom/arcai/netcut/JActionManager;->Init()V

    const/4 v5, 0x7

    new-instance v1, Ljava/io/DataOutputStream;

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_SocketClient:Ljava/net/Socket;

    const/4 v5, 0x6

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    const/4 v5, 0x5

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3

    :goto_0
    :try_start_1
    const/4 v5, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x2

    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_3

    :try_start_2
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    invoke-virtual {v0, v2}, Lcom/arcai/netcut/JActionManager;->IsPassMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    const/4 v5, 0x4

    invoke-virtual {v2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->WriteBuffer()Z

    iget-object v0, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    const/4 v5, 0x5

    iget-object v3, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    iget-object v4, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {v1, v0, v3, v4}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_1
    move-object v0, v2

    move-object v0, v2

    const/4 v5, 0x5

    goto :goto_0

    const/4 v5, 0x2

    :catch_0
    move-object v0, v2

    const/4 v5, 0x0

    goto :goto_1

    const/4 v2, 0x2

    :catch_1
    move-exception v0

    const/4 v5, 0x5

    goto :goto_2

    const/4 v0, 0x5

    :catch_2
    move-exception v1

    :try_start_3
    const/4 v5, 0x5

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    const/4 v5, 0x6

    :catch_3
    :goto_1
    const/4 v5, 0x0

    if-eqz v0, :cond_2

    :try_start_4
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_6

    goto :goto_3

    const/4 v3, 0x0

    :catch_4
    move-exception v1

    move-object v2, v0

    move-object v2, v0

    move-object v0, v1

    :goto_2
    const/4 v5, 0x2

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    if-eqz v2, :cond_2

    :try_start_5
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    const/4 v5, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JActionManager;->Init()V

    const/4 v5, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, v2}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_5

    const/4 v5, 0x1

    goto :goto_3

    const/4 v3, 0x1

    :catch_5
    move-exception v0

    const/4 v5, 0x7

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :catch_6
    :cond_2
    :goto_3
    nop

    return-void

    const/4 v4, 0x6
.end method

.method public declared-synchronized errorLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const/4 v4, 0x2

    monitor-enter p0

    :try_start_0
    const/4 v4, 0x4

    new-instance v0, Ljava/io/File;

    const/4 v4, 0x3

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NetCutDriver-debug-error.log"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x3

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver;->getSettings()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "PREF_DEBUG_ERROR_LOGGING"

    const/4 v4, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x4

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v0, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    const/4 v4, 0x1

    new-instance v0, Ljava/io/BufferedWriter;

    const/4 v4, 0x1

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const/4 v4, 0x3

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    const/4 v4, 0x3

    :catch_0
    move-exception v0

    :try_start_2
    const/4 v4, 0x1

    const-string v1, "JNetCutDriver"

    const/4 v4, 0x7

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x7

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v4, 0x0

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    nop

    return-void

    const/4 v1, 0x7

    :catchall_0
    move-exception p1

    const/4 v4, 0x6

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized errorLogging(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 6

    monitor-enter p0

    :try_start_0
    const/4 v5, 0x1

    const-string v0, "Unknown error."

    const-string v1, "Unknown trace."

    new-instance v2, Ljava/io/File;

    const/4 v5, 0x5

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const/4 v5, 0x5

    invoke-virtual {v3}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    const-string v4, "NetCutDriver-debug-error.log"

    const/4 v5, 0x3

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x6

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v5, 0x2

    if-nez v1, :cond_0

    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x7

    goto :goto_0

    const/4 v5, 0x1

    :cond_0
    const/4 v5, 0x4

    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    const/4 v5, 0x4

    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    const/4 v5, 0x6

    new-instance v1, Ljava/io/StringWriter;

    const/4 v5, 0x7

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v3, Ljava/io/PrintWriter;

    const/4 v5, 0x2

    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p2, v3}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    const/4 v5, 0x0

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x1

    iget-object p2, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver;->getSettings()Landroid/content/SharedPreferences;

    move-result-object p2

    const/4 v5, 0x2

    const-string v3, "PREF_DEBUG_ERROR_LOGGING"

    const/4 v4, 0x6

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-interface {p2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v5, 0x2

    const/4 v3, 0x1

    if-ne p2, v3, :cond_2

    :try_start_1
    new-instance p2, Ljava/io/FileWriter;

    invoke-direct {p2, v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    new-instance v2, Ljava/io/BufferedWriter;

    invoke-direct {v2, p2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    const/4 v5, 0x1

    invoke-virtual {v2, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    const/4 v3, 0x1

    :catch_0
    move-exception p2

    :try_start_2
    const/4 v5, 0x3

    const-string v2, "JNetCutDriver"

    const/4 v5, 0x0

    invoke-virtual {p2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->setLastError(Ljava/lang/String;)V

    const/4 v5, 0x5

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x2

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v5, 0x5

    monitor-exit p0

    nop

    return-void

    const/4 v2, 0x2

    :catchall_0
    move-exception p1

    monitor-exit p0

    const/4 v5, 0x0

    throw p1
.end method

.method public extractBinary(ILjava/lang/String;ZI)V
    .locals 6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v0, p2}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v5, 0x5

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x6

    new-instance v1, Ljava/io/File;

    const/4 v5, 0x1

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v5, 0x4

    const/4 v2, 0x1

    const/4 v5, 0x7

    const/4 v3, 0x0

    const/4 v5, 0x7

    if-nez v1, :cond_0

    :catch_0
    :goto_0
    const/4 v5, 0x6

    move p3, v2

    goto :goto_1

    const/4 v3, 0x0

    :cond_0
    const/4 v5, 0x5

    if-eqz p3, :cond_1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x7

    const-string v1, "chmod 755 "

    const/4 v5, 0x2

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    const/4 v5, 0x0

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v5, 0x1

    invoke-static {v3, p3, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    new-instance p3, Ljava/lang/StringBuilder;

    const/4 v5, 0x6

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -v"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :try_start_0
    const/4 v5, 0x4

    invoke-static {p3}, Lcom/arcai/netcut/tools;->execCmd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v5, 0x0

    const-string v1, "[^\\d]"

    const/4 v5, 0x5

    const-string v4, ""

    const/4 v5, 0x7

    invoke-virtual {p3, v1, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-ge p3, p4, :cond_1

    goto :goto_0

    const/4 v1, 0x7

    :cond_1
    move p3, v3

    :goto_1
    if-nez p3, :cond_2

    return-void

    const/4 v0, 0x3

    :cond_2
    new-instance p3, Lcom/arcai/netcut/JProcessList;

    invoke-direct {p3}, Lcom/arcai/netcut/JProcessList;-><init>()V

    const/4 v5, 0x3

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->GetProcess(Ljava/lang/String;)I

    move-result p3

    const/4 v5, 0x4

    if-lez p3, :cond_3

    invoke-static {p3}, Lcom/arcai/netcut/JProcessList;->KillProcess(I)Z

    :cond_3
    const/4 v5, 0x2

    iget-object p3, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {p3}, Lcom/arcai/netcut/UI/MainActivity2;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const/4 v5, 0x0

    invoke-virtual {p3, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    const/4 p3, 0x0

    const/4 p3, 0x0

    const/4 v5, 0x6

    const/16 p4, 0x400

    const/4 v5, 0x7

    new-array p4, p4, [B

    :try_start_1
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v5, 0x5

    invoke-virtual {v0, p2, v3}, Lcom/arcai/netcut/UI/MainActivity2;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    invoke-virtual {p1, p4}, Ljava/io/InputStream;->read([B)I

    move-result p3

    if-lez p3, :cond_4

    const/4 v5, 0x4

    invoke-virtual {v0, p4, v3, p3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    const/4 v4, 0x5

    :catch_1
    move-object v0, p3

    move-object v0, p3

    :catch_2
    :cond_4
    const/4 v5, 0x0

    if-eqz v0, :cond_5

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :cond_5
    const/4 v5, 0x1

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "chmod 755 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    iget-object p3, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v5, 0x1

    invoke-virtual {p3, p2}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x1

    invoke-static {v3, p1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    nop

    return-void

    const/4 v3, 0x7
.end method

.method public getNode(I)Lcom/arcai/netcut/JNetWorkNode;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x3

    if-lt p1, v0, :cond_0

    const/4 v1, 0x7

    const/4 p1, 0x0

    const/4 v1, 0x0

    return-object p1

    const/4 v0, 0x5

    :cond_0
    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x3

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v1, 0x1

    return-object p1

    const/4 v0, 0x3
.end method

.method public declared-synchronized getNodesCount()I
    .locals 2

    const/4 v1, 0x7

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x7

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nNodeCount:I

    iget v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_nNodeCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 v1, 0x4

    return v0

    const/4 v0, 0x3

    :catchall_0
    move-exception v0

    const/4 v1, 0x3

    monitor-exit p0

    throw v0
.end method

.method public getSettings()Landroid/content/SharedPreferences;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v1, 0x7

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x7

    return-object v0

    const/4 v0, 0x2
.end method

.method public init(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v1, 0x5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JNetCutDriver;->SetContext(Lcom/arcai/netcut/UI/MainActivity2;)V

    invoke-static {}, Lcom/arcai/netcut/tools;->InitIconList()V

    const/4 v1, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    const/4 v1, 0x7

    const/16 v0, 0x400

    if-nez p1, :cond_0

    const/4 v1, 0x7

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x2

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageQueue:Ljava/util/concurrent/BlockingQueue;

    const/4 v1, 0x7

    if-nez p1, :cond_1

    const/4 v1, 0x4

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageQueue:Ljava/util/concurrent/BlockingQueue;

    :cond_1
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    const/4 v1, 0x2

    if-nez p1, :cond_2

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x6

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v1, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    :cond_2
    const/4 v1, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    const/4 v1, 0x0

    if-nez p1, :cond_3

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    :cond_3
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivity2;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    const/4 v1, 0x3

    const-string v0, "multicastLock"

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object p1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v1, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x5

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v1, 0x4

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    :cond_4
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    const/4 v1, 0x6

    if-nez p1, :cond_5

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNodes:Ljava/util/ArrayList;

    const/4 v1, 0x0

    new-instance p1, Ljava/util/HashMap;

    const/4 v1, 0x7

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeMyself:Ljava/util/HashMap;

    const/4 v1, 0x6

    new-instance p1, Ljava/util/HashMap;

    const/4 v1, 0x3

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeGateways:Ljava/util/HashMap;

    new-instance p1, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeUsers:Ljava/util/HashMap;

    const/4 v1, 0x4

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver;->m_NodeBrandGroupUsers:Ljava/util/HashMap;

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver;->initNodes()V

    new-instance p1, Lcom/arcai/netcut/JNetCutDriver$InitThread;

    invoke-direct {p1, p0, p0}, Lcom/arcai/netcut/JNetCutDriver$InitThread;-><init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutDriver$InitThread;->start()V

    :cond_5
    nop

    return-void

    const/4 v0, 0x2
.end method

.method public onNoRoot()V
    .locals 4

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bHasWarnedNoRoot:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    const/4 v3, 0x6

    const-string v2, "This device is not rooted, or NetCut has not been enable root access, please enable otherwise netcut can not cut or defend"

    const/4 v3, 0x7

    invoke-virtual {v0, v2, v1}, Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V

    :cond_0
    const/4 v3, 0x4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bHasWarnedNoRoot:Z

    const/4 v3, 0x4

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JNetCutDriver;->SetIsRoot(Z)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public onRoot()V
    .locals 2

    const/4 v1, 0x4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver;->m_bHasWarnedRoot:Z

    const/4 v1, 0x4

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JNetCutDriver;->SetIsRoot(Z)V

    nop

    return-void

    const/4 v1, 0x3
.end method

.method public setLastError(Ljava/lang/String;)V
    .locals 1

    sput-object p1, Lcom/arcai/netcut/JNetCutDriver;->m_sLastError:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x6
.end method
