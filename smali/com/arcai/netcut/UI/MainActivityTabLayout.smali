.class public Lcom/arcai/netcut/UI/MainActivityTabLayout;
.super Landroid/support/v7/app/AppCompatActivity;

# interfaces
.implements Lcom/arcai/netcut/Tools/SimpleLocation$Listener;
.implements Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;,
        Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;
    }
.end annotation


# static fields
.field static final MSG_DISMISS_DIALOG:I = 0x0

.field static final MY_PERMISSIONS_LOCATION:I = 0x1

.field static final PENDING_ACTION_ID_MEMBER_SETTING:I = 0x2

.field static final PENDING_ACTION_ID_WINFREE_PRO:I = 0x1

.field static final RC_REQUEST:I = 0x2711

.field static final SKU_INFINITE_MONTHLY:Ljava/lang/String; = "netcut_monthly"

.field static final SKU_INFINITE_YEARLY:Ljava/lang/String; = "netcut_yearly"

.field static final SKU_ONE_TIME_ONEMONTH:Ljava/lang/String; = "netcut_one_time_1month_membership"

.field static final SKU_ONE_TIME_ONEYEAR:Ljava/lang/String; = "netcut_one_time_1year_membership"

.field static final TAG:Ljava/lang/String; = "Netcut"

.field static final TIME_OUT:I = 0x1b58


# instance fields
.field private location:Lcom/arcai/netcut/Tools/SimpleLocation;

.field private mAlertDialog:Landroid/app/AlertDialog;

.field mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

.field mAutoRenewEnabled:Z

.field mBlastWifiConnected:Z

.field mBroadcastReceiver:Lcom/arcai/netcut/util/IabBroadcastReceiver;

.field private mBroadcastReceiverNetworkInfo:Landroid/content/BroadcastReceiver;

.field mConsumeFinishedListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;

.field mFirstChoiceSku:Ljava/lang/String;

.field mGotInventoryListener:Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;

.field private mHandler:Landroid/os/Handler;

.field mHelper:Lcom/arcai/netcut/util/IabHelper;

.field mInfiniteGasSku:Ljava/lang/String;

.field mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

.field mPurchaseFinishedListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

.field mSecondChoiceSku:Ljava/lang/String;

.field mShowAd:Z

.field mSubscribedToInfiniteGas:Z

.field m_ProgressDialog:Landroid/app/ProgressDialog;

.field m_SSIDLocation:Landroid/location/Location;

.field m_TextStatus:Landroid/widget/TextView;

.field m_bGetSupport:Z

.field private m_bStoreOK:Z

.field m_nLastAdCount:I

.field m_nLastDisplayAd:J

.field m_nPendingAction:I

.field m_sLastConnectedSSID:Ljava/lang/String;

.field m_sLastMessage:Ljava/lang/String;

.field m_sUrl2Open:Ljava/lang/String;

.field m_viewPager:Landroid/support/v4/view/ViewPager;

.field mbHostFileChanged:Z

.field mnAdQuitOnTimer:J

.field public netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

.field wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    const/4 v4, 0x3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBlastWifiConnected:Z

    const/4 v4, 0x4

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mnAdQuitOnTimer:J

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mShowAd:Z

    const/4 v3, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    iput-boolean v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mbHostFileChanged:Z

    const/4 v4, 0x5

    iput v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nPendingAction:I

    iput-wide v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nLastDisplayAd:J

    const/4 v4, 0x2

    iput v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nLastAdCount:I

    iput-boolean v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_bGetSupport:Z

    const-string v0, ""

    const/4 v4, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mInfiniteGasSku:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mFirstChoiceSku:Ljava/lang/String;

    const-string v0, ""

    const/4 v4, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mSecondChoiceSku:Ljava/lang/String;

    iput-boolean v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mSubscribedToInfiniteGas:Z

    const/4 v4, 0x0

    iput-boolean v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAutoRenewEnabled:Z

    const/4 v4, 0x6

    const-string v0, ""

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sUrl2Open:Ljava/lang/String;

    const/4 v4, 0x3

    const-string v0, ""

    const/4 v4, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    iput-boolean v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_bStoreOK:Z

    const/4 v4, 0x0

    const-string v0, ""

    const/4 v4, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastConnectedSSID:Ljava/lang/String;

    nop

    return-void

    const/4 v2, 0x7
.end method

