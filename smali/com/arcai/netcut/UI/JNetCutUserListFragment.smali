.class public Lcom/arcai/netcut/UI/JNetCutUserListFragment;
.super Lcom/arcai/netcut/JFragmentBase;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Lcom/github/mikephil/charting/listener/OnChartValueSelectedListener;


# static fields
.field public static final PREFS_NAME:Ljava/lang/String; = "MyPrefsFile1"


# instance fields
.field private bHasShowTips:Z

.field public dontShowAgain:Landroid/widget/CheckBox;

.field public m_ButtonChart:Landroid/widget/ImageButton;

.field public m_ChartControl:Landroid/view/View;

.field public m_GateBrand:Landroid/widget/ImageView;

.field public m_ImgButtonLockNet:Landroid/widget/ImageButton;

.field public m_ImgTotalCut:Landroid/widget/ImageButton;

.field public m_ImgTotalFull:Landroid/widget/ImageButton;

.field private m_JNetWorkNodeAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

.field public m_MyBrand:Landroid/widget/ImageView;

.field private m_NetworkNodesView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

.field public m_Protection:Landroid/widget/ImageView;

.field public m_ProtectionButton:Landroid/widget/ToggleButton;

.field public m_Scan:Landroid/widget/ImageButton;

.field public m_Search:Landroid/widget/ImageButton;

.field public m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

.field public m_SpeedControl:Landroid/view/View;

.field public m_SpeedLimit:Landroid/widget/ImageButton;

.field public m_SpeedLimitStatusTxt:Landroid/widget/TextView;

.field public m_TextGateTitle:Landroid/widget/TextView;

.field public m_TextMyTitle:Landroid/widget/TextView;

.field public m_ViewNoDriver:Landroid/view/View;

.field private m_bSpeedUIExpand:Z

.field private m_nLastTotalSpeed:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JFragmentBase;-><init>()V

    const/4 v1, 0x7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->bHasShowTips:Z

    const/4 v1, 0x7

    iput-boolean v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_bSpeedUIExpand:Z

    const/4 v1, 0x6

    const/4 v0, -0x1

    const/4 v1, 0x4

    iput v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_nLastTotalSpeed:I

    const/4 v0, 0x1

    const/4 v1, 0x1

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->setHasOptionsMenu(Z)V

    const-string v0, "Users"

    iput-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_sTitle:Ljava/lang/String;

    return-void

    const/4 v1, 0x1
.end method

