.class public Lcom/arcai/netcut/UI/MainActivity2;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/UI/MainActivity2$ListUtils;,
        Lcom/arcai/netcut/UI/MainActivity2$ThreadAdView;
    }
.end annotation


# static fields
.field static final MSG_DISMISS_DIALOG:I = 0x0

.field public static final PREFS_NAME:Ljava/lang/String; = "MyPrefsFile1"

.field static final TIME_OUT:I = 0x1b58


# instance fields
.field adRequest:Lcom/google/android/gms/ads/AdRequest;

.field private bHasShowTips:Z

.field private bt1:Landroid/widget/Button;

.field checkedValue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public dontShowAgain:Landroid/widget/CheckBox;

.field mAdView:Lcom/google/android/gms/ads/AdView;

.field private mAlertDialog:Landroid/app/AlertDialog;

.field private mHandler:Landroid/os/Handler;

.field mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

.field private m_ButtonGoProView:Landroid/widget/ImageButton;

.field m_JNetworkNodeAdapters:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;"
        }
    .end annotation
.end field

.field private m_NetworkNodesView:Landroid/widget/ListView;

.field m_ProgressDialog:Landroid/app/ProgressDialog;

.field m_TextStatus:Landroid/widget/TextView;

.field public m_isScrolling:Z

.field m_sLastMessage:Ljava/lang/String;

.field m_sUrlOpen:Ljava/lang/String;

.field public netCutDriver:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x6

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->bHasShowTips:Z

    nop

    return-void

    const/4 v1, 0x3
.end method

