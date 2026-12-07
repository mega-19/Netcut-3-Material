.class public Lcom/arcai/netcut/JGoProDlg;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field adRequest:Lcom/google/android/gms/ads/AdRequest;

.field mAdView:Lcom/google/android/gms/ads/AdView;

.field m_JMessageAdapters:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
            ">;"
        }
    .end annotation
.end field

.field private m_SettingView:Landroid/widget/ListView;

.field m_isScrolling:Z

.field private m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public OnDataChanged()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JGoProDlg;->m_JMessageAdapters:Landroid/widget/ArrayAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    nop

    return-void

    const/4 v1, 0x7
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    const/4 v4, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v4, 0x7

    const v1, 0x7f07008e

    const/4 v4, 0x6

    if-eq v0, v1, :cond_4

    const/4 v4, 0x1

    const v1, 0x7f070092

    const/4 v4, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x7

    const/4 v3, 0x1

    const/4 v4, 0x4

    if-eq v0, v1, :cond_2

    const/4 v4, 0x4

    const/4 v1, 0x5

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    const/4 v4, 0x0

    const-string v0, "Onclick View ID"

    const/4 v4, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    const/4 v4, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v4, 0x2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x4

    goto :goto_3

    const/4 v0, 0x0

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x5

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x6

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    if-ne p1, v3, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    move v2, v3

    move v2, v3

    :goto_0
    const/4 v4, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v4, 0x1

    const/16 v0, 0x16

    invoke-virtual {p1, v0, v2}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    goto :goto_3

    const/4 v3, 0x5

    :pswitch_1
    const/4 v4, 0x5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x1

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x3

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    if-ne p1, v3, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    const/4 v3, 0x7

    :cond_1
    move v2, v3

    move v2, v3

    :goto_1
    const/4 v4, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v4, 0x4

    const/4 v0, 0x6

    const/4 v4, 0x4

    invoke-virtual {p1, v0, v2}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    const/4 v4, 0x3

    goto :goto_3

    const/4 v0, 0x2

    :pswitch_2
    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v0, 0x2

    const/4 v0, 0x2

    invoke-virtual {p1, v1, v0}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    goto :goto_3

    const/4 v1, 0x6

    :pswitch_3
    const/4 v4, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    invoke-virtual {p1, v1, v3}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    const/4 v4, 0x4

    goto :goto_3

    const/4 v3, 0x2

    :pswitch_4
    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v4, 0x2

    invoke-virtual {p1, v1, v2}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    const/4 v4, 0x6

    goto :goto_3

    const/4 v2, 0x0

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x7

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v4, 0x6

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    if-ne p1, v3, :cond_3

    goto :goto_2

    const/4 v4, 0x2

    :cond_3
    const/4 v4, 0x6

    move v2, v3

    move v2, v3

    :goto_2
    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v4, 0x5

    const/16 v0, 0x8

    invoke-virtual {p1, v0, v2}, Lcom/arcai/netcut/JNetCutDriver;->ExecMainAction(II)V

    const/4 v4, 0x0

    goto :goto_3

    const/4 v2, 0x3

    :cond_4
    invoke-virtual {p0}, Lcom/arcai/netcut/JGoProDlg;->finish()V

    :goto_3
    const/4 v4, 0x5

    return-void

    const/4 v4, 0x5

    nop

    :pswitch_data_0
    .packed-switch 0x7f070087
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    const/4 v1, 0x5

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v1, 0x5

    const p1, 0x7f090020

    const/4 v1, 0x7

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JGoProDlg;->setContentView(I)V

    invoke-virtual {p0}, Lcom/arcai/netcut/JGoProDlg;->getApplication()Landroid/app/Application;

    move-result-object p1

    const/4 v1, 0x5

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v1, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver()Lcom/arcai/netcut/JNetCutDriver;

    move-result-object p1

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const p1, 0x7f0700b4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JGoProDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x6

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_SettingView:Landroid/widget/ListView;

    const/4 v1, 0x7

    new-instance p1, Lcom/arcai/netcut/JIPCMessageArrayAdapter;

    const/4 v1, 0x6

    invoke-direct {p1, p0}, Lcom/arcai/netcut/JIPCMessageArrayAdapter;-><init>(Lcom/arcai/netcut/JGoProDlg;)V

    iput-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_JMessageAdapters:Landroid/widget/ArrayAdapter;

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_SettingView:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/arcai/netcut/JGoProDlg;->m_JMessageAdapters:Landroid/widget/ArrayAdapter;

    const/4 v1, 0x7

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_SettingView:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_SettingView:Landroid/widget/ListView;

    new-instance v0, Lcom/arcai/netcut/JGoProDlg$1;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JGoProDlg$1;-><init>(Lcom/arcai/netcut/JGoProDlg;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg;->m_SettingView:Landroid/widget/ListView;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JGoProDlg;->registerForContextMenu(Landroid/view/View;)V

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/JGoProDlg;->OnDataChanged()V

    const/4 v1, 0x2

    return-void

    const/4 v1, 0x2
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x0
.end method

.method protected onPause()V
    .locals 3

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JGoProSettingManager;->SetMonitorContext(Lcom/arcai/netcut/JGoProDlg;)V

    const/4 v2, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    nop

    return-void

    const/4 v2, 0x5
.end method

.method protected onResume()V
    .locals 2

    const/4 v1, 0x3

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/arcai/netcut/JGoProDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x4

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    invoke-virtual {v0, p0}, Lcom/arcai/netcut/JGoProSettingManager;->SetMonitorContext(Lcom/arcai/netcut/JGoProDlg;)V

    return-void

    const/4 v0, 0x3
.end method