.method private DlgSearchName()V
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v4, 0x4

    const v1, 0x7f09004f

    const/4 v4, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x6

    new-instance v1, Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const/4 v4, 0x6

    invoke-direct {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x1

    const v3, 0x7f0d002f

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0d00bd

    const/4 v4, 0x3

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {v1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/support/v7/app/AlertDialog$Builder;

    const v2, 0x7f0700b3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x0

    check-cast v0, Landroid/widget/EditText;

    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0d002e

    const/4 v4, 0x0

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    new-instance v3, Lcom/arcai/netcut/UI/JNetCutUserListFragment$7;

    invoke-direct {v3, p0, v0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$7;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v4, 0x1

    const v2, 0x7f0d002c

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x3

    new-instance v2, Lcom/arcai/netcut/UI/JNetCutUserListFragment$8;

    const/4 v4, 0x3

    invoke-direct {v2, p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$8;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V

    invoke-virtual {v1, v0, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v4, 0x0

    invoke-virtual {v1}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    nop

    return-void

    const/4 v2, 0x5
.end method

.method private DlgSetNodeName(Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 6

    const/4 v5, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v5, 0x4

    const v1, 0x7f09004f

    const/4 v2, 0x7

    const/4 v2, 0x0

    const/4 v5, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v5, 0x4

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v5, 0x1

    const v4, 0x7f0d0078

    const/4 v5, 0x7

    invoke-static {v3, v4}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x6

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetTitle()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x6

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v5, 0x3

    const v3, 0x7f0d0079

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    invoke-virtual {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x2

    invoke-virtual {v1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x0

    const v2, 0x7f0700b3

    const/4 v5, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v5, 0x0

    check-cast v0, Landroid/widget/EditText;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v5, 0x0

    const v3, 0x7f0d002e

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x7

    new-instance v3, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;

    invoke-direct {v3, p0, v0, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$9;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Landroid/widget/EditText;Lcom/arcai/netcut/JNetWorkNode2;)V

    const/4 v5, 0x5

    invoke-virtual {v1, v2, v3}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v5, 0x6

    const v0, 0x7f0d002c

    invoke-static {p1, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x6

    new-instance v0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$10;

    const/4 v5, 0x1

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$10;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V

    invoke-virtual {v1, p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v5, 0x5

    invoke-virtual {v1}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    nop

    return-void

    const/4 v1, 0x5
.end method

.method private DlgSetSpeed(Lcom/arcai/netcut/JNetWorkNode2;Landroid/view/View;)V
    .locals 5

    const/4 v4, 0x4

    if-eqz p1, :cond_0

    const/4 v4, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetSpeedLimit()I

    move-result p2

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p2

    const/4 v4, 0x1

    iget-object p2, p2, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget p2, p2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    :goto_0
    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v4, 0x7

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v4, 0x3

    const v1, 0x7f090030

    const/4 v4, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x1

    new-instance v1, Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const/4 v4, 0x2

    invoke-direct {v1, v2}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x5

    invoke-virtual {v1}, Landroid/support/v7/app/AlertDialog$Builder;->create()Landroid/support/v7/app/AlertDialog;

    move-result-object v1

    const/4 v4, 0x2

    if-eqz p1, :cond_1

    const/4 v4, 0x4

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetTitle()Ljava/lang/String;

    :cond_1
    const/4 v4, 0x0

    invoke-virtual {v1, v0}, Landroid/support/v7/app/AlertDialog;->setView(Landroid/view/View;)V

    const p1, 0x7f0700db

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    const v2, 0x7f0700dc

    const/4 v4, 0x5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f0700f4

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x2

    check-cast v0, Landroid/widget/ImageView;

    const/4 v4, 0x6

    const/4 v3, 0x4

    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setMax(I)V

    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v4, 0x5

    new-instance p2, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;

    const/4 v4, 0x5

    invoke-direct {p2, p0, v2, v0, v1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/support/v7/app/AlertDialog;)V

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const/4 v4, 0x6

    invoke-virtual {v1}, Landroid/support/v7/app/AlertDialog;->show()V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method private OnOffNode(Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 3

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->isOffline()Z

    move-result v0

    const/4 v2, 0x5

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x5

    const v1, 0x7f07001d

    const/4 v2, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver2;->ActionOnNode(ILcom/arcai/netcut/JNetWorkNode2;)V

    goto :goto_0

    const/4 v2, 0x7

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const v1, 0x7f070011

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver2;->ActionOnNode(ILcom/arcai/netcut/JNetWorkNode2;)V

    :goto_0
    return-void

    const/4 v1, 0x5
.end method

.method static synthetic access$002(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Z)Z
    .locals 1

    iput-boolean p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_bSpeedUIExpand:Z

    const/4 v0, 0x1

    return p1

    const/4 v0, 0x2
.end method

.method public static hideSoftKeyboard(Landroid/app/Activity;)V
    .locals 3

    if-nez p0, :cond_0

    const/4 v2, 0x6

    return-void

    const/4 v0, 0x3

    :cond_0
    const-string v0, "input_method"

    const/4 v2, 0x3

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;

    move-result-object p0

    const/4 v2, 0x4

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    const/4 v2, 0x3

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public GetNamePosition(Ljava/lang/String;)I
    .locals 5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v1, 0x0

    :goto_0
    const/4 v4, 0x0

    if-ge v1, v0, :cond_3

    const/4 v4, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v2

    iget-object v2, v2, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v2, v1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object v2

    const/4 v4, 0x7

    check-cast v2, Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v4, 0x5

    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    return v1

    const/4 v2, 0x0

    :cond_0
    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->GetTitle()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_1

    return v1

    const/4 v1, 0x4

    :cond_1
    invoke-virtual {v2}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x5

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v4, 0x2

    if-eqz v2, :cond_2

    const/4 v4, 0x1

    return v1

    const/4 v3, 0x2

    :cond_2
    const/4 v4, 0x6

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    const/4 v4, 0x3

    :cond_3
    const/4 p1, -0x7

    const/4 p1, -0x1

    const/4 v4, 0x3

    return p1

    const/4 v4, 0x5
.end method

.method public OnNetworkUserDataChanged()V
    .locals 3

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_JNetWorkNodeAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    const/4 v2, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->notifyDataSetChanged()V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_netcount

    const v1, 0x7f07011d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_netcount

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v1

    if-eqz v1, :cond_netcount

    iget-object v1, v1, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    if-eqz v1, :cond_netcount

    invoke-virtual {v1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetUserCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_netcount
    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewNoDriver:Landroid/view/View;

    const/4 v2, 0x6

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v2, 0x7

    if-nez v0, :cond_0

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x7

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetUserCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewNoDriver:Landroid/view/View;

    const/4 v2, 0x0

    const/16 v1, 0x8

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void

    const/4 v2, 0x1
.end method

.method public OnTimerSetup(Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v2, 0x2

    iput-object p1, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

    new-instance p1, Landroid/content/Intent;

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v2, 0x4

    const-class v1, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const-class v1, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v2, 0x7

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public OnUIDataChange()V
    .locals 5

    const/4 v4, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v4, 0x2

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x1

    if-eqz v0, :cond_0

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v1

    const/4 v4, 0x3

    iget-object v1, v1, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget v1, v1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v4, 0x0

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_AllSpeedLimit:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x4

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v4, 0x3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetTotalSpeedLimitImg(I)V

    :cond_0
    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v4, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_DefenderSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v1, 0x1

    const/4 v4, 0x6

    const/4 v2, 0x0

    const/4 v4, 0x6

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v4, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_DefenderSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x5

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v4, 0x3

    if-nez v0, :cond_1

    move v0, v2

    const/4 v4, 0x4

    goto :goto_0

    const/4 v0, 0x6

    :cond_1
    const/4 v4, 0x7

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ProtectionButton:Landroid/widget/ToggleButton;

    invoke-virtual {v3, v0}, Landroid/widget/ToggleButton;->setChecked(Z)V

    :cond_2
    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v4, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_NetLockSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    if-eqz v0, :cond_5

    const/4 v4, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v4, 0x3

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_NetLockSetting:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iget v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    if-nez v0, :cond_3

    const/4 v4, 0x0

    move v1, v2

    :cond_3
    const/4 v4, 0x2

    if-eqz v1, :cond_4

    const/4 v4, 0x6

    const-string v0, "android.resource://com.arcai.netcut/drawable/net_lock"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_1

    const/4 v3, 0x3

    :cond_4
    const-string v0, "android.resource://com.arcai.netcut/drawable/net_unlock"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_1
    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ImgButtonLockNet:Landroid/widget/ImageButton;

    const/4 v4, 0x5

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    :cond_5
    sget-object v0, Lcom/arcai/netcut/JNetWorkNode2;->m_sSearchStr:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x5

    if-eqz v0, :cond_6

    const/4 v4, 0x7

    const-string v0, "android.resource://com.arcai.netcut/drawable/search_empty"

    const/4 v4, 0x7

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v4, 0x2

    goto :goto_2

    const/4 v4, 0x2

    :cond_6
    const-string v0, "android.resource://com.arcai.netcut/drawable/search_name"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_2
    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_Search:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public SearchName(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x7

    sput-object v0, Lcom/arcai/netcut/JNetWorkNode2;->m_sSearchStr:Ljava/lang/String;

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->OnUIDataChange()V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->OnNetworkUserDataChanged()V

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->SearchName(Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method SetTotalSpeedLimit()V
    .locals 4

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedControl:Landroid/view/View;

    const/4 v3, 0x3

    invoke-static {v0}, Lcom/arcai/netcut/JExpandListView/JExpandView;->Expand(Landroid/view/View;)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v1

    const/4 v2, 0x5

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/arcai/netcut/JNetCutDriver2;->NodeSpeed(Lcom/arcai/netcut/JNetWorkNode2;I)V

    const/4 v3, 0x6

    return-void

    const/4 v0, 0x5
.end method

.method SetTotalSpeedLimitImg(I)V
    .locals 5

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedLimitStatusTxt:Landroid/widget/TextView;

    const/4 v4, 0x7

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x4

    const v3, 0x7f0d007a

    invoke-static {v2, v3}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 p1, p1, 0x19

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "%"

    const/4 v4, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "totalspeed"

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x3

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "android.resource://com.arcai.netcut/drawable/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedLimit:Landroid/widget/ImageButton;

    const/4 v4, 0x6

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    nop

    return-void

    const/4 v1, 0x2
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v3, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    const/4 v3, 0x6

    goto/16 :goto_0

    const/4 v1, 0x3

    :sswitch_0
    const/4 v3, 0x4

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x2

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode2;

    if-nez p1, :cond_0

    nop

    return-void

    const/4 v2, 0x6

    :cond_0
    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->OnOffNode(Lcom/arcai/netcut/JNetWorkNode2;)V

    goto/16 :goto_0

    const/4 v0, 0x6

    :sswitch_1
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x1

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x1

    if-nez p1, :cond_1

    const/4 v3, 0x1

    return-void

    const/4 v1, 0x7

    :cond_1
    invoke-direct {p0, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->DlgSetNodeName(Lcom/arcai/netcut/JNetWorkNode2;)V

    goto/16 :goto_0

    const/4 v2, 0x6

    :sswitch_2
    const/4 v3, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    const/4 v3, 0x4

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetTotalSpeedLimitImg(I)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetTotalSpeedLimit()V

    goto/16 :goto_0

    const/4 v0, 0x7

    :sswitch_3
    const/4 v3, 0x1

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SearchName(Ljava/lang/String;)V

    const/4 v3, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->DlgSearchName()V

    const/4 v3, 0x4

    goto/16 :goto_0

    const/4 v2, 0x5

    :sswitch_4
    const/4 v3, 0x1

    const-string p1, ""

    const/4 v3, 0x6

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SearchName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v3, 0x6

    const/4 v0, 0x2

    const/4 v3, 0x1

    invoke-virtual {p1, v0, v2}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    goto/16 :goto_0

    const/4 v2, 0x0

    :sswitch_5
    new-instance p1, Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x0

    const v1, 0x7f0d0065

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d0062

    const/4 v3, 0x4

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {v0, v2}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v3, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d0063

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    new-instance v1, Lcom/arcai/netcut/UI/JNetCutUserListFragment$3;

    const/4 v3, 0x7

    invoke-direct {v1, p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$3;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V

    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    const/4 v3, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x1

    const v1, 0x7f0d0064

    const/4 v3, 0x6

    invoke-static {v0, v1}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    new-instance v1, Lcom/arcai/netcut/UI/JNetCutUserListFragment$4;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$4;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V

    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog$Builder;->create()Landroid/support/v7/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog;->show()V

    goto/16 :goto_0

    const/4 v2, 0x5

    :sswitch_6
    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    const/4 v0, 0x2

    const/4 v0, 0x4

    const/4 v3, 0x6

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetTotalSpeedLimitImg(I)V

    const/4 v3, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetTotalSpeedLimit()V

    const/4 v3, 0x5

    goto :goto_0

    const/4 v0, 0x6

    :sswitch_7
    const/4 v3, 0x3

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v3, 0x1

    if-nez v0, :cond_2

    nop

    return-void

    const/4 v0, 0x7

    :cond_2
    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->GetIsPro()Z

    move-result v0

    const/4 v3, 0x2

    if-eqz v0, :cond_3

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getCopyMac()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcai/netcut/tools2;->setClipboard(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v3, 0x7

    goto :goto_0

    const/4 v3, 0x0

    :cond_3
    const/4 v3, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    iget-object p1, p1, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x7

    const v2, 0x7f0d0085

    const/4 v3, 0x1

    invoke-static {v0, v2}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    goto :goto_0

    const/4 v1, 0x3

    :sswitch_8
    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ProtectionButton:Landroid/widget/ToggleButton;

    invoke-virtual {p1}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result p1

    const/4 v3, 0x2

    if-eqz p1, :cond_4

    const/4 v3, 0x5

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v3, 0x6

    invoke-virtual {p1, v2, v2}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    goto :goto_0

    const/4 v3, 0x7

    :cond_4
    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v1}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    goto :goto_0

    const/4 v0, 0x0

    :sswitch_9
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x4

    if-nez p1, :cond_5

    nop

    return-void

    const/4 v0, 0x5

    :cond_5
    const/4 v3, 0x1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->OnTimerSetup(Lcom/arcai/netcut/JNetWorkNode2;)V

    :goto_0
    return-void

    const/4 v3, 0x1

    :sswitch_data_0
    .sparse-switch
        0x7f070004 -> :sswitch_9
        0x7f070040 -> :sswitch_8
        0x7f070085 -> :sswitch_7
        0x7f07008c -> :sswitch_6
        0x7f07008d -> :sswitch_5
        0x7f07008f -> :sswitch_4
        0x7f070090 -> :sswitch_3
        0x7f070093 -> :sswitch_2
        0x7f0700a7 -> :sswitch_1
        0x7f0700b8 -> :sswitch_0
        0x7f0700bd -> :sswitch_1
    .end sparse-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x2

    invoke-super {p0, p1}, Lcom/arcai/netcut/JFragmentBase;->onCreate(Landroid/os/Bundle;)V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p2, 0x7f090038

    const/4 v1, 0x7

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f0700b5

    const/4 v1, 0x2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewNoDriver:Landroid/view/View;

    const/4 v1, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f0700b4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListViewBase;

    const/4 v1, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_NetworkNodesView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v1, 0x3

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-direct {p1, p3, p2, p0, v0}, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;-><init>(Landroid/content/Context;ILandroid/view/View$OnClickListener;Lcom/arcai/netcut/JExpandListView/JListItemManager;)V

    const/4 v1, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_JNetWorkNodeAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_NetworkNodesView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

    const/4 v1, 0x3

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_JNetWorkNodeAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/JExpandListView/JListViewBase;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_NetworkNodesView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

    invoke-virtual {p1, p0}, Lcom/arcai/netcut/JExpandListView/JListViewBase;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const/4 v1, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x0

    const p2, 0x7f070094

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x3

    check-cast p1, Landroid/widget/ImageButton;

    const/4 v1, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedLimit:Landroid/widget/ImageButton;

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f07008d

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x6

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ImgButtonLockNet:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f07008f

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x3

    check-cast p1, Landroid/widget/ImageButton;

    const/4 v1, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_Scan:Landroid/widget/ImageButton;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f070090

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_Search:Landroid/widget/ImageButton;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f070040

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    check-cast p1, Landroid/widget/ToggleButton;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ProtectionButton:Landroid/widget/ToggleButton;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f070108

    const/4 v1, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedControl:Landroid/view/View;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x3

    const p2, 0x7f0700db

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x6

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f070093

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x1

    check-cast p1, Landroid/widget/ImageButton;

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ImgTotalCut:Landroid/widget/ImageButton;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x1

    const p2, 0x7f07008c

    const/4 v1, 0x2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ImgTotalFull:Landroid/widget/ImageButton;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    const p2, 0x7f0700dc

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x3

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedLimitStatusTxt:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    const/4 v1, 0x6

    const/4 p2, 0x4

    const/4 v1, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    const/4 p2, 0x1

    const/4 v1, 0x5

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ImgTotalCut:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ImgTotalFull:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SeekBarSpeedLimit:Landroid/widget/SeekBar;

    const/4 v1, 0x5

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const/4 v1, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ProtectionButton:Landroid/widget/ToggleButton;

    const/4 v1, 0x1

    invoke-virtual {p1, p0}, Landroid/widget/ToggleButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_Scan:Landroid/widget/ImageButton;

    const/4 v1, 0x7

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_Search:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ImgButtonLockNet:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedLimit:Landroid/widget/ImageButton;

    const/4 v1, 0x2

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedControl:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedLimit:Landroid/widget/ImageButton;

    new-instance p2, Lcom/arcai/netcut/UI/JNetCutUserListFragment$5;

    const/4 v1, 0x6

    invoke-direct {p2, p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment$5;-><init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-boolean p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_bSpeedUIExpand:Z

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedControl:Landroid/view/View;

    invoke-static {p1, p2}, Lcom/arcai/netcut/JExpandListView/JExpandView;->SetExpand(ZLandroid/view/View;)V

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->OnNetworkUserDataChanged()V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_ViewRoot:Landroid/view/View;

    return-object p1

    const/4 v0, 0x7
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1

    const/4 v0, 0x2

    return-void

    const/4 v0, 0x3
.end method

.method public onNothingSelected()V
    .locals 3

    const/4 v2, 0x3

    const-string v0, "PieChart"

    const-string v1, "nothing selected"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v1, 0x6
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    const/4 v0, 0x3

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetTotalSpeedLimitImg(I)V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public onResume()V
    .locals 0

    invoke-super {p0}, Lcom/arcai/netcut/JFragmentBase;->onResume()V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    const/4 v0, 0x7

    return-void

    const/4 v0, 0x0
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetTotalSpeedLimit()V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public onValueSelected(Lcom/github/mikephil/charting/data/Entry;ILcom/github/mikephil/charting/highlight/Highlight;)V
    .locals 3

    if-nez p1, :cond_0

    nop

    return-void

    const/4 v1, 0x2

    :cond_0
    const-string p3, "VAL SELECTED"

    const/4 v2, 0x2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/github/mikephil/charting/data/Entry;->getVal()F

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    const-string v1, ", xIndex: "

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {p1}, Lcom/github/mikephil/charting/data/Entry;->getXIndex()I

    move-result p1

    const/4 v2, 0x6

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", DataSet index: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v1, 0x0
.end method