.method private DlgSetNodeName(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v4, 0x3

    const v1, 0x7f09004f

    const/4 v4, 0x3

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x6

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    const-string v3, "Set Name for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->GetTitle()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x6

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v2, "You can set a network user to any easy to remember name\n"

    const/4 v4, 0x4

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v2, 0x7f0700b3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x6

    check-cast v0, Landroid/widget/EditText;

    const/4 v4, 0x5

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getNodeName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "Ok"

    new-instance v3, Lcom/arcai/netcut/UI/MainActivity2$10;

    invoke-direct {v3, p0, v0, p1}, Lcom/arcai/netcut/UI/MainActivity2$10;-><init>(Lcom/arcai/netcut/UI/MainActivity2;Landroid/widget/EditText;Lcom/arcai/netcut/JNetWorkNode;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "Cancel"

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$11;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivity2$11;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    invoke-virtual {v1, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x5

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    nop

    return-void

    const/4 v3, 0x2
.end method

.method private OnOffNode(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 3

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->isOffline()Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const v1, 0x7f07001d

    const/4 v2, 0x7

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver;->ActionOnNode(ILcom/arcai/netcut/JNetWorkNode;)V

    goto :goto_0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x0

    const v1, 0x7f070011

    const/4 v2, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver;->ActionOnNode(ILcom/arcai/netcut/JNetWorkNode;)V

    :goto_0
    nop

    return-void

    const/4 v2, 0x0
.end method

.method static synthetic access$000(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0}, Lcom/arcai/netcut/UI/MainActivity2;->requestNewInterstitial()V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method static synthetic access$100(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/app/AlertDialog;
    .locals 1

    iget-object p0, p0, Lcom/arcai/netcut/UI/MainActivity2;->mAlertDialog:Landroid/app/AlertDialog;

    const/4 v0, 0x3

    return-object p0

    const/4 v0, 0x7
.end method

.method static synthetic access$102(Lcom/arcai/netcut/UI/MainActivity2;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->mAlertDialog:Landroid/app/AlertDialog;

    const/4 v0, 0x3

    return-object p1

    const/4 v0, 0x0
.end method

.method static synthetic access$200(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/os/Handler;
    .locals 1

    const/4 v0, 0x4

    iget-object p0, p0, Lcom/arcai/netcut/UI/MainActivity2;->mHandler:Landroid/os/Handler;

    return-object p0

    const/4 v0, 0x7
.end method

.method private requestNewInterstitial()V
    .locals 3

    const/4 v2, 0x6

    new-instance v0, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    const-string v1, "D021C2F095BF15B7F54EDC6A9134BC67"

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v2, 0x7

    invoke-virtual {v1, v0}, Lcom/google/android/gms/ads/InterstitialAd;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method BuildMenuGoPro(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 2

    const/4 v1, 0x5

    const-string p2, "Settings"

    invoke-interface {p1, p2}, Landroid/view/ContextMenu;->setHeaderTitle(Ljava/lang/CharSequence;)Landroid/view/ContextMenu;

    const-string p2, "Help"

    const/4 p3, 0x0

    const/4 v1, 0x0

    const v0, 0x7f070015

    invoke-interface {p1, p3, v0, p3, p2}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v1, 0x3

    const-string p2, "Netcut Pro Status:"

    const/4 v1, 0x0

    const v0, 0x7f0700e2

    const/4 v1, 0x2

    invoke-interface {p1, p3, v0, p3, p2}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const-string p2, "Subscribe Netcut Pro, Remove AD banner, Enable Pro switchs, Upgrade future PRO version for free, Cancel any time. 1$ per month or 5.99 per year."

    const v0, 0x7f0700de

    invoke-interface {p1, p3, v0, p3, p2}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v1, 0x1

    const-string p2, "Root status: Root enabled |Not enabled, click me for guide"

    const/4 v1, 0x4

    const v0, 0x7f0700e3

    const/4 v1, 0x7

    invoke-interface {p1, p3, v0, p3, p2}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v1, 0x6

    return-void

    const/4 v1, 0x6
.end method

.method BuildNetWorkNodeMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 3

    check-cast p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget p3, p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    const/4 v2, 0x7

    invoke-virtual {p2, p3}, Lcom/arcai/netcut/JNetCutDriver;->getNode(I)Lcom/arcai/netcut/JNetWorkNode;

    move-result-object p2

    const/4 v2, 0x6

    if-nez p2, :cond_0

    nop

    return-void

    const/4 v0, 0x3

    :cond_0
    :try_start_0
    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->getBaseContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    const/4 v2, 0x3

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode;->GetIconImgUri()Landroid/net/Uri;

    move-result-object v0

    const/4 v2, 0x5

    invoke-virtual {p3, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p3

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode;->GetIconImgUri()Landroid/net/Uri;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p3, v0}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    const/4 v2, 0x3

    invoke-interface {p1, p3}, Landroid/view/ContextMenu;->setHeaderIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/ContextMenu;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v2, 0x2

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode;->GetTitle()Ljava/lang/String;

    move-result-object p3

    const/4 v2, 0x0

    invoke-interface {p1, p3}, Landroid/view/ContextMenu;->setHeaderTitle(Ljava/lang/CharSequence;)Landroid/view/ContextMenu;

    const p3, 0x7f07001b

    const/4 v2, 0x0

    const-string v0, "Set Name"

    const/4 v2, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-interface {p1, v1, p3, v1, v0}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v2, 0x2

    const p3, 0x7f070020

    const/4 v2, 0x1

    const-string v0, "Offline Timer"

    invoke-interface {p1, v1, p3, v1, v0}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode;->isOffline()Z

    move-result p3

    const/4 v2, 0x3

    if-eqz p3, :cond_1

    const p3, 0x7f07001d

    const-string v0, "Resume Online"

    const/4 v2, 0x4

    invoke-interface {p1, v1, p3, v1, v0}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    goto :goto_0

    const/4 v1, 0x0

    :cond_1
    const p3, 0x7f070011

    const/4 v2, 0x5

    const-string v0, "Cut offline"

    const/4 v2, 0x1

    invoke-interface {p1, v1, p3, v1, v0}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    :goto_0
    const/4 v2, 0x6

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode;->isGateway()Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_2

    const/4 v2, 0x0

    const p2, 0x7f070012

    const/4 v2, 0x2

    const-string p3, "Remove From Gate"

    invoke-interface {p1, v1, p2, v1, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/4 v2, 0x7

    goto :goto_1

    const/4 v1, 0x1

    :cond_2
    const/4 v2, 0x3

    const p2, 0x7f07001e

    const-string p3, "Set as Gate"

    invoke-interface {p1, v1, p2, v1, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    :goto_1
    const/4 v2, 0x2

    const p2, 0x7f070015

    const/4 v2, 0x1

    const-string p3, "Help"

    invoke-interface {p1, v1, p2, v1, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    return-void

    const/4 v2, 0x6
.end method

.method public ChoseNetcard(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->Dlg_Show_DeviceManager()V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x6
.end method

.method public Dlg_Show_ADMessage()V
    .locals 0

    return-void
.end method

.method public Dlg_Show_DeviceManager()V
    .locals 3

    const/4 v2, 0x6

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/arcai/netcut/JMonitorDeviceDlg;

    const-class v1, Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 v2, 0x3

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v2, 0x5

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    return-void

    const/4 v1, 0x6
.end method

.method public DownLoadBinary(Ljava/lang/String;)V
    .locals 1

    return-void

    const/4 v0, 0x6
.end method

.method public GoPro(Landroid/view/View;)V
    .locals 2

    const/4 v1, 0x1

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/arcai/netcut/JGoProDlg;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    return-void

    const/4 v1, 0x1
.end method

.method public HideAd()V
    .locals 3

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x2

    iput-boolean v1, v0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsAdShow:Z

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$4;

    const/4 v2, 0x2

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivity2$4;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v2, 0x2

    return-void

    const/4 v1, 0x4
.end method

.method public NotifyUIMessage(Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x4

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$12;

    invoke-direct {v0, p0, p1}, Lcom/arcai/netcut/UI/MainActivity2$12;-><init>(Lcom/arcai/netcut/UI/MainActivity2;Ljava/lang/String;)V

    const/4 v1, 0x4

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v1, 0x4

    return-void

    const/4 v1, 0x5
.end method

.method public OnDataChanged()V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_JNetworkNodeAdapters:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    const/4 v1, 0x7

    return-void

    const/4 v0, 0x0
.end method

.method public OnHelp(Landroid/view/View;)V
    .locals 1

    const-string p1, "http://www.arcai.com/netCut/Internet.php?query=android_netcut_help"

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_sUrlOpen:Ljava/lang/String;

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v0, 0x7

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->isLoaded()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

    const/4 v0, 0x5

    invoke-virtual {p1}, Lcom/google/android/gms/ads/InterstitialAd;->show()V

    goto :goto_0

    const/4 v0, 0x7

    :cond_0
    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->StartURL()V

    :goto_0
    const/4 v0, 0x0

    return-void

    const/4 v0, 0x1
.end method

.method public OnMessages(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_sLastMessage:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    return-void

    const/4 v1, 0x3

    :cond_0
    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_sLastMessage:Ljava/lang/String;

    const/4 v1, 0x4

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$14;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p0, p1}, Lcom/arcai/netcut/UI/MainActivity2$14;-><init>(Lcom/arcai/netcut/UI/MainActivity2;Lcom/arcai/netcut/UI/MainActivity2;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    const/4 v0, 0x4
.end method

.method public OnMessagesNoTimeOut(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_sLastMessage:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    return-void

    const/4 v1, 0x5

    :cond_0
    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_sLastMessage:Ljava/lang/String;

    const/4 v3, 0x7

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x4

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x2

    const-string v1, "OK"

    const/4 v3, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x2

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->mAlertDialog:Landroid/app/AlertDialog;

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->mAlertDialog:Landroid/app/AlertDialog;

    const/4 v3, 0x2

    const-string v1, "Notice"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v3, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->mAlertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    nop

    return-void

    const/4 v2, 0x0
.end method

.method public OnStatus(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$13;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p1}, Lcom/arcai/netcut/UI/MainActivity2$13;-><init>(Lcom/arcai/netcut/UI/MainActivity2;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    const/4 v1, 0x7
.end method

.method public OnTimerSetup(Landroid/view/View;)V
    .locals 1

    const-string p1, "Button clicked"

    const/4 v0, 0x0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->OnMessages(Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public OnTimerSetup(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x4

    iput-object p1, v0, Lcom/arcai/netcut/JNetCutDriver;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode;

    const/4 v1, 0x5

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v1, 0x5

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    nop

    return-void

    const/4 v1, 0x7
.end method

.method public ScanNetWork(Landroid/view/View;)V
    .locals 3

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v0, 0x2

    const/4 v1, 0x5

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    const/4 v2, 0x4

    return-void

    const/4 v0, 0x1
.end method

.method public SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$5;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/arcai/netcut/UI/MainActivity2$5;-><init>(Lcom/arcai/netcut/UI/MainActivity2;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x1
.end method

.method public SetProtection(Z)V
    .locals 2

    const v0, 0x7f070040

    const/4 v1, 0x1

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, Landroid/widget/ToggleButton;

    const/4 v1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    return-void

    const/4 v0, 0x2
.end method

.method public ShowAd()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x5

    const/4 v1, 0x1

    const/4 v2, 0x4

    iput-boolean v1, v0, Lcom/arcai/netcut/JNetCutDriver;->m_bIsAdShow:Z

    const/4 v2, 0x2

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$3;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivity2$3;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v2, 0x2
.end method

.method public StartURL()V
    .locals 4

    new-instance v0, Landroid/content/Intent;

    const/4 v3, 0x7

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_sUrlOpen:Ljava/lang/String;

    const/4 v3, 0x5

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    const/4 v3, 0x1

    return-void

    const/4 v1, 0x6
.end method

.method public ThreadAdViewRun()V
    .locals 3

    const/4 v2, 0x4

    const v0, 0x7f070023

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Lcom/google/android/gms/ads/AdView;

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->mAdView:Lcom/google/android/gms/ads/AdView;

    new-instance v0, Lcom/google/android/gms/ads/AdRequest$Builder;

    const/4 v2, 0x4

    invoke-direct {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    const/4 v2, 0x5

    const-string v1, "D021C2F095BF15B7F54EDC6A9134BC67"

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->addTestDevice(Ljava/lang/String;)Lcom/google/android/gms/ads/AdRequest$Builder;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    const/4 v2, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->adRequest:Lcom/google/android/gms/ads/AdRequest;

    const/4 v2, 0x4

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$6;

    const/4 v2, 0x5

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivity2$6;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    const/4 v2, 0x5

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    const/4 v2, 0x0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 v2, 0x4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f070004

    if-eq v0, v1, :cond_2

    const v1, 0x7f0700b8

    const/4 v2, 0x5

    if-eq v0, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver;->getNode(I)Lcom/arcai/netcut/JNetWorkNode;

    move-result-object p1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    const/4 v2, 0x6

    return-void

    const/4 v0, 0x6

    :cond_1
    const/4 v2, 0x5

    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->OnOffNode(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v2, 0x1

    goto :goto_0

    const/4 v0, 0x5

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x1

    check-cast p1, Ljava/lang/Integer;

    const/4 v2, 0x6

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver;->getNode(I)Lcom/arcai/netcut/JNetWorkNode;

    move-result-object p1

    const/4 v2, 0x6

    if-nez p1, :cond_3

    nop

    return-void

    const/4 v1, 0x4

    :cond_3
    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->OnTimerSetup(Lcom/arcai/netcut/JNetWorkNode;)V

    :goto_0
    nop

    return-void

    const/4 v2, 0x0
.end method

.method public onClickSetting(Landroid/view/View;)V
    .locals 2

    const/4 v1, 0x2

    new-instance p1, Landroid/content/Intent;

    const/4 v1, 0x0

    const-class v0, Lcom/arcai/netcut/UI/JSettingDlg;

    const-class v0, Lcom/arcai/netcut/UI/JSettingDlg;

    const/4 v1, 0x6

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    return-void

    const/4 v1, 0x5
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 5

    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    const/4 v4, 0x4

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const v2, 0x7f070015

    const/4 v3, 0x1

    if-eq v1, v2, :cond_4

    const/4 v4, 0x1

    const v2, 0x7f07001b

    const/4 v4, 0x4

    if-eq v1, v2, :cond_2

    const/4 v4, 0x3

    const v2, 0x7f070020

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {v1, p1, v0}, Lcom/arcai/netcut/JNetCutDriver;->ActionOnPosition(II)V

    goto :goto_0

    const/4 v3, 0x5

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetCutDriver;->getNode(I)Lcom/arcai/netcut/JNetWorkNode;

    move-result-object p1

    const/4 v4, 0x5

    if-nez p1, :cond_1

    const/4 v4, 0x6

    return v3

    const/4 v0, 0x4

    :cond_1
    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->OnTimerSetup(Lcom/arcai/netcut/JNetWorkNode;)V

    const/4 v4, 0x1

    goto :goto_0

    const/4 v3, 0x6

    :cond_2
    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v4, 0x4

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetCutDriver;->getNode(I)Lcom/arcai/netcut/JNetWorkNode;

    move-result-object p1

    if-nez p1, :cond_3

    return v3

    const/4 v1, 0x0

    :cond_3
    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->DlgSetNodeName(Lcom/arcai/netcut/JNetWorkNode;)V

    goto :goto_0

    const/4 v4, 0x2

    :cond_4
    new-instance p1, Landroid/content/Intent;

    const/4 v4, 0x0

    const-string v0, "android.intent.action.VIEW"

    const/4 v4, 0x2

    const-string v1, "http://www.arcai.com"

    const/4 v4, 0x2

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v4, 0x7

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    :goto_0
    const/4 v4, 0x1

    return v3

    const/4 v4, 0x6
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

    const/4 v2, 0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v2, 0x5

    const p1, 0x7f09001c

    const/4 v2, 0x2

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->setContentView(I)V

    new-instance p1, Landroid/app/ProgressDialog;

    const/4 v2, 0x5

    invoke-direct {p1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const-string p1, ""

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_sLastMessage:Ljava/lang/String;

    const/4 v2, 0x2

    new-instance p1, Lcom/arcai/netcut/UI/MainActivity2$8;

    const/4 v2, 0x4

    invoke-direct {p1, p0}, Lcom/arcai/netcut/UI/MainActivity2$8;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->mHandler:Landroid/os/Handler;

    :try_start_0
    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    if-nez p1, :cond_0

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->getApplication()Landroid/app/Application;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v2, 0x6

    invoke-virtual {p1, p0}, Lcom/arcai/netcut/JNetCutApp;->initDriver(Lcom/arcai/netcut/UI/MainActivity2;)V

    const/4 v2, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver()Lcom/arcai/netcut/JNetCutDriver;

    move-result-object p1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    goto :goto_0

    const/4 v2, 0x0

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x2

    invoke-virtual {p1, p0}, Lcom/arcai/netcut/JNetCutDriver;->SetContext(Lcom/arcai/netcut/UI/MainActivity2;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x5

    goto :goto_0

    const/4 v1, 0x1

    :catch_0
    move-exception p1

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x3

    const-string v1, "NetCutPhone"

    const/4 v2, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver;->errorLogging(Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x3

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->OnMessages(Ljava/lang/String;)V

    :goto_0
    const/4 v2, 0x2

    const p1, 0x7f0700b4

    const/4 v2, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x3

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_NetworkNodesView:Landroid/widget/ListView;

    const/4 v2, 0x6

    const p1, 0x7f07010d

    const/4 v2, 0x1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x6

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_TextStatus:Landroid/widget/TextView;

    new-instance p1, Lcom/arcai/netcut/InteractiveArrayAdapter;

    const/4 v2, 0x3

    invoke-direct {p1, p0}, Lcom/arcai/netcut/InteractiveArrayAdapter;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    const/4 v2, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_JNetworkNodeAdapters:Landroid/widget/ArrayAdapter;

    const/4 v2, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_NetworkNodesView:Landroid/widget/ListView;

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_JNetworkNodeAdapters:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 v2, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_NetworkNodesView:Landroid/widget/ListView;

    const/4 v2, 0x7

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_NetworkNodesView:Landroid/widget/ListView;

    const/4 v2, 0x2

    new-instance v0, Lcom/arcai/netcut/UI/MainActivity2$9;

    const/4 v2, 0x1

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/MainActivity2$9;-><init>(Lcom/arcai/netcut/UI/MainActivity2;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->m_NetworkNodesView:Landroid/widget/ListView;

    const/4 v2, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->registerForContextMenu(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->OnDataChanged()V

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutDriver;->IsSuEnabled()Z

    const/4 v2, 0x0

    return-void

    const/4 v1, 0x1
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 3

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f070091

    const/4 v2, 0x3

    if-eq v0, v1, :cond_1

    const/4 v2, 0x5

    const v1, 0x7f0700b4

    const/4 v2, 0x2

    if-eq v0, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    const/4 v1, 0x6

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/arcai/netcut/UI/MainActivity2;->BuildNetWorkNodeMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    goto :goto_0

    const/4 v2, 0x1

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/arcai/netcut/UI/MainActivity2;->BuildMenuGoPro(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x4
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/MainActivity2;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/4 v2, 0x6

    const/high16 v1, 0x7f0a0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 v2, 0x5

    const/4 p1, 0x1

    const/4 v2, 0x2

    return p1

    const/4 v2, 0x4
.end method

.method protected onDestroy()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    nop

    return-void

    const/4 v1, 0x0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v0, 0x0

    invoke-virtual {p1, p3}, Lcom/arcai/netcut/JNetCutDriver;->getNode(I)Lcom/arcai/netcut/JNetWorkNode;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-void

    const/4 v0, 0x2

    :cond_0
    const/4 v0, 0x7

    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->OnOffNode(Lcom/arcai/netcut/JNetWorkNode;)V

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v2, 0x2

    const v1, 0x7f070015

    if-eq v0, v1, :cond_0

    const/4 v2, 0x4

    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    const/4 v2, 0x1

    return p1

    const/4 v2, 0x3

    :cond_0
    const/4 v2, 0x2

    new-instance p1, Landroid/content/Intent;

    const/4 v2, 0x4

    const-string v0, "android.intent.action.VIEW"

    const/4 v2, 0x5

    const-string v1, "http://www.arcai.com"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    const/4 v2, 0x5

    const/4 p1, 0x1

    const/4 v2, 0x4

    return p1

    const/4 v2, 0x5
.end method

.method public onPause()V
    .locals 2

    const/4 v1, 0x7

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void

    const/4 v1, 0x5
.end method

.method public onProtectionClick(Landroid/view/View;)V
    .locals 3

    check-cast p1, Landroid/widget/ToggleButton;

    invoke-virtual {p1}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result p1

    const/4 v2, 0x1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v0}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    const/4 v2, 0x7

    goto :goto_0

    const/4 v1, 0x3

    :cond_0
    const/4 v2, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    :goto_0
    nop

    return-void

    const/4 v2, 0x2
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    nop

    return-void

    const/4 v0, 0x6
.end method
