.class public Lcom/arcai/netcut/JNetCutDriver2;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/JNetCutDriver2$BrandCollectionUser;,
        Lcom/arcai/netcut/JNetCutDriver2$InitThread;,
        Lcom/arcai/netcut/JNetCutDriver2$UIThread;,
        Lcom/arcai/netcut/JNetCutDriver2$StartNetCutThread;,
        Lcom/arcai/netcut/JNetCutDriver2$ClientSocketThread;,
        Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;,
        Lcom/arcai/netcut/JNetCutDriver2$SocketWriterThread;,
        Lcom/arcai/netcut/JNetCutDriver2$Event;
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

.field public static final NETCUT_SPEEDLIMIT_25:I = 0x1

.field public static final NETCUT_SPEEDLIMIT_50:I = 0x2

.field public static final NETCUT_SPEEDLIMIT_75:I = 0x3

.field public static final NETCUT_SPEEDLIMIT_CUTOFF:I = 0x0

.field public static final NETCUT_SPEEDLIMIT_UNLIMIT:I = 0x4

.field private static final TAG:Ljava/lang/String; = "JNetCutDriver2"

.field private static m_sLastError:Ljava/lang/String; = ""


# instance fields
.field private Updater:Lcom/arcai/netcut/JUpdater2;

.field private mBADQuit:Z

.field private mServerPort:I

.field private m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;"
        }
    .end annotation
.end field

.field public m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

.field private m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field public m_DefenderSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

.field public m_DevManager:Lcom/arcai/netcut/JDeviceManager2;

.field public m_EnableWinFreeSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

.field public m_Item_blacklist:Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;

.field public m_Item_options:Lcom/arcai/netcut/JExpandListView/JOptionItemManager;

.field public m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

.field private m_Items_Woker_users:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JNetWorkNode2;",
            ">;"
        }
    .end annotation
.end field

.field public m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

.field public m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

.field private m_MessageQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/arcai/netcut/JNetWorkNode2;",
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

.field public m_NetLockSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

.field public m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

.field private m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

.field private m_NodeMyself:Lcom/arcai/netcut/JNetWorkNode2;

.field public m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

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

.field private m_bExit:Z

.field private m_bForceExtractDone:Z

.field m_bHasWarnedNoRoot:Z

.field m_bHasWarnedRoot:Z

.field public m_bIsAdShow:Z

.field private m_bIsProUser:Z

.field private m_bIsRoot:Z

.field private m_bNetworkDown:Z

.field private m_bSendGateway:Z

.field public m_bShowExpireReminder:Z

.field private final m_lock:Ljava/lang/Object;

.field private m_nBadMessageCount:I

.field private m_nConnectionResetCount:I

.field private m_nConnectionStage:I

.field private m_nLastKeepAliveTime:J

.field private m_nLastScanTime:J

.field private m_nNetcutPid:I

.field private m_nNodeCount:I

.field private m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

.field private mnAdQuitOnTimer:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3445

    const/4 v4, 0x7

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->mServerPort:I

    const/4 v4, 0x0

    const-wide/16 v0, 0x0

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->mnAdQuitOnTimer:J

    const/4 v2, 0x2

    const/4 v2, 0x0

    const/4 v4, 0x7

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->mBADQuit:Z

    const/4 v4, 0x3

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bIsAdShow:Z

    const/4 v4, 0x1

    iput v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nBadMessageCount:I

    const/4 v4, 0x6

    iput v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nConnectionResetCount:I

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bForceExtractDone:Z

    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x4

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_lock:Ljava/lang/Object;

    const/4 v4, 0x5

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bConnected:Z

    const/4 v4, 0x3

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bSendGateway:Z

    iput v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nNetcutPid:I

    const/4 v4, 0x2

    iput v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nConnectionStage:I

    const/4 v3, 0x6

    const/4 v3, 0x0

    const/4 v4, 0x3

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x6

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_DefenderSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x3

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NetLockSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x6

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_EnableWinFreeSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x5

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bShowExpireReminder:Z

    const/4 v4, 0x7

    iput-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bNetworkDown:Z

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bHasWarnedNoRoot:Z

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bHasWarnedRoot:Z

    const/4 v4, 0x4

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bIsRoot:Z

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bIsProUser:Z

    const/4 v4, 0x0

    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bExit:Z

    const/4 v4, 0x1

    iput v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nNodeCount:I

    iput-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastKeepAliveTime:J

    const/4 v4, 0x3

    new-instance v0, Lcom/arcai/netcut/JDeviceManager2;

    invoke-direct {v0}, Lcom/arcai/netcut/JDeviceManager2;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_DevManager:Lcom/arcai/netcut/JDeviceManager2;

    const/4 v4, 0x7

    new-instance v0, Lcom/arcai/netcut/JActionManager2;

    const/4 v4, 0x3

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JActionManager2;-><init>(Lcom/arcai/netcut/JNetCutDriver2;)V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/4 v4, 0x1

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/4 v4, 0x0

    return-void

    const/4 v3, 0x4
.end method

.method private AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 2

    :try_start_0
    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x4

    goto :goto_0

    const/4 v1, 0x7

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 v1, 0x5

    return-void

    const/4 v1, 0x7
.end method

.method private CheckUpdate()Ljava/io/InputStream;
    .locals 2

    const/4 v0, 0x0

    return-object v0

    const/4 v0, 0x6
.end method

.method private declared-synchronized CloseSocket()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x5

    if-eqz v0, :cond_0

    :try_start_1
    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->shutdownInput()V

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v1, 0x2

    invoke-virtual {v0}, Ljava/net/Socket;->shutdownOutput()V

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v1, 0x6

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    const/4 v0, 0x0

    :try_start_2
    const/4 v1, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_0
    monitor-exit p0

    nop

    return-void

    const/4 v1, 0x3

    :catchall_0
    move-exception v0

    const/4 v1, 0x1

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized GetConnectionStage()I
    .locals 2

    const/4 v1, 0x2

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nConnectionStage:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x6

    monitor-exit p0

    return v0

    const/4 v0, 0x1

    :catchall_0
    move-exception v0

    const/4 v1, 0x7

    monitor-exit p0

    throw v0
.end method

.method private GetPid()I
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nNetcutPid:I

    const/4 v2, 0x3

    monitor-exit v0

    const/4 v2, 0x0

    return v1

    const/4 v2, 0x1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x6

    throw v1
.end method