.method private OnWifiChanged(Landroid/net/NetworkInfo;)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    const/4 v0, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBlastWifiConnected:Z

    const/4 v2, 0x1

    if-nez p1, :cond_0

    const/4 v2, 0x3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->GetLocation(Z)Z

    const/4 v2, 0x1

    const/4 p1, 0x1

    const/4 v2, 0x0

    iput-boolean p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBlastWifiConnected:Z

    :cond_0
    const/4 v2, 0x4

    const-string p1, "wifi"

    const/4 v2, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    const/4 v2, 0x4

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v0

    sget-object v1, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastConnectedSSID:Ljava/lang/String;

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x5

    if-eqz p1, :cond_2

    const/4 v2, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutDriver2;->UpdateGateWay()V

    goto :goto_0

    const/4 v1, 0x7

    :cond_1
    const-string p1, "netcut"

    const/4 v2, 0x2

    const-string v1, "WIFI Disconncted\n"

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x5

    iget-boolean p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBlastWifiConnected:Z

    if-eqz p1, :cond_2

    const/4 v2, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBlastWifiConnected:Z

    :cond_2
    :goto_0
    nop

    return-void

    const/4 v2, 0x4
.end method

.method private QueryLocation(I)V
    .locals 9

    const/4 v8, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v8, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->endUpdates()V

    const/4 v8, 0x0

    const/4 v0, 0x0

    const/4 v8, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    :cond_0
    const/4 v8, 0x1

    packed-switch p1, :pswitch_data_0

    const/4 v8, 0x4

    goto :goto_0

    const/4 v2, 0x4

    :pswitch_0
    const/4 v8, 0x5

    new-instance p1, Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v8, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x7

    const-wide/32 v5, 0x927c0

    const-wide/32 v5, 0x927c0

    const/4 v8, 0x2

    const/4 v7, 0x0

    move-object v1, p1

    move-object v2, p0

    move-object v2, p0

    const/4 v8, 0x2

    invoke-direct/range {v1 .. v7}, Lcom/arcai/netcut/Tools/SimpleLocation;-><init>(Landroid/content/Context;ZZJZ)V

    const/4 v8, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v8, 0x3

    goto :goto_0

    const/4 v4, 0x2

    :pswitch_1
    new-instance p1, Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v8, 0x3

    invoke-direct {p1, p0}, Lcom/arcai/netcut/Tools/SimpleLocation;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    goto :goto_0

    const/4 v3, 0x2

    :pswitch_2
    new-instance p1, Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v8, 0x4

    const/4 v0, 0x1

    const/4 v8, 0x0

    invoke-direct {p1, p0, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;-><init>(Landroid/content/Context;Z)V

    const/4 v8, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    :goto_0
    const/4 v8, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    if-eqz p1, :cond_1

    :try_start_0
    const/4 v8, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v8, 0x6

    invoke-virtual {p1, p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->setListener(Lcom/arcai/netcut/Tools/SimpleLocation$Listener;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v8, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->beginUpdates()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void

    const/4 v6, 0x1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic access$000(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Landroid/app/AlertDialog;
    .locals 1

    iget-object p0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAlertDialog:Landroid/app/AlertDialog;

    return-object p0

    const/4 v0, 0x1
.end method

.method static synthetic access$002(Lcom/arcai/netcut/UI/MainActivityTabLayout;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAlertDialog:Landroid/app/AlertDialog;

    return-object p1

    const/4 v0, 0x4
.end method

.method static synthetic access$100(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 1

    invoke-direct {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->requestNewInterstitial()V

    return-void

    const/4 v0, 0x5
.end method

.method static synthetic access$200(Lcom/arcai/netcut/UI/MainActivityTabLayout;Landroid/net/NetworkInfo;)V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnWifiChanged(Landroid/net/NetworkInfo;)V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method static synthetic access$300(Lcom/arcai/netcut/UI/MainActivityTabLayout;I)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->QueryLocation(I)V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method static synthetic access$400(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Lcom/arcai/netcut/Tools/SimpleLocation;
    .locals 1

    iget-object p0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    const/4 v0, 0x4

    return-object p0

    const/4 v0, 0x3
.end method

.method static synthetic access$402(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/Tools/SimpleLocation;)Lcom/arcai/netcut/Tools/SimpleLocation;
    .locals 1

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->location:Lcom/arcai/netcut/Tools/SimpleLocation;

    return-object p1

    const/4 v0, 0x1
.end method

.method private declared-synchronized closeLocation()V
    .locals 2

    monitor-enter p0

    :try_start_0
    new-instance v0, Lcom/arcai/netcut/UI/MainActivityTabLayout$11;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$11;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    nop

    return-void

    const/4 v0, 0x0

    :catchall_0
    move-exception v0

    const/4 v1, 0x4

    monitor-exit p0

    const/4 v1, 0x5

    throw v0
.end method

.method private getActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;
    .locals 3

    const/4 v2, 0x1

    new-instance v0, Landroid/content/ComponentName;

    const/4 v2, 0x7

    invoke-direct {v0, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/4 v2, 0x2

    const/high16 p2, 0x20000

    const/4 v1, 0x1

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1, v0, p2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x7

    return-object p1

    const/4 v1, 0x5

    :catch_0
    const/4 v2, 0x1

    return-object v1

    const/4 v1, 0x0

    :catch_1
    const/4 v2, 0x5

    return-object v1

    const/4 v1, 0x5
.end method

.method public static getApplicationFilePath(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v0, 0x6

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v0, 0x0

    :cond_0
    const/4 v0, 0x0

    const-string p0, "Couldn\'t retrieve ApplicationFilePath"

    return-object p0

    const/4 v0, 0x6
.end method

.method private requestNewInterstitial()V
    .locals 3

    new-instance v0, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    const/4 v2, 0x1

    const-string v1, "D021C2F095BF15B7F54EDC6A9134BC67"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    const/4 v2, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/ads/InterstitialAd;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    nop

    return-void

    const/4 v2, 0x5
.end method


# virtual methods
.method public Buy(Ljava/lang/String;)V
    .locals 8

    const/4 v7, 0x1

    const-string v5, ""

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v7, 0x7

    const/4 v6, 0x1

    const/4 v7, 0x6

    if-nez v0, :cond_0

    const/4 v7, 0x4

    move v0, v6

    move v0, v6

    const/4 v7, 0x4

    goto :goto_0

    const/4 v2, 0x0

    :cond_0
    const/4 v0, 0x0

    const/4 v0, 0x0

    :goto_0
    const/4 v7, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    if-eqz v1, :cond_1

    :try_start_0
    const/4 v7, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v7, 0x1

    const/16 v3, 0x2711

    iget-object v4, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mPurchaseFinishedListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    move-object v1, p0

    move-object v2, p1

    move-object v2, p1

    const/4 v7, 0x2

    invoke-virtual/range {v0 .. v5}, Lcom/arcai/netcut/util/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    nop

    return-void

    const/4 v0, 0x5

    :catch_0
    move-exception v0

    const/4 v7, 0x1

    const-string v1, "Netcut"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x4

    const-string v3, "Caught IOException: "

    const/4 v7, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x5

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x4

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    const/4 v2, 0x0

    :catch_1
    const/4 v7, 0x6

    const-string v0, "Error launching purchase flow. Another async operation in progress."

    const/4 v7, 0x2

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    :goto_1
    move v0, v6

    move v0, v6

    :cond_1
    if-eqz v0, :cond_3

    const/4 v7, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/16 v1, 0x19

    invoke-virtual {v0, v1, v6}, Lcom/arcai/netcut/JNetCutDriver2;->IntCommander(II)V

    :cond_2
    const/4 v7, 0x1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->BuyOnline(Ljava/lang/String;)V

    :cond_3
    nop

    return-void

    const/4 v3, 0x0
.end method

.method public BuyOnline(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v0, 0x5

    :cond_0
    const/4 v2, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->GetProAccount()Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    move-result-object v0

    if-nez v0, :cond_1

    nop

    return-void

    const/4 v1, 0x0

    :cond_1
    const/4 v2, 0x1

    const-string v1, "netcut_one_time_1year_membership"

    if-ne p1, v1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://api.arcai.com/netCut/billnetcut5.php?product=netcut_one_time_1year_membership&buyerid="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nAccountID:I

    const/4 v2, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    goto :goto_0

    const/4 v1, 0x3

    :cond_2
    const/4 v2, 0x1

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://api.arcai.com/netCut/billnetcut5.php?product=netcut_one_time_1month_membership&buyerid="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;->m_nAccountID:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v2, 0x2

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v2, 0x7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->startActivity(Landroid/content/Intent;)V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public Dlg_Show_ADMessage()V
    .locals 0

    return-void
.end method

.method ExtendUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, p1, p2, p3}, Lcom/arcai/netcut/JNetCutDriver2;->ExtendUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    return-void

    const/4 v0, 0x5
.end method

.method ExtendUserThisMonth()V
    .locals 1

    return-void

    const/4 v0, 0x1
.end method

.method public GetLocation(Z)Z
    .locals 4

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const/4 v3, 0x7

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x6

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x3

    if-nez v0, :cond_0

    const/4 v3, 0x3

    new-instance p1, Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;

    const/4 v3, 0x1

    invoke-direct {p1, p0, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return v1

    const/4 v2, 0x7

    :cond_0
    const/4 v3, 0x6

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    const/4 v3, 0x2

    new-array p1, p1, [Ljava/lang/String;

    const/4 v3, 0x6

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    const/4 v3, 0x2

    aput-object v2, p1, v0

    const/4 v3, 0x2

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    aput-object v2, p1, v1

    const/4 v3, 0x3

    invoke-static {p0, p1, v1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :cond_1
    return v0

    const/4 v1, 0x4
.end method

.method public declared-synchronized GetPendingAction()I
    .locals 2

    const/4 v1, 0x0

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nPendingAction:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x7

    monitor-exit p0

    return v0

    const/4 v0, 0x1

    :catchall_0
    move-exception v0

    const/4 v1, 0x6

    monitor-exit p0

    const/4 v1, 0x0

    throw v0
.end method

.method public declared-synchronized HideAd()V
    .locals 2

    const/4 v1, 0x5

    monitor-enter p0

    :try_start_0
    const/4 v1, 0x4

    new-instance v0, Lcom/arcai/netcut/UI/MainActivityTabLayout$8;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$8;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x6

    monitor-exit p0

    nop

    return-void

    const/4 v1, 0x1

    :catchall_0
    move-exception v0

    monitor-exit p0

    const/4 v1, 0x0

    throw v0
.end method

.method public declared-synchronized IsAdShowing()Z
    .locals 2

    monitor-enter p0

    :try_start_0
    const/4 v1, 0x4

    iget-boolean v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mShowAd:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 v1, 0x7

    return v0

    const/4 v0, 0x0

    :catchall_0
    move-exception v0

    const/4 v1, 0x4

    monitor-exit p0

    const/4 v1, 0x1

    throw v0
.end method

.method public declared-synchronized OnAccountUpdate()V
    .locals 2

    monitor-enter p0

    :try_start_0
    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v1, 0x6

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x3

    if-nez v0, :cond_0

    const/4 v1, 0x3

    monitor-exit p0

    const/4 v1, 0x5

    return-void

    const/4 v1, 0x0

    :cond_0
    monitor-exit p0

    nop

    return-void

    const/4 v1, 0x5

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    monitor-exit p0

    const/4 v1, 0x5

    throw v0
.end method

.method public OnBadSign()V
    .locals 2

    const/4 v1, 0x0

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public OnBlackListUIDataChange()V
    .locals 3

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    const/4 v2, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->getRegisteredFragment(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    const/4 v2, 0x4

    check-cast v0, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;

    if-nez v0, :cond_0

    return-void

    const/4 v1, 0x5

    :cond_0
    invoke-virtual {v0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->OnUIDataChange()V

    nop

    return-void

    const/4 v1, 0x1
.end method

.method public OnMessages(Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x5

    if-nez p1, :cond_0

    nop

    return-void

    const/4 v0, 0x1

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const/4 v2, 0x7

    const-string v0, ""

    const/4 v2, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x5

    if-eqz v0, :cond_2

    nop

    return-void

    const/4 v1, 0x7

    :cond_2
    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x3

    if-nez v0, :cond_3

    nop

    return-void

    const/4 v1, 0x1

    :cond_3
    const/4 v2, 0x6

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const/4 v1, 0x3

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    nop

    return-void

    const/4 v2, 0x2
.end method

.method public OnMessagesNoTimeOut(Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    const/4 v1, 0x5

    new-instance v0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;

    invoke-direct {v0, p0, p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v1, 0x7

    return-void

    const/4 v0, 0x5
.end method

.method public OnNetworkUserDataChanged()V
    .locals 3

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    const/4 v2, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->getRegisteredFragment(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x7

    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$22;

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$22;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V

    const/4 v2, 0x2

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    const/4 v1, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->getRegisteredFragment(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Lcom/arcai/netcut/UI/JNetCutReportFragment;

    if-nez v0, :cond_1

    nop

    return-void

    const/4 v2, 0x5

    :cond_1
    const/4 v2, 0x4

    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$23;

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$23;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutReportFragment;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x6
.end method

.method public OnOptionUIDataChange()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    const/4 v1, 0x3

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->getRegisteredFragment(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const/4 v2, 0x7

    return-void

    const/4 v1, 0x1

    :cond_0
    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$20;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$20;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutOptionFragment;)V

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v2, 0x0
.end method

.method public OnOrderStatus(Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;)V
    .locals 1

    new-instance p1, Lcom/arcai/netcut/UI/MainActivityTabLayout$14;

    const/4 v0, 0x5

    invoke-direct {p1, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$14;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public OnProAccountUIDataChange()V
    .locals 3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnAccountUpdate()V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    const/4 v2, 0x2

    const/4 v1, 0x4

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->getRegisteredFragment(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    const/4 v2, 0x1

    check-cast v0, Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    const/4 v2, 0x3

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v1, 0x6

    :cond_0
    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$19;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$19;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v2, 0x7
.end method

.method public OnStatus(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    nop

    return-void

    const/4 v1, 0x0

    :cond_0
    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    const/4 v1, 0x3

    if-nez v0, :cond_1

    const/4 v1, 0x6

    const-string v0, ""

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    :cond_1
    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    const/4 v1, 0x5

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x5

    if-eqz v0, :cond_2

    nop

    return-void

    const/4 v0, 0x4

    :cond_2
    const/4 v1, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sLastMessage:Ljava/lang/String;

    new-instance v0, Lcom/arcai/netcut/UI/MainActivityTabLayout$13;

    invoke-direct {v0, p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$13;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x1
.end method

.method public OnUserUIDataChange()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->getRegisteredFragment(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    const/4 v2, 0x6

    check-cast v0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v2, 0x5

    if-nez v0, :cond_0

    const/4 v2, 0x5

    return-void

    const/4 v0, 0x7

    :cond_0
    const/4 v2, 0x7

    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$21;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$21;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V

    const/4 v2, 0x6

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public OnWinFreePro()V
    .locals 3

    const/4 v0, 0x2

    const/4 v0, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->GetLocation(Z)Z

    move-result v1

    const/4 v2, 0x5

    if-eqz v1, :cond_0

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->WinOnline()V

    goto :goto_0

    const/4 v1, 0x4

    :cond_0
    const/4 v2, 0x6

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->SetPendingAction(I)V

    :goto_0
    nop

    return-void

    const/4 v0, 0x6
.end method

.method public onExitClick(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->Quit()V

    return-void
.end method

.method public Quit()V
    .locals 2

    const/4 v1, 0x3

    new-instance v0, Lcom/arcai/netcut/UI/MainActivityTabLayout$18;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$18;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    const/4 v0, 0x3
.end method

.method public declared-synchronized SetGoMember()V
    .locals 4

    monitor-enter p0

    :try_start_0
    const/4 v3, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v3, 0x0

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    const/4 v3, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    const/4 v2, 0x4

    :cond_0
    const/16 v1, 0x19

    const/4 v2, 0x1

    :try_start_1
    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->IntCommander(II)V

    const/4 v3, 0x6

    iput-boolean v2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_bGetSupport:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x5

    monitor-exit p0

    const/4 v3, 0x4

    return-void

    const/4 v1, 0x4

    :catchall_0
    move-exception v0

    monitor-exit p0

    const/4 v3, 0x7

    throw v0
.end method

.method public declared-synchronized SetPendingAction(I)V
    .locals 1

    const/4 v0, 0x6

    monitor-enter p0

    :try_start_0
    const/4 v0, 0x1

    iput p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nPendingAction:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    nop

    return-void

    const/4 v0, 0x0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    const/4 v1, 0x0

    new-instance v0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 v1, 0x0

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x6
.end method

.method public declared-synchronized ShowAd()V
    .locals 2

    const/4 v1, 0x0

    monitor-enter p0

    :try_start_0
    new-instance v0, Lcom/arcai/netcut/UI/MainActivityTabLayout$9;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$9;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    const/4 v1, 0x4

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    monitor-exit p0

    return-void

    const/4 v0, 0x3

    :catchall_0
    move-exception v0

    const/4 v1, 0x6

    monitor-exit p0

    throw v0
.end method

.method public ShowInterAd(ZLjava/lang/String;)V
    .locals 7

    const/4 v6, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->bShowAd()Z

    move-result v0

    const/4 v6, 0x6

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/InterstitialAd;->isLoaded()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    if-eqz p1, :cond_1

    const/4 v6, 0x2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v6, 0x0

    iget-wide v2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nLastDisplayAd:J

    cmp-long p1, v0, v2

    const/4 v6, 0x5

    if-lez p1, :cond_1

    :cond_0
    const/4 v6, 0x6

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sUrl2Open:Ljava/lang/String;

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v6, 0x6

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->show()V

    iget p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nLastAdCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nLastAdCount:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const p1, 0xea60

    iget v2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nLastAdCount:I

    const/4 v6, 0x4

    mul-int/2addr p1, v2

    int-to-long v2, p1

    const/4 v6, 0x0

    add-long v4, v0, v2

    const/4 v6, 0x4

    iput-wide v4, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_nLastDisplayAd:J

    :cond_1
    const/4 v6, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->bShowAd()Z

    move-result p1

    const/4 v6, 0x1

    if-nez p1, :cond_2

    const-string p1, ""

    if-eq p2, p1, :cond_2

    const/4 v6, 0x7

    new-instance p1, Landroid/content/Intent;

    const/4 v6, 0x1

    const-string v0, "android.intent.action.VIEW"

    const/4 v6, 0x0

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v6, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->startActivity(Landroid/content/Intent;)V

    :cond_2
    nop

    return-void

    const/4 v4, 0x2
.end method

.method public ThreadLocationReaderRun()V
    .locals 3

    const/4 v0, 0x5

    const/4 v0, 0x0

    const/4 v2, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_SSIDLocation:Landroid/location/Location;

    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x7

    const/4 v1, 0x2

    const/4 v2, 0x4

    if-ge v0, v1, :cond_1

    const/4 v2, 0x0

    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$10;

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$10;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;I)V

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v2, 0x6

    const/16 v1, 0x5208

    const/4 v2, 0x2

    invoke-static {v1}, Lcom/arcai/netcut/tools2;->Sleep(I)V

    const/4 v2, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_SSIDLocation:Landroid/location/Location;

    if-eqz v1, :cond_0

    nop

    return-void

    const/4 v2, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x3

    goto :goto_0

    const/4 v0, 0x4

    :cond_1
    invoke-direct {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->closeLocation()V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public WinOnline()V
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v3, 0x6

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v3, 0x5

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v3, 0x3

    :cond_0
    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->GetProAccount()Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;

    move-result-object v1

    const/4 v3, 0x1

    if-nez v1, :cond_1

    const/4 v3, 0x1

    return-void

    const/4 v0, 0x4

    :cond_1
    const/4 v3, 0x1

    const/16 v1, 0x19

    const/4 v2, 0x7

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->IntCommander(II)V

    const/16 v1, 0x17

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->IntCommander(II)V

    nop

    return-void

    const/4 v1, 0x6
.end method

.method alert(Ljava/lang/String;)V
    .locals 5

    const/4 v4, 0x7

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x0

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x6

    const-string v1, "OK"

    const/4 v4, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x1

    const-string v1, "Netcut"

    const/4 v4, 0x6

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    const-string v3, "Showing alert dialog: "

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x7

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    const/4 v4, 0x4

    return-void

    const/4 v0, 0x4
.end method

.method public bShowAd()Z
    .locals 3

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v2, 0x7

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x2

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->GetIsPro()Z

    move-result v0

    const/4 v2, 0x2

    xor-int/2addr v0, v1

    return v0

    const/4 v1, 0x4
.end method

.method public checkSignature(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x3

    const/16 v1, 0x40

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    const/4 v2, 0x4

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v0, 0x0

    const/4 v0, 0x0

    aget-object p1, p1, v0

    const/4 v2, 0x3

    invoke-virtual {p1}, Landroid/content/pm/Signature;->toCharsString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/arcai/netcut/tools2;->GetMd5(Ljava/lang/String;)Ljava/lang/String;

    const-string p1, "ec7c65cd07a0eaaff9ee3f4cf3157982"

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->CheckSign(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    const/4 v0, 0x3

    :catch_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    const/4 v2, 0x5

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    :goto_0
    return-void

    const/4 v2, 0x0
.end method

.method complain(Ljava/lang/String;)V
    .locals 4

    const-string v0, "Netcut"

    const/4 v3, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x6

    const-string v2, "**** Netcut Error: "

    const/4 v3, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x7

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x3

    return-void

    const/4 v1, 0x5
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const/4 v3, 0x1

    const-string v0, "Netcut"

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    const-string v2, "onActivityResult("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    const/4 v3, 0x4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v2, 0x7

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/arcai/netcut/util/IabHelper;->handleActivityResult(IILandroid/content/Intent;)Z

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_1

    const/4 v3, 0x1

    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v3, 0x7

    goto :goto_0

    const/4 v2, 0x5

    :cond_1
    const-string p1, "Netcut"

    const-string p2, "onActivityResult handled by IABUtil."

    const/4 v3, 0x0

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    nop

    return-void

    const/4 v1, 0x2
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lcom/arcai/netcut/MdSettings;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method


.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    const/4 v6, 0x1

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 v6, 0x6

    const p1, 0x7f09001d

    const/4 v6, 0x7

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->setContentView(I)V

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getResources()Landroid/content/res/Resources;

    const/4 v6, 0x1

    new-instance p1, Landroid/app/ProgressDialog;

    const/4 v6, 0x3

    invoke-direct {p1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v6, 0x7

    new-instance p1, Lcom/arcai/netcut/UI/MainActivityTabLayout$1;

    invoke-direct {p1, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$1;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    const/4 v6, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHandler:Landroid/os/Handler;

    const-string p1, "power"

    const/4 v6, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v6, 0x3

    check-cast p1, Landroid/os/PowerManager;

    const-string v0, "MyWakelockTag"

    const/4 v1, 0x1

    const/4 v6, 0x7

    invoke-virtual {p1, v1, v0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    const/4 v6, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v6, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->acquire()V

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v6, 0x2

    const/16 v0, 0x80

    const/4 v6, 0x6

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f07010d

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v6, 0x6

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_TextStatus:Landroid/widget/TextView;

    new-instance p1, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v6, 0x1

    invoke-direct {p1, v0, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;Landroid/app/Activity;)V

    const/4 v6, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    const p1, 0x7f070118

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    const/4 v6, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_viewPager:Landroid/support/v4/view/ViewPager;

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_viewPager:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAppSectionsPagerAdapter:Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    const/4 v6, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_viewPager:Landroid/support/v4/view/ViewPager;

    const/4 v6, 0x5

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    const p1, 0x7f0700ee

    const/4 v6, 0x7

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v6, 0x7

    check-cast p1, Landroid/support/design/widget/TabLayout;

    const/4 v6, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0}, Landroid/support/design/widget/TabLayout;->setupWithViewPager(Landroid/support/v4/view/ViewPager;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/design/widget/TabLayout;->getTabAt(I)Landroid/support/design/widget/TabLayout$Tab;

    move-result-object v0

    if-eqz v0, :cond_ti0

    const v1, 0x7f0600e7

    invoke-virtual {v0, v1}, Landroid/support/design/widget/TabLayout$Tab;->setIcon(I)Landroid/support/design/widget/TabLayout$Tab;

    :cond_ti0
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/support/design/widget/TabLayout;->getTabAt(I)Landroid/support/design/widget/TabLayout$Tab;

    move-result-object v0

    if-eqz v0, :cond_ti1

    const v1, 0x7f0600e8

    invoke-virtual {v0, v1}, Landroid/support/design/widget/TabLayout$Tab;->setIcon(I)Landroid/support/design/widget/TabLayout$Tab;

    :cond_ti1
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/support/design/widget/TabLayout;->getTabAt(I)Landroid/support/design/widget/TabLayout$Tab;

    move-result-object v0

    if-eqz v0, :cond_ti2

    const v1, 0x7f0600e9

    invoke-virtual {v0, v1}, Landroid/support/design/widget/TabLayout$Tab;->setIcon(I)Landroid/support/design/widget/TabLayout$Tab;

    :cond_ti2
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/support/design/widget/TabLayout;->getTabAt(I)Landroid/support/design/widget/TabLayout$Tab;

    move-result-object v0

    if-eqz v0, :cond_ti3

    const v1, 0x7f0600ea

    invoke-virtual {v0, v1}, Landroid/support/design/widget/TabLayout$Tab;->setIcon(I)Landroid/support/design/widget/TabLayout$Tab;

    :cond_ti3
    const/4 v6, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_viewPager:Landroid/support/v4/view/ViewPager;

    const/4 v6, 0x5

    invoke-virtual {p1, p0}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    const/4 v6, 0x3

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v6, 0x3

    new-instance p1, Lcom/arcai/netcut/UI/MainActivityTabLayout$4;

    invoke-direct {p1, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$4;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiverNetworkInfo:Landroid/content/BroadcastReceiver;

    const/4 v6, 0x1

    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "android.net.wifi.STATE_CHANGE"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiverNetworkInfo:Landroid/content/BroadcastReceiver;

    const/4 v6, 0x5

    invoke-virtual {p0, v0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void

    const/4 v0, 0x3
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/4 v2, 0x6

    const/high16 v1, 0x7f0a0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 v2, 0x7

    const/4 p1, 0x1

    const/4 v2, 0x0

    return p1

    const/4 v0, 0x7
.end method

.method protected onDestroy()V
    .locals 3

    const/4 v2, 0x4

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    :try_start_0
    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiverNetworkInfo:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiverNetworkInfo:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiver:Lcom/arcai/netcut/util/IabBroadcastReceiver;

    const/4 v2, 0x3

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiver:Lcom/arcai/netcut/util/IabBroadcastReceiver;

    const/4 v2, 0x1

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_1
    const/4 v2, 0x5

    const-string v0, "Netcut"

    const-string v1, "Destroying helper."

    const/4 v2, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v2, 0x3

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v2, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/util/IabHelper;->disposeWhenFinished()V

    const/4 v2, 0x3

    const/4 v0, 0x0

    const/4 v2, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    nop

    return-void

    const/4 v1, 0x5
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v2, 0x4

    const v1, 0x7f07001c

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    const/4 v2, 0x2

    return p1

    const/4 v2, 0x5

    :cond_0
    new-instance p1, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    const v0, 0x7f0d0072

    const/4 v2, 0x3

    invoke-static {p0, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    const v0, 0x7f0d0070

    invoke-static {p0, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v2, 0x6

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    const v0, 0x7f0d006f

    invoke-static {p0, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$16;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$16;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    const/4 v2, 0x2

    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const v0, 0x7f0d0071

    invoke-static {p0, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    new-instance v1, Lcom/arcai/netcut/UI/MainActivityTabLayout$17;

    const/4 v2, 0x7

    invoke-direct {v1, p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout$17;-><init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog$Builder;->create()Landroid/support/v7/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog;->show()V

    const/4 p1, 0x1

    return p1

    const/4 v2, 0x4
.end method

.method public onPageScrollStateChanged(I)V
    .locals 2

    const/4 v1, 0x1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_viewPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result p1

    const/4 v1, 0x2

    if-nez p1, :cond_0

    const/4 v1, 0x5

    const/4 p1, 0x1

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->ShowInterAd(ZLjava/lang/String;)V

    :cond_0
    const-string p1, "com.arcai.netcut"

    const-string v0, "com.google.android.gms.ads.AdActivity"

    invoke-direct {p0, p1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getActivityInfo(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/ActivityInfo;

    move-result-object p1

    const/4 v1, 0x1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->finish()V

    :cond_1
    nop

    return-void

    const/4 v1, 0x0
.end method

.method public onPageScrolled(IFI)V
    .locals 1

    return-void

    const/4 v0, 0x0
.end method

.method public onPageSelected(I)V
    .locals 2

    const-string p1, "Netcut"

    const-string v0, "page changed"

    const/4 v1, 0x2

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public onPositionChanged(Landroid/location/Location;)V
    .locals 3

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_SSIDLocation:Landroid/location/Location;

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_SSIDLocation:Landroid/location/Location;

    const/4 v2, 0x4

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_SSIDLocation:Landroid/location/Location;

    invoke-static {p0, p1}, Lcom/arcai/netcut/tools2;->GetCountry(Landroid/content/Context;Landroid/location/Location;)Landroid/location/Address;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_SSIDLocation:Landroid/location/Location;

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver2;->UpdateLocation(Landroid/location/Location;Landroid/location/Address;)V

    invoke-direct {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->closeLocation()V

    :cond_0
    nop

    return-void

    const/4 v0, 0x4
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/4 v0, 0x1

    const/4 p2, 0x1

    const/4 v0, 0x2

    if-eq p1, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    const/4 v0, 0x1

    :cond_0
    array-length p1, p3

    if-lez p1, :cond_2

    const/4 p1, 0x0

    const/4 p1, 0x0

    aget p3, p3, p1

    const/4 v0, 0x3

    if-nez p3, :cond_2

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->GetLocation(Z)Z

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->GetPendingAction()I

    move-result p3

    const/4 v0, 0x7

    if-eq p3, p2, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    const/4 v0, 0x6

    :cond_1
    const/4 v0, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnWinFreePro()V

    :goto_0
    const/4 v0, 0x5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->SetPendingAction(I)V

    return-void

    const/4 v0, 0x4

    :cond_2
    :goto_1
    nop

    return-void

    const/4 v0, 0x1
.end method

.method public onResume()V
    .locals 3

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onResume()V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x6

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    return-void

    const/4 v2, 0x7
.end method

.method public onStart()V
    .locals 3

    :try_start_0
    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v2, 0x7

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    const/4 v2, 0x5

    invoke-virtual {v0, p0}, Lcom/arcai/netcut/JNetCutApp;->initDriver2(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-virtual {v0, p0}, Lcom/arcai/netcut/JNetCutDriver2;->SetContext(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    const/4 v1, 0x7

    :catch_0
    move-exception v0

    const/4 v2, 0x6

    const-string v1, "netcut"

    const/4 v2, 0x4

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 v2, 0x4

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onStart()V

    nop

    return-void

    const/4 v2, 0x3
.end method

.method public onStop()V
    .locals 1

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onStop()V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public receivedBroadcast()V
    .locals 3

    const-string v0, "Netcut"

    const/4 v2, 0x2

    const-string v1, "Received broadcast notification. Querying inventory."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v2, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mGotInventoryListener:Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/util/IabHelper;->queryInventoryAsync(Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;)V
    :try_end_0
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x2

    goto :goto_0

    const/4 v1, 0x1

    :catch_0
    const/4 v2, 0x2

    const-string v0, "Error querying inventory. Another async operation in progress."

    const/4 v2, 0x4

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    :goto_0
    return-void

    const/4 v0, 0x4
.end method
