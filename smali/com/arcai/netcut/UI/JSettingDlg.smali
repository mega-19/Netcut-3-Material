.class public Lcom/arcai/netcut/UI/JSettingDlg;
.super Landroid/app/Activity;


# instance fields
.field adRequest:Lcom/google/android/gms/ads/AdRequest;

.field mAdView:Lcom/google/android/gms/ads/AdView;

.field mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

.field public m_SettingPositionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public m_ViewRootStatus:Landroid/widget/TextView;

.field private m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

.field m_sUrlOpen:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x5

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_SettingPositionMap:Ljava/util/Map;

    return-void

    const/4 v0, 0x6
.end method

.method static synthetic access$000(Lcom/arcai/netcut/UI/JSettingDlg;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/arcai/netcut/UI/JSettingDlg;->requestNewInterstitial()V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method private requestNewInterstitial()V
    .locals 3

    const/4 v2, 0x5

    new-instance v0, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    const/4 v2, 0x5

    const-string v1, "D021C2F095BF15B7F54EDC6A9134BC67"

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v0

    const/4 v2, 0x5

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    const/4 v2, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v2, 0x2

    invoke-virtual {v1, v0}, Lcom/google/android/gms/ads/InterstitialAd;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public OnHelp(Landroid/view/View;)V
    .locals 1

    const-string p1, "http://www.arcai.com/netCut/Internet.php?query=android_netcut_help"

    iput-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_sUrlOpen:Ljava/lang/String;

    const/4 v0, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v0, 0x3

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->isLoaded()Z

    move-result p1

    const/4 v0, 0x5

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v0, 0x7

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->show()V

    goto :goto_0

    const/4 v0, 0x2

    :cond_0
    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JSettingDlg;->StartURL()V

    :goto_0
    nop

    return-void

    const/4 v0, 0x0
.end method

.method public OnHelpNetcard(Landroid/view/View;)V
    .locals 2

    const/4 v1, 0x5

    new-instance p1, Landroid/content/Intent;

    const/4 v1, 0x4

    const-class v0, Lcom/arcai/netcut/JMonitorDeviceDlg;

    const-class v0, Lcom/arcai/netcut/JMonitorDeviceDlg;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JSettingDlg;->startActivity(Landroid/content/Intent;)V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public OnHelpRoot(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x3

    const-string p1, "http://www.arcai.com/netCut/Internet.php?query=root_android"

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_sUrlOpen:Ljava/lang/String;

    const/4 v0, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v0, 0x1

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->isLoaded()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->show()V

    const/4 v0, 0x4

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    const/4 v0, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JSettingDlg;->StartURL()V

    :goto_0
    nop

    return-void

    const/4 v0, 0x1
.end method

.method public OnSpeedTest(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    const-string p1, "http://www.arcai.com/netCut/Internet.php?query=TestSpeed"

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_sUrlOpen:Ljava/lang/String;

    const/4 v0, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->isLoaded()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v0, 0x2

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->show()V

    goto :goto_0

    const/4 v0, 0x5

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JSettingDlg;->StartURL()V

    :goto_0
    const/4 v0, 0x3

    return-void

    const/4 v0, 0x2
.end method

.method public StartURL()V
    .locals 4

    const/4 v3, 0x6

    new-instance v0, Landroid/content/Intent;

    const/4 v3, 0x7

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_sUrlOpen:Ljava/lang/String;

    const/4 v3, 0x4

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v3, 0x7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/JSettingDlg;->startActivity(Landroid/content/Intent;)V

    return-void

    const/4 v2, 0x5
.end method

.method public onClose(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JSettingDlg;->finish()V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lcom/arcai/netcut/MdSettings;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method


.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f09001e

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JSettingDlg;->setContentView(I)V

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JSettingDlg;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver()Lcom/arcai/netcut/JNetCutDriver;

    move-result-object p1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x4

    const p1, 0x7f0700ba

    const/4 v2, 0x2

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JSettingDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/widget/TextView;

    const/4 v2, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_ViewRootStatus:Landroid/widget/TextView;

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutDriver;->GetIsRoot()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_ViewRootStatus:Landroid/widget/TextView;

    const-string v0, "Root Enabled"

    const/4 v2, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    const/4 v1, 0x6

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg;->m_ViewRootStatus:Landroid/widget/TextView;

    const-string v0, "Root Not enabled in netcut, Click to see Root guide on Android"

    const/4 v2, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 v2, 0x1

    return-void

    const/4 v0, 0x2
.end method

.method protected onDestroy()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const/4 v1, 0x3

    return-void

    const/4 v0, 0x7
.end method

.method public onGoPro(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JSettingDlg;->finish()V

    nop

    return-void

    const/4 v0, 0x1
.end method