.method private HandleIPCBatch2(Ljava/util/ArrayList;)V
    .locals 9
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

    const/4 v8, 0x6

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    nop

    return-void

    const/4 v2, 0x7

    :cond_0
    const/4 v8, 0x5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x5

    const/4 v2, 0x0

    move v3, v2

    move v3, v2

    const/4 v8, 0x6

    move v4, v3

    move v4, v3

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x1

    if-ge v3, v5, :cond_9

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x5

    check-cast v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v8, 0x6

    invoke-virtual {v5}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v6

    const/4 v8, 0x6

    if-eq v6, v1, :cond_7

    const/4 v8, 0x7

    const/4 v7, 0x4

    if-eq v6, v7, :cond_6

    const/4 v8, 0x0

    const/4 v7, 0x6

    if-eq v6, v7, :cond_5

    const/4 v8, 0x6

    const/16 v7, 0xb

    const/4 v8, 0x1

    if-eq v6, v7, :cond_4

    const/16 v7, 0xe

    if-eq v6, v7, :cond_2

    const/4 v8, 0x7

    const/16 v7, 0x11

    if-eq v6, v7, :cond_1

    const/4 v8, 0x6

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    const/4 v4, 0x0

    :cond_1
    check-cast v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;

    invoke-direct {p0, v5}, Lcom/arcai/netcut/JNetCutDriver2;->OnOrderStatus(Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;)V

    goto :goto_2

    const/4 v0, 0x5

    :cond_2
    check-cast v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x3

    iget-object v6, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x7

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v8, 0x0

    iget-boolean v6, v6, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_bExpired:Z

    if-nez v6, :cond_3

    iget-boolean v6, v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_bExpired:Z

    const/4 v8, 0x5

    if-eqz v6, :cond_3

    const/4 v8, 0x7

    iput-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bShowExpireReminder:Z

    const/4 v8, 0x6

    goto :goto_1

    const/4 v1, 0x0

    :cond_3
    iput-boolean v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bShowExpireReminder:Z

    :goto_1
    invoke-virtual {p0, v5}, Lcom/arcai/netcut/JNetCutDriver2;->UpdateProAcc(Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;)V

    const/4 v8, 0x7

    iget-object v5, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v8, 0x1

    invoke-virtual {v5}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnProAccountUIDataChange()V

    const/4 v8, 0x0

    goto :goto_2

    const/4 v1, 0x6

    :cond_4
    check-cast v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageStatus;

    iget-object v6, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v8, 0x0

    iget-object v5, v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageStatus;->m_sMessage:Ljava/lang/String;

    const/4 v8, 0x3

    invoke-virtual {v6, v5}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnStatus(Ljava/lang/String;)V

    goto :goto_2

    const/4 v8, 0x6

    :cond_5
    check-cast v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v8, 0x7

    invoke-direct {p0, v5}, Lcom/arcai/netcut/JNetCutDriver2;->OnIdValueMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V

    goto :goto_2

    const/4 v6, 0x4

    :cond_6
    const/4 v8, 0x1

    check-cast v5, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    const/4 v8, 0x3

    iget-object v6, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_DevManager:Lcom/arcai/netcut/JDeviceManager2;

    const/4 v8, 0x4

    invoke-virtual {v6, v5}, Lcom/arcai/netcut/JDeviceManager2;->OnDeviceMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V

    const/4 v8, 0x1

    goto :goto_2

    const/4 v5, 0x7

    :cond_7
    check-cast v5, Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v8, 0x3

    invoke-virtual {v5}, Lcom/arcai/netcut/JNetWorkNode2;->isActive()Z

    move-result v6

    const/4 v8, 0x3

    if-eqz v6, :cond_8

    invoke-direct {p0, v5}, Lcom/arcai/netcut/JNetCutDriver2;->OnNewNodeUpdate2(Lcom/arcai/netcut/JNetWorkNode2;)V

    const/4 v8, 0x0

    move v4, v1

    move v4, v1

    :cond_8
    :goto_2
    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x5

    goto/16 :goto_0

    const/4 v6, 0x3

    :cond_9
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v8, 0x5

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver2$8;

    invoke-direct {v1, p0, v4, v0}, Lcom/arcai/netcut/JNetCutDriver2$8;-><init>(Lcom/arcai/netcut/JNetCutDriver2;ZLjava/util/ArrayList;)V

    invoke-virtual {p1, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v6, 0x6
.end method

.method private InitThreadRun()V
    .locals 7

    const/4 v6, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->extractNetcut()Z

    move-result v5

    const/4 v6, 0x7

    const-string v2, "macdata"

    const/4 v6, 0x1

    const v1, 0x7f0c0001

    const/4 v6, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v4, 0x0

    move-object v0, p0

    move-object v0, p0

    const/4 v6, 0x3

    invoke-virtual/range {v0 .. v5}, Lcom/arcai/netcut/JNetCutDriver2;->extractBinary(ILjava/lang/String;ZIZ)V

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$StartNetCutThread;

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver2$StartNetCutThread;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetCutDriver2;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v6, 0x5

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$UIThread;

    const/4 v6, 0x1

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver2$UIThread;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetCutDriver2;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    nop

    return-void

    const/4 v0, 0x4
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

    const/4 v7, 0x6

    const/4 v1, 0x0

    const/4 v7, 0x4

    const/4 v2, 0x1

    const/4 v7, 0x0

    if-le v0, v2, :cond_0

    move v0, v2

    move v0, v2

    goto :goto_0

    const/4 v5, 0x1

    :cond_0
    const/4 v7, 0x1

    move v0, v1

    :goto_0
    const/4 v7, 0x5

    move v3, v1

    move v3, v1

    const/4 v7, 0x7

    move v4, v3

    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x1

    if-ge v3, v5, :cond_3

    const/4 v7, 0x4

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x2

    check-cast v5, Lcom/arcai/netcut/JProcess;

    const/4 v7, 0x3

    if-nez v0, :cond_1

    const/4 v7, 0x3

    iget-boolean v6, v5, Lcom/arcai/netcut/JProcess;->m_bDeleted:Z

    if-eqz v6, :cond_2

    :cond_1
    invoke-static {v5}, Lcom/arcai/netcut/JProcessList;->KillProcess(Lcom/arcai/netcut/JProcess;)Z

    add-int/lit8 v4, v4, 0x1

    :cond_2
    const/4 v7, 0x4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    const/4 v6, 0x6

    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v7, 0x2

    if-ge v4, p1, :cond_4

    const/4 v7, 0x4

    return v2

    const/4 v3, 0x3

    :cond_4
    return v1

    const/4 v6, 0x5
.end method

.method private declared-synchronized LoadMap2List2()V
    .locals 3

    monitor-enter p0

    :try_start_0
    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_Woker_users:Ljava/util/HashMap;

    const/4 v2, 0x6

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x6

    if-nez v0, :cond_0

    const/4 v2, 0x4

    monitor-exit p0

    const/4 v2, 0x2

    return-void

    const/4 v0, 0x4

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_Woker_users:Ljava/util/HashMap;

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->move(Ljava/util/HashMap;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x2

    monitor-exit p0

    const/4 v2, 0x2

    return-void

    const/4 v0, 0x0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private NotifyUIMessage(Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver2$2;

    const/4 v2, 0x4

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/JNetCutDriver2$2;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    const/4 v2, 0x6
.end method

.method private OnBlackMessageUpdate(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;)V
    .locals 2

    iget-object v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sMacStr:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->SetHashCode(Ljava/lang/String;)V

    iget-boolean v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_bAdd:Z

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_blacklist:Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;

    const/4 v1, 0x7

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->add(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V

    goto :goto_0

    const/4 v0, 0x0

    :cond_0
    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_blacklist:Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;

    const/4 v1, 0x7

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->remove(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V

    :goto_0
    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnBlackListUIDataChange()V

    nop

    return-void

    const/4 v1, 0x1
.end method

.method private OnIdValueMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V
    .locals 4

    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v1, 0x7

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/16 v1, 0x1a

    const/4 v3, 0x4

    if-eq v0, v1, :cond_2

    const/4 v3, 0x6

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    const/4 v3, 0x2

    packed-switch v0, :pswitch_data_1

    const/4 v3, 0x0

    const-string v0, "ID_VALUE_MESSAGE"

    const/4 v3, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    const-string v2, "Not understanding INT message type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v3, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x3

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    goto/16 :goto_1

    const/4 v2, 0x0

    :pswitch_0
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->setLastKeepAlive()V

    goto/16 :goto_1

    const/4 v1, 0x0

    :pswitch_1
    const/4 v3, 0x1

    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v1, 0x3

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v3, 0x7

    goto/16 :goto_1

    const/4 v2, 0x3

    :cond_0
    const/4 v3, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_EnableWinFreeSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x4

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnProAccountUIDataChange()V

    goto/16 :goto_1

    const/4 v0, 0x3

    :pswitch_2
    const/4 v3, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnBadSign()V

    goto/16 :goto_1

    const/4 v2, 0x0

    :pswitch_3
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x7

    const v2, 0x7f0d0087

    const/4 v3, 0x4

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    goto/16 :goto_1

    const/4 v1, 0x5

    :pswitch_4
    const/4 v3, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x4

    const v2, 0x7f0d0084

    const/4 v3, 0x5

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    const/4 v3, 0x5

    goto/16 :goto_1

    const/4 v0, 0x6

    :pswitch_5
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x4

    const v2, 0x7f0d0086

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    goto/16 :goto_1

    const/4 v1, 0x1

    :pswitch_6
    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnUserUIDataChange()V

    const/4 v3, 0x3

    goto/16 :goto_1

    const/4 v1, 0x0

    :pswitch_7
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_DevManager:Lcom/arcai/netcut/JDeviceManager2;

    invoke-virtual {p1}, Lcom/arcai/netcut/JDeviceManager2;->OnNoNetCard()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x7

    if-eqz p1, :cond_4

    const/4 v3, 0x5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->Sniff(Ljava/lang/String;)V

    const/4 v3, 0x0

    goto :goto_1

    const/4 v0, 0x0

    :pswitch_8
    const/4 v3, 0x6

    iget v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v3, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->onNoRoot()V

    const/4 v3, 0x2

    goto :goto_0

    const/4 v3, 0x3

    :cond_1
    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->onRoot()V

    :goto_0
    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver2$6;

    const/4 v3, 0x4

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/JNetCutDriver2$6;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnOptionUIDataChange()V

    const/4 v3, 0x1

    goto :goto_1

    const/4 v3, 0x7

    :pswitch_9
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->ResetNetworkNodes()V

    goto :goto_1

    const/4 v3, 0x5

    :pswitch_a
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x2

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver2$7;

    const/4 v3, 0x6

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/JNetCutDriver2$7;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x5

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnOptionUIDataChange()V

    const/4 v3, 0x7

    goto :goto_1

    const/4 v0, 0x7

    :pswitch_b
    const/4 v3, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->ResetNetworkNodes()V

    const/4 v3, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const v1, 0x7f0d006b

    const/4 v3, 0x7

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    const/4 v1, 0x5

    const/4 v3, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    const/4 v3, 0x5

    goto :goto_1

    const/4 v2, 0x3

    :pswitch_c
    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v3, 0x6

    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->SetPid(I)V

    const/4 v3, 0x1

    goto :goto_1

    const/4 v2, 0x6

    :cond_2
    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NetLockSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v3, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnUserUIDataChange()V

    const/4 v3, 0x5

    goto :goto_1

    const/4 v1, 0x7

    :cond_3
    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_DefenderSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnUserUIDataChange()V

    :cond_4
    :goto_1
    :pswitch_d
    nop

    return-void

    const/4 v3, 0x2

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_d
        :pswitch_a
        :pswitch_9
        :pswitch_d
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x14
        :pswitch_3
        :pswitch_2
        :pswitch_a
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private declared-synchronized OnNewNodeUpdate2(Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const/4 v3, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetWorkNode2;->SetHashCode(Ljava/lang/String;)V

    const/4 v0, 0x5

    const/4 v0, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->isMyself()Z

    move-result v1

    const/4 v2, 0x7

    const/4 v2, 0x0

    const/4 v3, 0x6

    if-eqz v1, :cond_0

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeMyself:Lcom/arcai/netcut/JNetWorkNode2;

    const-string v0, "Myself"

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetWorkNode2;->SetGroup(Ljava/lang/String;)V

    const/4 v3, 0x5

    move v0, v2

    move v0, v2

    :cond_0
    const/4 v3, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->isGateway()Z

    move-result v1

    const/4 v3, 0x2

    if-eqz v1, :cond_1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    const-string v0, "Gateways"

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetWorkNode2;->SetGroup(Ljava/lang/String;)V

    move v0, v2

    move v0, v2

    :cond_1
    const/4 v3, 0x7

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const v1, 0x7f0d0077

    const/4 v3, 0x3

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetWorkNode2;->SetGroup(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_Woker_users:Ljava/util/HashMap;

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_sHashCode:Ljava/lang/String;

    const/4 v3, 0x5

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    nop

    return-void

    const/4 v0, 0x3

    :catchall_0
    move-exception p1

    const/4 v3, 0x5

    monitor-exit p0

    const/4 v3, 0x0

    throw p1
.end method

.method private OnNodeSceduleUpdate2(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    iget-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;->m_sMacStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetAt(Ljava/lang/String;)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object v0

    const/4 v2, 0x6

    check-cast v0, Lcom/arcai/netcut/JNetWorkNode2;

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v1, 0x6

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetWorkNode2;->SetSchedule(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V

    nop

    return-void

    const/4 v2, 0x5
.end method

.method private OnNullMessage()V
    .locals 4

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const-string v1, "Error: System memory low, please free some of your app and try"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    const/4 v3, 0x2

    return-void

    const/4 v0, 0x5
.end method

.method private OnOrderStatus(Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver2$4;

    const/4 v2, 0x5

    invoke-direct {v1, p0, p1}, Lcom/arcai/netcut/JNetCutDriver2$4;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v2, 0x3
.end method

.method private ResetNetworkNodes()V
    .locals 2

    const/4 v1, 0x7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bSendGateway:Z

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->initNodes()V

    nop

    return-void

    const/4 v1, 0x5
.end method

.method private declared-synchronized SetConnectionStage(I)V
    .locals 1

    monitor-enter p0

    :try_start_0
    const/4 v0, 0x1

    iput p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nConnectionStage:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x3

    monitor-exit p0

    nop

    return-void

    const/4 v0, 0x6

    :catchall_0
    move-exception p1

    const/4 v0, 0x2

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized SetLastScanTime()V
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x7

    iput-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastScanTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    const/4 v1, 0x1

    :catchall_0
    move-exception v0

    const/4 v2, 0x7

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized SetLastScanTime(J)V
    .locals 1

    monitor-enter p0

    :try_start_0
    const/4 v0, 0x2

    iput-wide p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastScanTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x6

    monitor-exit p0

    return-void

    const/4 v0, 0x3

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private SetPid(I)V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_lock:Ljava/lang/Object;

    const/4 v3, 0x7

    monitor-enter v0

    :try_start_0
    iput p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nNetcutPid:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v3, 0x4

    invoke-direct {p0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->SetLastScanTime(J)V

    monitor-exit v0

    return-void

    const/4 v2, 0x5

    :catchall_0
    move-exception p1

    const/4 v3, 0x4

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x3

    throw p1
.end method

.method private SetSocketConnected(Z)V
    .locals 2

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_lock:Ljava/lang/Object;

    const/4 v1, 0x4

    monitor-enter v0

    :try_start_0
    const/4 v1, 0x5

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bConnected:Z

    iget-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bConnected:Z

    const/4 v1, 0x3

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->ResetNetworkNodes()V

    const/4 v1, 0x2

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bSendGateway:Z

    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->UpdateGateWay()V

    :cond_0
    const/4 v1, 0x5

    monitor-exit v0

    return-void

    const/4 v1, 0x5

    :catchall_0
    move-exception p1

    const/4 v1, 0x5

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private StartClientNet()V
    .locals 2

    const/4 v1, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->CloseSocket()V

    const/4 v1, 0x2

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$ClientSocketThread;

    const/4 v1, 0x7

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver2$ClientSocketThread;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetCutDriver2;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method private StartNetCut()V
    .locals 5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x4

    const v2, 0x7f0d0074

    const/4 v4, 0x7

    invoke-static {v1, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnStatus(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x5

    const-string v1, "netcut"

    const/4 v4, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v4, 0x3

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v4, 0x2

    new-instance v1, Ljava/io/File;

    const/4 v4, 0x7

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v4, 0x3

    if-nez v1, :cond_0

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x5

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x2

    const v3, 0x7f0d006a

    const/4 v4, 0x5

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnStatus(Ljava/lang/String;)V

    const/16 v1, 0x3e8

    invoke-static {v1}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_0

    const/4 v1, 0x3

    :cond_0
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x0

    const-string v2, "netcut.log"

    const/4 v4, 0x7

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/4 v4, 0x6

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " 2>"

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    const-string v1, "\n"

    const/4 v4, 0x7

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "chmod 755 "

    const/4 v4, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    const-string v0, "\n"

    const/4 v4, 0x3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v2, 0x5

    const/4 v3, 0x1

    invoke-static {v0, v3, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(Ljava/lang/String;ZI)Z

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->getIsExit()Z

    move-result v0

    const/4 v4, 0x6

    if-eqz v0, :cond_1

    return-void

    const/4 v0, 0x1

    :cond_1
    const/4 v4, 0x2

    const/4 v0, 0x0

    const/4 v4, 0x6

    invoke-static {v3, v1, v0}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    move-result v2

    const/4 v4, 0x6

    if-nez v2, :cond_2

    invoke-static {v0, v1, v0}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    :cond_2
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->setLastKeepAlive()V

    const/4 v4, 0x1

    const/16 v2, 0x1388

    invoke-static {v2}, Lcom/arcai/netcut/tools;->Sleep(I)V

    const/4 v4, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->isSocketConnected()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {v0, v1, v0}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->setLastKeepAlive()V

    const/4 v4, 0x7

    invoke-static {v2}, Lcom/arcai/netcut/tools;->Sleep(I)V

    :cond_3
    nop

    return-void

    const/4 v4, 0x2
.end method

.method private StartNetCutThreadRun()V
    .locals 3

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->StartClientNet()V

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->StartNetCut()V

    :cond_0
    :goto_0
    const/16 v0, 0x1388

    const/4 v2, 0x0

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->getIsExit()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    nop

    return-void

    const/4 v0, 0x4

    :cond_1
    const/4 v2, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->GetPid()I

    move-result v0

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->isSocketConnected()Z

    move-result v1

    const/4 v2, 0x7

    if-eqz v1, :cond_3

    if-nez v0, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    const/4 v0, 0x3

    :cond_2
    if-eqz v0, :cond_0

    const/4 v2, 0x3

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result v0

    const/4 v2, 0x3

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->isAlive()Z

    move-result v0

    const/4 v2, 0x3

    if-nez v0, :cond_0

    const/4 v2, 0x1

    const/4 v0, 0x0

    const/4 v2, 0x7

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->SetPid(I)V

    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->StartNetCut()V

    const/4 v2, 0x3

    goto :goto_0

    const/4 v0, 0x6

    :cond_3
    :goto_1
    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->StartNetCut()V

    goto :goto_0

    const/4 v1, 0x1
.end method

.method private ThreadUIRun()V
    .locals 6

    const/4 v5, 0x5

    new-instance v0, Ljava/util/ArrayList;

    const/4 v5, 0x2

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :catch_0
    :cond_0
    :goto_0
    :try_start_0
    const/4 v5, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    const/4 v5, 0x2

    const-wide/16 v2, 0x64

    const-wide/16 v2, 0x64

    const/4 v5, 0x2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v5, 0x7

    invoke-interface {v1, v2, v3, v4}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v1

    const/4 v5, 0x0

    check-cast v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    if-eqz v1, :cond_1

    const/4 v5, 0x7

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x1

    goto :goto_0

    const/4 v4, 0x5

    :cond_1
    const/4 v5, 0x6

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->HandleIPCBatch2(Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x3

    goto :goto_0

    const/4 v3, 0x5
.end method

.method static synthetic access$000(Lcom/arcai/netcut/JNetCutDriver2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;
    .locals 1

    iget-object p0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x5

    return-object p0

    const/4 v0, 0x4
.end method

.method static synthetic access$100(Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->StartNetCutThreadRun()V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method static synthetic access$200(Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->ThreadUIRun()V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method static synthetic access$300(Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->InitThreadRun()V

    nop

    return-void

    const/4 v0, 0x5
.end method

.method static synthetic access$400(Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->LoadMap2List2()V

    const/4 v0, 0x3

    return-void

    const/4 v0, 0x1
.end method

.method static synthetic access$500(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->OnNodeSceduleUpdate2(Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method static synthetic access$600(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->OnBlackMessageUpdate(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;)V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method private extractNetcut()Z
    .locals 7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string v1, "netcut"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v6, 0x0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v6, 0x6

    invoke-virtual {v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v6, 0x1

    const v2, 0x7f080007

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const/4 v6, 0x0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x4

    const/4 v4, 0x1

    if-nez v2, :cond_0

    goto :goto_0

    const/4 v3, 0x0

    :cond_0
    const/4 v6, 0x2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x5

    const-string v5, "chmod 755 "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x7

    const-string v5, "\n"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    invoke-static {v3, v2, v4}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v6, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -v"

    const/4 v6, 0x4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Lcom/arcai/netcut/tools;->execCmd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x2

    const-string v2, "[^\\d]"

    const-string v5, ""

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x4

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v6, 0x7

    if-eqz v2, :cond_1

    const/4 v6, 0x4

    goto :goto_0

    const/4 v2, 0x5

    :cond_1
    const/4 v6, 0x5

    const-string v2, "[0-9]+"

    const/4 v6, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    const/4 v6, 0x2

    if-eqz v2, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, 0x7

    if-ge v0, v1, :cond_2

    goto :goto_0

    const/4 v4, 0x1

    :cond_2
    move v4, v3

    :catch_0
    :goto_0
    const/4 v6, 0x1

    if-nez v4, :cond_3

    return v4

    const/4 v2, 0x3

    :cond_3
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    if-eqz v0, :cond_4

    const/4 v6, 0x0

        nop

    :cond_4
    const/4 v6, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->forceExtractNetcut()Z

    move-result v0

    const/4 v6, 0x5

    return v0

    const/4 v6, 0x0
.end method

.method private forceExtractNetcut()Z
    .locals 11

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v1, 0x0

    const/4 v10, 0x3

    if-nez v0, :cond_0

    const/4 v10, 0x7

    return v1

    const/4 v7, 0x5

    :cond_0
    const/4 v10, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string v2, "netcut"

    invoke-virtual {v0, v2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v10, 0x7

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x2

    const-string v2, "netcut"

    const-string v3, "netcut.part"

    iget-object v4, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x3

    invoke-virtual {v4}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f080007

    const/4 v10, 0x1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->KillNetCut()V

    const/4 v10, 0x6

    invoke-static {}, Lcom/arcai/netcut/tools;->CpuInfo2()Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x5

    const-string v6, ""

    const/4 v10, 0x7

    invoke-static {}, Lcom/arcai/netcut/tools;->IsBeyondPlatForm16()Z

    move-result v7

    const/4 v10, 0x7

    if-nez v7, :cond_1

    const-string v6, "_15"

    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    const/4 v10, 0x7

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_netcut"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x7

    iget-object v6, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x3

    invoke-virtual {v6}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const/4 v10, 0x3

    const-string v7, "raw"

    const/4 v10, 0x0

    iget-object v8, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x2

    invoke-virtual {v8}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x7

    invoke-virtual {v6, v5, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    const/4 v10, 0x3

    if-nez v6, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x3

    const-string v3, "http://www.arcai.com/netCut/upgrade/android_netcut/"

    const/4 v10, 0x6

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".exe"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_2
    :goto_0
    const/4 v10, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->isWifiConnected(Landroid/content/Context;)Z

    move-result v0

    const/4 v10, 0x5

    if-eqz v0, :cond_3

    const/4 v10, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const v3, 0x7f0d0055

    invoke-static {v1, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v10, 0x3

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnMessages(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x0

    invoke-static {v4, v2, v0}, Lcom/arcai/netcut/tools2;->DownLoadFile(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivityTabLayout;)Z

    move-result v0

    const/4 v10, 0x6

    if-eqz v0, :cond_2

    const/4 v10, 0x4

    return v7

    const/4 v3, 0x0

    :cond_3
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const v3, 0x7f0d0056

    invoke-static {v1, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    const/4 v10, 0x1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnMessages(Ljava/lang/String;)V

    const/16 v0, 0x1770

    const/4 v10, 0x7

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    const/4 v10, 0x3

    goto :goto_0

    const/4 v8, 0x4

    :cond_4
    iget-object v4, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x2

    invoke-virtual {v4}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v4

    const/4 v10, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x400

    const/4 v10, 0x1

    new-array v6, v6, [B

    :try_start_0
    iget-object v8, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v9, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x3

    invoke-virtual {v8, v3, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v8
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    :try_start_1
    const/4 v10, 0x7

    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v10, 0x4

    if-lez v5, :cond_5

    const/4 v10, 0x2

    invoke-virtual {v8, v6, v1, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v10, 0x2

    goto :goto_1

    const/4 v10, 0x0

    :catch_0
    move-object v8, v5

    :catch_1
    :cond_5
    if-eqz v8, :cond_6

    :try_start_2
    const/4 v10, 0x2

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_6
    iget-object v4, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v10, 0x1

    invoke-static {v3, v2, v4}, Lcom/arcai/netcut/tools2;->MoveFiles(Ljava/lang/String;Ljava/lang/String;Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "chmod 755 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    const/4 v10, 0x0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x6

    invoke-static {v1, v0, v7}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    return v7

    const/4 v5, 0x6
.end method

.method private declared-synchronized getIsExit()Z
    .locals 2

    const/4 v1, 0x0

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bExit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x2

    monitor-exit p0

    return v0

    const/4 v1, 0x4

    :catchall_0
    move-exception v0

    const/4 v1, 0x1

    monitor-exit p0

    const/4 v1, 0x0

    throw v0
.end method

.method private declared-synchronized getLastKeepAlive()J
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastKeepAliveTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x5

    monitor-exit p0

    const/4 v2, 0x3

    return-wide v0

    const/4 v1, 0x1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized getLastScanTime()J
    .locals 3

    const/4 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastScanTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x7

    monitor-exit p0

    return-wide v0

    const/4 v0, 0x2

    :catchall_0
    move-exception v0

    const/4 v2, 0x2

    monitor-exit p0

    const/4 v2, 0x1

    throw v0
.end method

.method private initNodes()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v1, Lcom/arcai/netcut/JNetCutDriver2$3;

    const/4 v2, 0x7

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JNetCutDriver2$3;-><init>(Lcom/arcai/netcut/JNetCutDriver2;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v2, 0x5

    return-void

    const/4 v2, 0x5
.end method

.method private declared-synchronized isAlive()Z
    .locals 7

    const/4 v6, 0x6

    monitor-enter p0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v6, 0x1

    iget-wide v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastKeepAliveTime:J

    sub-long v4, v0, v2

    const/4 v6, 0x6

    const-wide/16 v0, 0x1b58

    const-wide/16 v0, 0x1b58

    cmp-long v2, v4, v0

    if-ltz v2, :cond_0

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->KeepAlive()V

    :cond_0
    const/4 v6, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastKeepAliveTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v4, v0, v2

    const/4 v6, 0x5

    const-wide/16 v0, 0x2710

    const/4 v6, 0x3

    cmp-long v2, v4, v0

    if-ltz v2, :cond_1

    const/4 v6, 0x7

    const/4 v0, 0x0

    monitor-exit p0

    return v0

    const/4 v4, 0x0

    :cond_1
    const/4 v0, 0x1

    const/4 v6, 0x7

    monitor-exit p0

    const/4 v6, 0x3

    return v0

    const/4 v6, 0x4

    :catchall_0
    move-exception v0

    const/4 v6, 0x5

    monitor-exit p0

    const/4 v6, 0x4

    throw v0
.end method

.method private isSocketConnected()Z
    .locals 3

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_lock:Ljava/lang/Object;

    const/4 v2, 0x7

    monitor-enter v0

    :try_start_0
    const/4 v2, 0x7

    iget-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bConnected:Z

    const/4 v2, 0x4

    monitor-exit v0

    return v1

    const/4 v0, 0x0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    throw v1
.end method

.method private declared-synchronized setLastKeepAlive()V
    .locals 3

    monitor-enter p0

    :try_start_0
    const/4 v2, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x1

    iput-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastKeepAliveTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x3

    monitor-exit p0

    nop

    return-void

    const/4 v0, 0x2

    :catchall_0
    move-exception v0

    const/4 v2, 0x7

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public ActionOnNode(ILcom/arcai/netcut/JNetWorkNode2;)V
    .locals 3

    const/4 v0, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v1, 0x0

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    const/4 v1, 0x0

    :sswitch_0
    const/4 v2, 0x3

    invoke-virtual {p0, p2, v1}, Lcom/arcai/netcut/JNetCutDriver2;->Gate(Lcom/arcai/netcut/JNetWorkNode2;Z)V

    goto :goto_0

    const/4 v1, 0x4

    :sswitch_1
    invoke-virtual {p0, p2, v1}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V

    goto :goto_0

    const/4 v2, 0x0

    :sswitch_2
    const/4 v2, 0x6

    invoke-virtual {p0, p2, v0}, Lcom/arcai/netcut/JNetCutDriver2;->Gate(Lcom/arcai/netcut/JNetWorkNode2;Z)V

    goto :goto_0

    const/4 v2, 0x3

    :sswitch_3
    invoke-virtual {p0, p2, v0}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x3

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

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    const/4 v1, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetCount()I

    move-result v0

    const/4 v1, 0x4

    if-lt p2, v0, :cond_0

    nop

    return-void

    const/4 v1, 0x5

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v0, p2}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p2

    check-cast p2, Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {p0, p1, p2}, Lcom/arcai/netcut/JNetCutDriver2;->ActionOnNode(ILcom/arcai/netcut/JNetWorkNode2;)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public CheckSign(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;-><init>()V

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_sMessage:Ljava/lang/String;

    const/4 p1, 0x7

    const/4 p1, 0x2

    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_nMessageType:I

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    const/4 v1, 0x6

    return-void

    const/4 v1, 0x6
.end method

.method public ClientSocketThreadRun()V
    .locals 7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v6, 0x1

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v4, 0x5

    :cond_0
    const/4 v6, 0x2

    const/4 v0, 0x0

    const/4 v6, 0x7

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->SetConnectionStage(I)V

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->SetSocketConnected(Z)V

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->SetPid(I)V

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const v3, 0x7f0d0073

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x6

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnStatus(Ljava/lang/String;)V

    :goto_0
    const/4 v6, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v2, 0x6

    const/4 v2, 0x1

    const/4 v6, 0x6

    if-nez v1, :cond_1

    :try_start_0
    const-string v1, "java.net.preferIPv4Stack"

    const-string v3, "true"

    const/4 v6, 0x7

    invoke-static {v1, v3}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const/4 v6, 0x1

    const-string v1, "java.net.preferIPv6Addresses"

    const/4 v6, 0x4

    const-string v3, "false"

    invoke-static {v1, v3}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V

    const/4 v6, 0x3

    iput-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v6, 0x1

    new-instance v3, Ljava/net/InetSocketAddress;

    const-string v4, "127.0.0.1"

    const/16 v5, 0x120f

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/4 v6, 0x1

    invoke-virtual {v1, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;)V

    const/4 v6, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v6, 0x4

    invoke-virtual {v1, v2, v0}, Ljava/net/Socket;->setSoLinger(ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, 0x3

    goto :goto_0

    const/4 v0, 0x3

    :catch_0
    move-exception v1

    const/4 v6, 0x7

    invoke-direct {p0, v2}, Lcom/arcai/netcut/JNetCutDriver2;->SetConnectionStage(I)V

    const/4 v6, 0x3

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v6, 0x2

    const/16 v1, 0xc8

    const/4 v6, 0x0

    invoke-static {v1}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_0

    const/4 v5, 0x7

    :cond_1
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->SetConnectionStage(I)V

    invoke-direct {p0, v2}, Lcom/arcai/netcut/JNetCutDriver2;->SetSocketConnected(Z)V

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v6, 0x6

    const-string v1, "Connected Netcut service"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnStatus(Ljava/lang/String;)V

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetCutDriver2;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$SocketWriterThread;

    invoke-direct {v0, p0, p0}, Lcom/arcai/netcut/JNetCutDriver2$SocketWriterThread;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetCutDriver2;)V

    const/4 v6, 0x7

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    const/4 v0, 0x4
.end method

.method public Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/4 v2, 0x5

    const/16 v1, 0x8

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->OnNullMessage()V

    nop

    return-void

    const/4 v1, 0x4

    :cond_0
    const/4 v2, 0x4

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getMacBuf()[B

    move-result-object p1

    const/4 v2, 0x6

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1, p2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->SetValue([BIZ)V

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    return-void

    const/4 v2, 0x3
.end method

.method public EnterGame()V
    .locals 3

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    const/4 v2, 0x6

    const/16 v1, 0x17

    const/4 v2, 0x1

    iput v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v2, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x2

    iput v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v2, 0x7

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v1, 0x5
.end method

.method public ExecMainAction(II)V
    .locals 3

    const/4 v0, 0x2

    const/4 v2, 0x3

    if-ne v0, p1, :cond_0

    const/4 v0, 0x2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bSendGateway:Z

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->UpdateGateWay()V

    const/4 v2, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->initNodes()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x3

    invoke-direct {p0, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->SetLastScanTime(J)V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnNetworkUserDataChanged()V

    :cond_0
    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/4 v2, 0x2

    const/4 v1, 0x6

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v2, 0x7

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x1

    if-nez v0, :cond_1

    const/4 v2, 0x6

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->OnNullMessage()V

    nop

    return-void

    const/4 v0, 0x0

    :cond_1
    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    iput p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v2, 0x1

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    const/4 v2, 0x0

    return-void

    const/4 v2, 0x1
.end method

.method public ExtendUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x6

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrder;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrder;-><init>()V

    const/4 v1, 0x4

    iput-object p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrder;->m_sOrderToken:Ljava/lang/String;

    iput-object p3, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrder;->m_sOrderId:Ljava/lang/String;

    const/4 v1, 0x1

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrder;->m_sProductId:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v1, 0x2
.end method

.method public declared-synchronized Finish()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    const/4 v1, 0x7

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bExit:Z

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->KillNetCut()V

    const/4 v1, 0x4

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->IptablesON_OFF(Z)V

    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->IptablesON_OFF(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    monitor-exit p0

    const/4 v1, 0x4

    return-void

    const/4 v1, 0x1

    :catchall_0
    move-exception v0

    const/4 v1, 0x1

    monitor-exit p0

    const/4 v1, 0x7

    throw v0
.end method

.method public Gate(Lcom/arcai/netcut/JNetWorkNode2;Z)V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/16 v1, 0x8

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->OnNullMessage()V

    nop

    return-void

    const/4 v2, 0x5

    :cond_0
    const/4 v2, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getMacBuf()[B

    move-result-object p1

    const/4 v2, 0x4

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1, p2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->SetValue([BIZ)V

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v1, 0x7
.end method

.method public GetBrandInfo()Ljava/lang/String;
    .locals 4

    const/4 v3, 0x5

    const-string v0, ""

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    const/4 v3, 0x4

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    const/4 v3, 0x0

    invoke-virtual {v1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetTopBrand()Ljava/util/Map$Entry;

    move-result-object v1

    const/4 v3, 0x2

    if-eqz v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v3, 0x5

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    const-string v0, " ("

    const/4 v3, 0x6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 v3, 0x6

    return-object v0

    const/4 v2, 0x4
.end method

.method public GetGateWayInfo()Ljava/lang/String;
    .locals 3

    const/4 v2, 0x6

    const-string v0, ""

    const/4 v2, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    const-string v0, " "

    const/4 v2, 0x2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0

    const/4 v1, 0x6
.end method

.method public declared-synchronized GetIsPro()Z
    .locals 3

    monitor-enter p0

    :try_start_0
    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x6

    const/4 v1, 0x1

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    const/4 v2, 0x7

    :cond_0
    :try_start_1
    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    const/4 v2, 0x3

    iget-boolean v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_bExpired:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v2, 0x2

    if-eqz v0, :cond_1

    const/4 v2, 0x7

    monitor-exit p0

    return v1

    const/4 v1, 0x6

    :cond_1
    const/4 v2, 0x5

    const/4 v0, 0x1

    const/4 v2, 0x6

    monitor-exit p0

    const/4 v2, 0x1

    return v0

    const/4 v0, 0x3

    :catchall_0
    move-exception v0

    const/4 v2, 0x6

    monitor-exit p0

    const/4 v2, 0x5

    throw v0
.end method

.method public GetIsRoot()Z
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_lock:Ljava/lang/Object;

    const/4 v2, 0x7

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bIsRoot:Z

    const/4 v2, 0x7

    monitor-exit v0

    return v1

    const/4 v0, 0x0

    :catchall_0
    move-exception v1

    const/4 v2, 0x5

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public GetNetworkInfo()Ljava/lang/String;
    .locals 4

    const-string v0, ""

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x4

    if-eqz v1, :cond_0

    const/4 v3, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "GATEWAY: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    const-string v0, "  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeGateways:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 v3, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeMyself:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x4

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x5

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    const-string v0, "MY DEVICE: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeMyself:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x7

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    const-string v0, " "

    const/4 v3, 0x0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeMyself:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x5

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    const-string v0, " "

    const/4 v3, 0x3

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_NodeMyself:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    if-eqz v1, :cond_2

    const/4 v3, 0x3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    const-string v0, "Total users: "

    const/4 v3, 0x2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    const/4 v3, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetCount()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetTopBrand()Ljava/util/Map$Entry;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    const/4 v3, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "TOP BRAND: "

    const/4 v3, 0x6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x2

    check-cast v0, Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    const-string v0, " Count: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x7

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    const/4 v3, 0x0

    return-object v0

    const/4 v3, 0x3
.end method

.method public declared-synchronized GetProAccount()Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x3

    monitor-exit p0

    const/4 v1, 0x1

    return-object v0

    const/4 v1, 0x4

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public GetUserCount()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->getNodesCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    const/4 v0, 0x3
.end method

.method public IntCommander(II)V
    .locals 2

    const/4 v1, 0x0

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    const/4 v1, 0x6

    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    iput p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v1, 0x2

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public IptablesON_OFF(Z)V
    .locals 1

    const/4 v0, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->Iptables_list()V

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x5
.end method

.method public Iptables_list()V
    .locals 4

    const/4 v3, 0x2

    const-string v0, "iptables"

    const/4 v3, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    const-string v0, " --list\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x5

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public IsSuEnabled()Z
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string v1, "netcut"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x5

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chmod 755"

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    const/4 v3, 0x2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    const/4 v1, 0x1

    const/4 v3, 0x4

    const/4 v2, 0x5

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(Ljava/lang/String;ZI)Z

    move-result v0

    const/4 v3, 0x4

    return v0

    const/4 v2, 0x5
.end method

.method public KeepAlive()V
    .locals 3

    const/4 v2, 0x5

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    const/16 v1, 0x18

    iput v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iput v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    const/4 v2, 0x7

    return-void

    const/4 v2, 0x3
.end method

.method public KillNetCut()V
    .locals 4

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string v1, "netcut"

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x3

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->GetProcessArray(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v3, 0x6

    const/4 v1, 0x0

    :goto_0
    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x3

    if-ge v1, v2, :cond_0

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x4

    check-cast v2, Lcom/arcai/netcut/JProcess;

    const/4 v3, 0x3

    invoke-static {v2}, Lcom/arcai/netcut/JProcessList;->KillProcess(Lcom/arcai/netcut/JProcess;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    const/4 v2, 0x6

    :cond_0
    nop

    return-void

    const/4 v1, 0x6
.end method

.method public Login(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x7

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLogin;

    const/4 v1, 0x4

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLogin;-><init>()V

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLogin;->m_sUser:Ljava/lang/String;

    iput-object p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLogin;->m_sPass:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    return-void

    const/4 v0, 0x0
.end method

.method public LoginGoogle(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLoginGoogle;

    const/4 v1, 0x5

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLoginGoogle;-><init>()V

    const/4 v1, 0x6

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLoginGoogle;->m_sIDToken:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public NodeBlackList([BZ)V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessageObject(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v0

    check-cast v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->OnNullMessage()V

    const/4 v2, 0x5

    return-void

    const/4 v0, 0x2

    :cond_0
    const/4 v1, 0x3

    const/4 v2, 0x7

    invoke-virtual {v0, p1, v1, p2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMacOnOff;->SetValue([BIZ)V

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v1, 0x4
.end method

.method public NodeName([BLjava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;-><init>()V

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sMacBuf:[B

    iput-object p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSetName;->m_sHostname:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    return-void

    const/4 v1, 0x1
.end method

.method public NodeSpeed(Lcom/arcai/netcut/JNetWorkNode2;I)V
    .locals 2

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->UpdateGateWay()V

    if-eqz p1, :cond_0

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;-><init>()V

    iget-object p1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_sMacBuf:[B

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_sMacBuf:[B

    const/4 v1, 0x4

    const/4 p1, 0x1

    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nID:I

    const/4 v1, 0x2

    iput p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMAC_ID_INTValue;->m_nValue:I

    const/4 v1, 0x3

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    goto :goto_0

    const/4 v0, 0x0

    :cond_0
    const/4 v1, 0x1

    new-instance p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v1, 0x6

    invoke-direct {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    const/4 v1, 0x0

    const/16 v0, 0xd

    iput v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    iput p2, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x1
.end method

.method public NotifyUIMessageNoTimeOut(Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JNetCutDriver2$1;-><init>(Lcom/arcai/netcut/JNetCutDriver2;)V

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x0
.end method

.method public ReloadLoginInfo()V
    .locals 3

    const/4 v2, 0x1

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x6

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    const/16 v1, 0x10

    iput v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v1, 0x0

    const/4 v1, 0x1

    iput v1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public Schedule(Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 1

    iget-object p1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_GroundSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    const/4 v0, 0x4

    invoke-direct {p0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public SearchName(Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x5

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v1, 0x3

    :cond_0
    const/4 v1, 0x0

    invoke-static {p1}, Lcom/arcai/netcut/tools2;->isIpAddress(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x5

    if-nez v0, :cond_1

    nop

    return-void

    const/4 v0, 0x0

    :cond_1
    const/4 v1, 0x5

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;

    const/4 v1, 0x3

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;-><init>()V

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_sMessage:Ljava/lang/String;

    const/4 p1, 0x2

    const/4 p1, 0x1

    iput p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageTypeMessage;->m_nMessageType:I

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    return-void

    const/4 v0, 0x1
.end method

.method public SetContext(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 3

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nLastScanTime:J

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_DevManager:Lcom/arcai/netcut/JDeviceManager2;

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JDeviceManager2;->SetMainContext(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public SetIsRoot(Z)V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_lock:Ljava/lang/Object;

    const/4 v1, 0x0

    monitor-enter v0

    :try_start_0
    iput-boolean p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bIsRoot:Z

    monitor-exit v0

    const/4 v1, 0x7

    return-void

    const/4 v0, 0x7

    :catchall_0
    move-exception p1

    const/4 v1, 0x2

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public Sniff(Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->ResetNetworkNodes()V

    const/4 v1, 0x5

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;

    const/4 v1, 0x6

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;-><init>()V

    const/4 v1, 0x7

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v1, 0x7

    :cond_0
    const/4 v1, 0x6

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageSniffDevice;->m_sDevName:Ljava/lang/String;

    if-nez v0, :cond_1

    const/4 v1, 0x4

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->OnNullMessage()V

    nop

    return-void

    const/4 v1, 0x4

    :cond_1
    const/4 v1, 0x6

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public SocketReaderThreadRun()V
    .locals 5

    const/4 v4, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->ResetNetworkNodes()V

    const/4 v0, 0x6

    const/4 v0, 0x1

    :try_start_0
    const/4 v4, 0x1

    new-instance v1, Ljava/io/DataInputStream;

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v4, 0x1

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/4 v4, 0x1

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageFactory:Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;

    const/4 v4, 0x5

    invoke-virtual {v2, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageFactory;->GetMessage(Ljava/io/DataInputStream;)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    :try_start_1
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->setLastKeepAlive()V

    iget-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    const/4 v4, 0x0

    invoke-interface {v3, v2}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_0

    const/4 v0, 0x0

    :catch_0
    move-exception v2

    :try_start_2
    const/4 v4, 0x7

    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    const/4 v4, 0x3

    :cond_1
    const/4 v4, 0x1

    iget v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nBadMessageCount:I

    const/4 v4, 0x0

    add-int/2addr v2, v0

    iput v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nBadMessageCount:I

    iget v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nBadMessageCount:I

    const/4 v4, 0x5

    const/4 v3, 0x2

    if-le v2, v3, :cond_0

    const/4 v4, 0x6

    iget v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nConnectionResetCount:I

    add-int/2addr v1, v0

    const/4 v4, 0x1

    iput v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nConnectionResetCount:I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_1

    const/4 v0, 0x3

    :catch_1
    move-exception v1

    const/4 v4, 0x4

    invoke-virtual {v1}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    const/4 v4, 0x6

    goto :goto_1

    const/4 v1, 0x1

    :catch_2
    move-exception v1

    const/4 v4, 0x3

    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    :catch_3
    :goto_1
    const/4 v4, 0x6

    iget v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nConnectionResetCount:I

    const/4 v4, 0x1

    if-le v1, v0, :cond_2

    const/4 v4, 0x4

    iget-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bForceExtractDone:Z

    const/4 v4, 0x2

    if-nez v1, :cond_2

    const/4 v4, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->forceExtractNetcut()Z

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bForceExtractDone:Z

    :cond_2
    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->StartClientNet()V

    nop

    return-void

    const/4 v1, 0x0
.end method

.method public SocketWriterThreadRun()V
    .locals 6

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v5, 0x7

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v0, 0x0

    :cond_0
    const/4 v5, 0x1

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/DataOutputStream;

    const/4 v5, 0x3

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3

    :goto_0
    :try_start_1
    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x5

    check-cast v2, Ljava/nio/ByteBuffer;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_3

    :try_start_2
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    const/4 v5, 0x4

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    const/4 v5, 0x4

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

    const/4 v3, 0x4

    :catch_0
    move-object v0, v2

    goto :goto_1

    const/4 v0, 0x1

    :catch_1
    move-exception v0

    move-object v1, v0

    move-object v1, v0

    move-object v0, v2

    move-object v0, v2

    goto :goto_2

    const/4 v2, 0x0

    :catch_2
    move-exception v1

    :try_start_3
    const/4 v5, 0x4

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    const/4 v1, 0x0

    :catch_3
    :goto_1
    if-eqz v0, :cond_1

    :try_start_4
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    const/4 v5, 0x5

    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_6

    goto :goto_3

    const/4 v3, 0x4

    :catch_4
    move-exception v1

    :goto_2
    const/4 v5, 0x1

    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    const/4 v5, 0x7

    if-eqz v0, :cond_1

    :try_start_5
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    const/4 v5, 0x1

    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_3

    const/4 v2, 0x4

    :catch_5
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :catch_6
    :cond_1
    :goto_3
    return-void

    const/4 v3, 0x0
.end method

.method public SocketWriterThreadRun2()V
    .locals 6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    const/4 v5, 0x1

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v2, 0x7

    :cond_0
    const/4 v5, 0x2

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const/4 v5, 0x4

    invoke-virtual {v1}, Lcom/arcai/netcut/JActionManager2;->Init()V

    new-instance v1, Ljava/io/DataOutputStream;

    const/4 v5, 0x2

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_SocketClient:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3

    :goto_0
    :try_start_1
    const/4 v5, 0x5

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_3

    :try_start_2
    const/4 v5, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    invoke-virtual {v0, v2}, Lcom/arcai/netcut/JActionManager2;->IsPassMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v5, 0x6

    invoke-virtual {v2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->WriteBuffer()Z

    const/4 v5, 0x1

    iget-object v0, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iget-object v3, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    const/4 v5, 0x5

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    const/4 v5, 0x2

    iget-object v4, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->m_MemberBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    const/4 v5, 0x7

    invoke-virtual {v1, v0, v3, v4}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_1
    move-object v0, v2

    const/4 v5, 0x7

    goto :goto_0

    const/4 v3, 0x3

    :catch_0
    move-object v0, v2

    const/4 v5, 0x0

    goto :goto_1

    const/4 v0, 0x2

    :catch_1
    move-exception v0

    const/4 v5, 0x1

    goto :goto_2

    const/4 v5, 0x0

    :catch_2
    move-exception v1

    :try_start_3
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    const/4 v5, 0x6

    :catch_3
    :goto_1
    if-eqz v0, :cond_2

    :try_start_4
    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_6

    goto :goto_3

    const/4 v3, 0x7

    :catch_4
    move-exception v1

    move-object v2, v0

    move-object v2, v0

    move-object v0, v1

    :goto_2
    const/4 v5, 0x5

    const-string v1, "WRITE MESSAGE"

    const/4 v5, 0x7

    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x6

    const-string v4, "Write message failed"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x5

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v5, 0x5

    if-eqz v2, :cond_2

    :try_start_5
    const/4 v5, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const/4 v5, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/JActionManager2;->Init()V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    const/4 v5, 0x5

    invoke-interface {v0, v2}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_5

    const/4 v5, 0x7

    goto :goto_3

    const/4 v2, 0x7

    :catch_5
    move-exception v0

    const/4 v5, 0x0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :catch_6
    :cond_2
    :goto_3
    const/4 v5, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/JNetCutDriver2;->CloseSocket()V

    nop

    return-void

    const/4 v5, 0x6
.end method

.method public UpdateGateWay()V
    .locals 4

    const/4 v3, 0x0

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bSendGateway:Z

    const/4 v3, 0x2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {v0}, Lcom/arcai/netcut/tools2;->getGatewayIp(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v3, 0x3

    invoke-direct {v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    const/16 v2, 0x12

    const/4 v3, 0x2

    iput v2, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    const/4 v3, 0x7

    iput v0, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v3, 0x4

    invoke-direct {p0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    const/4 v3, 0x3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bSendGateway:Z

    :cond_0
    nop

    return-void

    const/4 v1, 0x5
.end method

.method public UpdateLocation(Landroid/location/Location;Landroid/location/Address;)V
    .locals 2

    new-instance v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;

    invoke-direct {v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;-><init>()V

    const/4 v1, 0x0

    iput-object p1, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_Location:Landroid/location/Location;

    iput-object p2, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageLocation;->m_Address:Landroid/location/Address;

    const/4 v1, 0x2

    invoke-direct {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->AddAction(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    const/4 v1, 0x7

    return-void

    const/4 v1, 0x7
.end method

.method public declared-synchronized UpdateProAcc(Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;)V
    .locals 2

    const/4 v1, 0x3

    monitor-enter p0

    :try_start_0
    const/4 v1, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ProAccount:Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2$5;

    const/4 v1, 0x1

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JNetCutDriver2$5;-><init>(Lcom/arcai/netcut/JNetCutDriver2;)V

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    nop

    return-void

    const/4 v1, 0x7

    :catchall_0
    move-exception p1

    const/4 v1, 0x7

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized errorLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const/4 v4, 0x0

    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/io/File;

    const/4 v4, 0x7

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const/4 v4, 0x7

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NetCutDriver-debug-error.log"

    const/4 v4, 0x3

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x5

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x3

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->getSettings()Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v4, 0x2

    const-string v2, "PREF_DEBUG_ERROR_LOGGING"

    const/4 v3, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v0, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    new-instance v0, Ljava/io/BufferedWriter;

    const/4 v4, 0x0

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    const/4 v4, 0x1

    invoke-virtual {v0, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, 0x4

    goto :goto_0

    const/4 v0, 0x3

    :catch_0
    move-exception v0

    :try_start_2
    const/4 v4, 0x5

    const-string v1, "JNetCutDriver2"

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v4, 0x1

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    nop

    return-void

    const/4 v3, 0x7

    :catchall_0
    move-exception p1

    const/4 v4, 0x5

    monitor-exit p0

    const/4 v4, 0x4

    throw p1
.end method

.method public declared-synchronized errorLogging(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 6

    monitor-enter p0

    :try_start_0
    const-string v0, "Unknown error."

    const/4 v5, 0x5

    const-string v1, "Unknown trace."

    const/4 v5, 0x1

    new-instance v2, Ljava/io/File;

    const/4 v5, 0x1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const-string v4, "NetCutDriver-debug-error.log"

    const/4 v5, 0x4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    if-eqz p2, :cond_2

    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v5, 0x1

    if-nez v1, :cond_0

    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x2

    goto :goto_0

    const/4 v1, 0x4

    :cond_0
    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x2

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    const/4 v5, 0x4

    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    const/4 v5, 0x7

    invoke-virtual {p2, v3}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x6

    iget-object p2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lcom/arcai/netcut/JNetCutDriver2;->getSettings()Landroid/content/SharedPreferences;

    move-result-object p2

    const/4 v5, 0x4

    const-string v3, "PREF_DEBUG_ERROR_LOGGING"

    const/4 v4, 0x0

    invoke-interface {p2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x3

    const/4 v3, 0x1

    if-ne p2, v3, :cond_2

    :try_start_1
    new-instance p2, Ljava/io/FileWriter;

    invoke-direct {p2, v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    new-instance v2, Ljava/io/BufferedWriter;

    invoke-direct {v2, p2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v2, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const/4 v5, 0x2

    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x3

    goto :goto_1

    const/4 v2, 0x5

    :catch_0
    move-exception p2

    :try_start_2
    const/4 v5, 0x7

    const-string v2, "JNetCutDriver2"

    invoke-virtual {p2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v5, 0x0

    invoke-static {v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->setLastError(Ljava/lang/String;)V

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v5, 0x5

    monitor-exit p0

    nop

    return-void

    const/4 v4, 0x3

    :catchall_0
    move-exception p1

    const/4 v5, 0x0

    monitor-exit p0

    const/4 v5, 0x2

    throw p1
.end method

.method public extractBinary(ILjava/lang/String;ZIZ)V
    .locals 6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x5

    invoke-virtual {v0, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x5

    new-instance v1, Ljava/io/File;

    const/4 v5, 0x5

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x2

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v5, 0x1

    const/4 v2, 0x0

    const/4 v5, 0x7

    const/4 v3, 0x1

    const/4 v5, 0x3

    if-nez v1, :cond_0

    :catch_0
    :goto_0
    const/4 v5, 0x5

    move p5, v3

    goto :goto_1

    const/4 v0, 0x1

    :cond_0
    const/4 v5, 0x5

    if-eqz p3, :cond_1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x4

    const-string v1, "chmod 755 "

    const/4 v5, 0x0

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v5, 0x1

    invoke-static {v2, p3, v3}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v5, 0x4

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -v"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :try_start_0
    invoke-static {p3}, Lcom/arcai/netcut/tools;->execCmd(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "[^\\d]"

    const-string v4, ""

    const/4 v5, 0x4

    invoke-virtual {p3, v1, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v5, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-ge p3, p4, :cond_1

    goto :goto_0

    const/4 v4, 0x4

    :cond_1
    :goto_1
    const/4 v5, 0x7

    if-nez p5, :cond_2

    nop

    return-void

    const/4 v1, 0x5

    :cond_2
    new-instance p3, Lcom/arcai/netcut/JProcessList;

    invoke-direct {p3}, Lcom/arcai/netcut/JProcessList;-><init>()V

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->GetProcess(Ljava/lang/String;)I

    move-result p3

    const/4 v5, 0x3

    if-lez p3, :cond_3

    const/4 v5, 0x2

    invoke-static {p3}, Lcom/arcai/netcut/JProcessList;->KillProcess(I)Z

    :cond_3
    iget-object p3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p3}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const/4 v5, 0x7

    invoke-virtual {p3, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    const/4 p3, 0x7

    const/4 p3, 0x0

    const/4 v5, 0x7

    const/16 p4, 0x400

    const/4 v5, 0x5

    new-array p4, p4, [B

    :try_start_1
    iget-object p5, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p5, p2, v2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p5
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    const/4 v5, 0x6

    invoke-virtual {p1, p4}, Ljava/io/InputStream;->read([B)I

    move-result p3

    const/4 v5, 0x1

    if-lez p3, :cond_4

    invoke-virtual {p5, p4, v2, p3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v5, 0x0

    goto :goto_2

    const/4 v0, 0x4

    :catch_1
    move-object p5, p3

    move-object p5, p3

    :catch_2
    :cond_4
    const/4 v5, 0x7

    if-eqz p5, :cond_5

    :try_start_3
    invoke-virtual {p5}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x1

    const-string p3, "chmod 755 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    iget-object p3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x2

    invoke-virtual {p3, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 v5, 0x5

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v5, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x0

    invoke-static {v2, p1, v3}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    nop

    return-void

    const/4 v5, 0x2
.end method

.method public extractBinary2(ILjava/lang/String;Z)V
    .locals 6

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {v0, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v5, 0x1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x7

    new-instance v1, Ljava/io/File;

    const/4 v5, 0x4

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v5, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x7

    const/4 v3, 0x0

    const/4 v5, 0x5

    if-nez v1, :cond_0

    move p3, v2

    move p3, v2

    goto :goto_0

    const/4 v5, 0x7

    :cond_0
    const/4 v5, 0x3

    if-eqz p3, :cond_1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chmod 755 "

    const/4 v5, 0x6

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    const-string v1, "\n"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, p3, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    :cond_1
    const/4 v5, 0x1

    move p3, v3

    move p3, v3

    :goto_0
    const/4 v5, 0x1

    if-nez p3, :cond_2

    nop

    return-void

    const/4 v1, 0x0

    :cond_2
    const/4 v5, 0x1

    new-instance p3, Lcom/arcai/netcut/JProcessList;

    invoke-direct {p3}, Lcom/arcai/netcut/JProcessList;-><init>()V

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->GetProcess(Ljava/lang/String;)I

    move-result p3

    const/4 v5, 0x0

    if-lez p3, :cond_3

    const/4 v5, 0x3

    invoke-static {p3}, Lcom/arcai/netcut/JProcessList;->KillProcess(I)Z

    :cond_3
    iget-object p3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p3}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const/4 v5, 0x5

    invoke-virtual {p3, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    const/4 v5, 0x6

    const/4 p3, 0x0

    const/16 v0, 0x400

    const/4 v5, 0x2

    new-array v0, v0, [B

    :try_start_0
    const/4 v5, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v4, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {v1, p2, v3}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    :try_start_1
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result p3

    const/4 v5, 0x3

    if-lez p3, :cond_4

    invoke-virtual {v1, v0, v3, p3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v5, 0x3

    goto :goto_1

    const/4 v0, 0x7

    :catch_0
    move-object v1, p3

    move-object v1, p3

    :catch_1
    :cond_4
    const/4 v5, 0x2

    if-eqz v1, :cond_5

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "chmod 755 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x5

    iget-object p3, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x0

    invoke-virtual {p3, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v5, 0x2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x7

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    nop

    return-void

    const/4 v2, 0x5
.end method

.method public declared-synchronized getNodesCount()I
    .locals 2

    const/4 v1, 0x5

    monitor-enter p0

    :try_start_0
    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetCount()I

    move-result v0

    const/4 v1, 0x2

    iput v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nNodeCount:I

    const/4 v1, 0x3

    iget v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_nNodeCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 v1, 0x3

    return v0

    const/4 v0, 0x2

    :catchall_0
    move-exception v0

    const/4 v1, 0x2

    monitor-exit p0

    const/4 v1, 0x5

    throw v0
.end method

.method public getSettings()Landroid/content/SharedPreferences;
    .locals 2

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v1, 0x7

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    const/4 v1, 0x0
.end method

.method public init(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->SetContext(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    const/4 v2, 0x2

    invoke-static {}, Lcom/arcai/netcut/tools;->InitIconList()V

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    const/16 v0, 0x400

    const/4 v2, 0x1

    if-nez p1, :cond_0

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v2, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_WriterMessages:Ljava/util/concurrent/BlockingQueue;

    :cond_0
    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageQueue:Ljava/util/concurrent/BlockingQueue;

    if-nez p1, :cond_1

    const/4 v2, 0x6

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageQueue:Ljava/util/concurrent/BlockingQueue;

    :cond_1
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    if-nez p1, :cond_2

    const/4 v2, 0x1

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v2, 0x2

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_MessageQueue2:Ljava/util/concurrent/BlockingQueue;

    :cond_2
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    if-nez p1, :cond_3

    const/4 v2, 0x0

    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v2, 0x6

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ActoionQueue:Ljava/util/concurrent/BlockingQueue;

    :cond_3
    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v2, 0x7

    const/4 v0, 0x1

    const/4 v2, 0x7

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string v1, "wifi"

    invoke-virtual {p1, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/net/wifi/WifiManager;

    const/4 v2, 0x2

    const-string v1, "multicastLock"

    const/4 v2, 0x2

    invoke-virtual {p1, v1}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object p1

    const/4 v2, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v2, 0x6

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_netcardlock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    :cond_4
    const/4 v2, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    const/4 v2, 0x2

    if-nez p1, :cond_5

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->IptablesON_OFF(Z)V

    const/4 v2, 0x5

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-direct {p1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;-><init>()V

    const/4 v2, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    const/4 v2, 0x1

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-direct {p1, v0}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_options:Lcom/arcai/netcut/JExpandListView/JOptionItemManager;

    const/4 v2, 0x3

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;

    const/4 v2, 0x3

    invoke-direct {p1}, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_blacklist:Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;

    const/4 v2, 0x4

    new-instance p1, Ljava/util/HashMap;

    const/4 v2, 0x4

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_Woker_users:Ljava/util/HashMap;

    const/4 v2, 0x4

    new-instance p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x2

    invoke-direct {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/16 v0, 0xd

    const/4 v2, 0x7

    iput v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nID:I

    iget-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v0, 0x1

    const/4 v0, 0x4

    const/4 v2, 0x6

    iput v0, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v2, 0x5

    new-instance p1, Lcom/arcai/netcut/JNetCutDriver2$InitThread;

    invoke-direct {p1, p0, p0}, Lcom/arcai/netcut/JNetCutDriver2$InitThread;-><init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetCutDriver2;)V

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutDriver2$InitThread;->start()V

    :cond_5
    return-void

    const/4 v1, 0x1
.end method

.method public onNoRoot()V
    .locals 5

    const/4 v4, 0x7

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bHasWarnedNoRoot:Z

    const/4 v1, 0x0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v4, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const/4 v4, 0x2

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_Context:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x5

    const v3, 0x7f0d007d

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    :cond_0
    const/4 v0, 0x1

    const/4 v4, 0x5

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bHasWarnedNoRoot:Z

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->SetIsRoot(Z)V

    return-void

    const/4 v4, 0x6
.end method

.method public onRoot()V
    .locals 2

    const/4 v1, 0x3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2;->m_bHasWarnedRoot:Z

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JNetCutDriver2;->SetIsRoot(Z)V

    return-void

    const/4 v1, 0x1
.end method

.method public setLastError(Ljava/lang/String;)V
    .locals 1

    sput-object p1, Lcom/arcai/netcut/JNetCutDriver2;->m_sLastError:Ljava/lang/String;

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x5
.end method
