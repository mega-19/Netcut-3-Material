.class public Lcom/arcai/netcut/UI/Schedule_Offline_dlg;
.super Landroid/support/v4/app/FragmentActivity;


# instance fields
.field private OneTimeLeftMinutes:Landroid/widget/EditText;

.field adRequest:Lcom/google/android/gms/ads/AdRequest;

.field mAdView:Lcom/google/android/gms/ads/AdView;

.field private m_NetWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

.field private m_nFinishHour:I

.field private m_nFinishMinute:I

.field private m_nOneTimeOffLineLeftMinutes:I

.field private m_nStartHour:I

.field private m_nStartMinute:I

.field private m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

.field t:Landroid/app/TimePickerDialog$OnTimeSetListener;

.field t_end:Landroid/app/TimePickerDialog$OnTimeSetListener;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    const/4 v1, 0x5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    nop

    return-void

    const/4 v0, 0x7
.end method

.method private HideAd()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$7;

    const/4 v1, 0x2

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$7;-><init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x5
.end method

.method static synthetic access$000(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I
    .locals 1

    const/4 v0, 0x5

    iget p0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    const/4 v0, 0x4

    return p0

    const/4 v0, 0x7
.end method

.method static synthetic access$002(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I
    .locals 1

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    const/4 v0, 0x0

    return p1

    const/4 v0, 0x2
.end method

.method static synthetic access$100(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I
    .locals 1

    iget p0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartMinute:I

    return p0

    const/4 v0, 0x3
.end method

.method static synthetic access$102(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I
    .locals 1

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartMinute:I

    const/4 v0, 0x6

    return p1

    const/4 v0, 0x7
.end method

.method static synthetic access$200(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I
    .locals 1

    iget p0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishHour:I

    return p0

    const/4 v0, 0x2
.end method

.method static synthetic access$202(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I
    .locals 1

    const/4 v0, 0x4

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishHour:I

    return p1

    const/4 v0, 0x4
.end method

.method static synthetic access$300(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I
    .locals 1

    const/4 v0, 0x6

    iget p0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishMinute:I

    const/4 v0, 0x1

    return p0

    const/4 v0, 0x7
.end method

.method static synthetic access$302(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I
    .locals 1

    const/4 v0, 0x1

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishMinute:I

    const/4 v0, 0x5

    return p1

    const/4 v0, 0x7
.end method


# virtual methods
.method public ShowAd()V
    .locals 2

    const/4 v1, 0x0

    new-instance v0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$6;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$6;-><init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)V

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x7
.end method

.method public SyncUIData()V
    .locals 4

    const v0, 0x7f0700c9

    const/4 v3, 0x7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    invoke-static {v2}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    const/4 v3, 0x5

    invoke-static {v2}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0700c7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x6

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x2

    iget v2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishHour:I

    const/4 v3, 0x4

    invoke-static {v2}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    iget v2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishMinute:I

    invoke-static {v2}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x3

    const v0, 0x7f070002

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    const/4 v3, 0x2

    iget v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const/4 v3, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    return-void

    const/4 v1, 0x1
.end method

.method public onAddOneTimeClick(Landroid/view/View;)V
    .locals 2

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->OneTimeLeftMinutes:Landroid/widget/EditText;

    const/4 v1, 0x6

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/4 v1, 0x5

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/4 v1, 0x1

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    iget p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    add-int/lit8 p1, p1, 0xa

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const/4 v1, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->OneTimeLeftMinutes:Landroid/widget/EditText;

    iget v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const/4 v1, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    nop

    return-void

    const/4 v1, 0x0
.end method

.method public onCancel(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->finish()V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public onClear(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    const/4 p1, 0x0

    const/4 v0, 0x0

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    const/4 v0, 0x3

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishHour:I

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartMinute:I

    const/4 v0, 0x7

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishMinute:I

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const/4 v0, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->SyncUIData()V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lcom/arcai/netcut/MdSettings;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method


.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f090059

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->setContentView(I)V

    const/4 v3, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->getApplication()Landroid/app/Application;

    move-result-object p1

    const/4 v3, 0x5

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    const/4 v3, 0x7

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "OK"

    const/4 v1, 0x3

    const/4 v1, 0x0

    const/4 v3, 0x5

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Error"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v3, 0x7

    const-string v0, "User not active, please do Rescan."

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v3, 0x1

    const/4 v0, 0x0

    const/4 v3, 0x3

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "_Yes"

    new-instance v1, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$1;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$1;-><init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v3, 0x2

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    nop

    return-void

    const/4 v2, 0x2

    :cond_0
    iget-object v0, p1, Lcom/arcai/netcut/JNetCutDriver2;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

    iput-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_NetWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const v0, 0x7f0700ca

    const/4 v3, 0x3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x1

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_NetWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x6

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetWorkNode2;->GetTitle()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/arcai/netcut/JNetCutDriver2;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->GetScheduleStartHour()I

    move-result v0

    const/4 v3, 0x5

    iput v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    const/4 v3, 0x1

    iget-object v0, p1, Lcom/arcai/netcut/JNetCutDriver2;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->GetScheduleStartMin()I

    move-result v0

    const/4 v3, 0x1

    iput v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartMinute:I

    const/4 v3, 0x1

    iget-object v0, p1, Lcom/arcai/netcut/JNetCutDriver2;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetWorkNode2;->GetOneTimeLeftScheduleOffMinutes()I

    move-result v0

    const/4 v3, 0x2

    iput v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const v0, 0x7f070002

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x7

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->OneTimeLeftMinutes:Landroid/widget/EditText;

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->OneTimeLeftMinutes:Landroid/widget/EditText;

    const/4 v3, 0x5

    iget v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0700c9

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;-><init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;Landroid/widget/Button;)V

    iput-object v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->t:Landroid/app/TimePickerDialog$OnTimeSetListener;

    const/4 v3, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    invoke-static {v2}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    iget v2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartMinute:I

    invoke-static {v2}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x2

    new-instance v1, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;-><init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)V

    const/4 v3, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v3, 0x3

    const v0, 0x7f0700c7

    const/4 v3, 0x7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v1, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;

    const/4 v3, 0x2

    invoke-direct {v1, p0, v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;-><init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;Landroid/widget/Button;)V

    const/4 v3, 0x5

    iput-object v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->t_end:Landroid/app/TimePickerDialog$OnTimeSetListener;

    iget-object v1, p1, Lcom/arcai/netcut/JNetCutDriver2;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x4

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetWorkNode2;->GetScheduleEndHour()I

    move-result v1

    const/4 v3, 0x3

    iput v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishHour:I

    iget-object p1, p1, Lcom/arcai/netcut/JNetCutDriver2;->m_NetworkNode_Operation:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v3, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetScheduleEndMin()I

    move-result p1

    const/4 v3, 0x2

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishMinute:I

    const/4 v3, 0x3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x1

    iget v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishHour:I

    invoke-static {v1}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    iget v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishMinute:I

    const/4 v3, 0x7

    invoke-static {v1}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance p1, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;

    invoke-direct {p1, p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;-><init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)V

    const/4 v3, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v3, 0x6

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v3, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v3, 0x6

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v3, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutDriver2;->GetIsPro()Z

    :cond_1
    nop

    return-void

    const/4 v3, 0x0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/4 v2, 0x5

    const v1, 0x7f0a0002

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    const/4 v2, 0x0

    return p1

    const/4 v2, 0x1
.end method

.method protected onDestroy()V
    .locals 2

    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    const/4 v2, 0x6

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f07001f

    const/4 v2, 0x6

    if-ne v0, v1, :cond_0

    const/4 v2, 0x6

    const/4 p1, 0x1

    return p1

    const/4 v2, 0x4

    :cond_0
    const/4 v2, 0x7

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    const/4 v0, 0x7
.end method

.method public onSet(Landroid/view/View;)V
    .locals 7

    const/4 v6, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_NetWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v6, 0x4

    iget v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartHour:I

    iget v2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nStartMinute:I

    iget v3, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishHour:I

    iget v4, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nFinishMinute:I

    iget p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    mul-int/lit8 v5, p1, 0x3c

    const/4 v6, 0x6

    invoke-virtual/range {v0 .. v5}, Lcom/arcai/netcut/JNetWorkNode2;->SetScheduleTime(IIIII)V

    const/4 v6, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v6, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_NetWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v6, 0x1

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JNetCutDriver2;->Schedule(Lcom/arcai/netcut/JNetWorkNode2;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->finish()V

    nop

    return-void

    const/4 v3, 0x2
.end method

.method public onSubOneTimeClick(Landroid/view/View;)V
    .locals 2

    const/4 v1, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->OneTimeLeftMinutes:Landroid/widget/EditText;

    const/4 v1, 0x2

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const/4 v1, 0x2

    iget p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    add-int/lit8 p1, p1, -0xa

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const/4 v1, 0x7

    iget p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    if-gtz p1, :cond_0

    const/4 p1, 0x2

    const/4 p1, 0x0

    iput p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->OneTimeLeftMinutes:Landroid/widget/EditText;

    iget v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->m_nOneTimeOffLineLeftMinutes:I

    const/4 v1, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    nop

    return-void

    const/4 v0, 0x1
.end method
