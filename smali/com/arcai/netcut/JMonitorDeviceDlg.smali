.class public Lcom/arcai/netcut/JMonitorDeviceDlg;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field adRequest:Lcom/google/android/gms/ads/AdRequest;

.field mAdView:Lcom/google/android/gms/ads/AdView;

.field private m_DeviceView:Landroid/widget/ListView;

.field m_JDeviceAdapters:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;",
            ">;"
        }
    .end annotation
.end field

.field m_isScrolling:Z

.field private m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

.field m_sWifiMac:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public OnDataChanged()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const v0, 0x7f07005d

    const/4 v2, 0x7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Landroid/widget/TextView;

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getApplication()Landroid/app/Application;

    move-result-object v1

    const/4 v2, 0x5

    check-cast v1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v2, 0x7

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetCutApp;->getDriver()Lcom/arcai/netcut/JNetCutDriver;

    move-result-object v1

    const/4 v2, 0x3

    iput-object v1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x1

    iget-object v1, v1, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    invoke-virtual {v1}, Lcom/arcai/netcut/JDeviceManager;->GetTitleTxt()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_JDeviceAdapters:Landroid/widget/ArrayAdapter;

    const/4 v2, 0x7

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    nop

    return-void

    const/4 v2, 0x4
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f07008e

    if-eq p1, v0, :cond_0

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    invoke-virtual {p0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->finish()V

    :goto_0
    nop

    return-void

    const/4 v0, 0x2
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lcom/arcai/netcut/MdSettings;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method


.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    const/4 v3, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f09001a

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JMonitorDeviceDlg;->setContentView(I)V

    const p1, 0x7f070023

    const p1, 0x7f0700b4

    const/4 v3, 0x0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JMonitorDeviceDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v3, 0x3

    check-cast p1, Landroid/widget/ListView;

    const/4 v3, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_DeviceView:Landroid/widget/ListView;

    const p1, 0x7f07005c

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JMonitorDeviceDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v3, 0x6

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_sWifiMac:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/arcai/netcut/tools;->GetWIFIIPStr(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_sWifiMac:Landroid/widget/TextView;

    const/4 v3, 0x5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    const-string v2, "Your system WIFI Address might be: \n"

    const/4 v3, 0x4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x4

    new-instance p1, Lcom/arcai/netcut/JDeviceArrayAdapter;

    const/4 v3, 0x2

    invoke-direct {p1, p0}, Lcom/arcai/netcut/JDeviceArrayAdapter;-><init>(Lcom/arcai/netcut/JMonitorDeviceDlg;)V

    const/4 v3, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_JDeviceAdapters:Landroid/widget/ArrayAdapter;

    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_DeviceView:Landroid/widget/ListView;

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_JDeviceAdapters:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 v3, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_DeviceView:Landroid/widget/ListView;

    const/4 v3, 0x3

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const/4 v3, 0x2

    const p1, 0x7f07005d

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JMonitorDeviceDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v3, 0x3

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v3, 0x7

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver()Lcom/arcai/netcut/JNetCutDriver;

    move-result-object v0

    const/4 v3, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v3, 0x0

    invoke-virtual {v0}, Lcom/arcai/netcut/JDeviceManager;->GetTitleTxt()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_DeviceView:Landroid/widget/ListView;

    new-instance v0, Lcom/arcai/netcut/JMonitorDeviceDlg$1;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JMonitorDeviceDlg$1;-><init>(Lcom/arcai/netcut/JMonitorDeviceDlg;)V

    const/4 v3, 0x6

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_DeviceView:Landroid/widget/ListView;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JMonitorDeviceDlg;->registerForContextMenu(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->OnDataChanged()V

    const/4 v3, 0x4

    return-void

    const/4 v0, 0x5
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v1, 0x3

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    nop

    return-void

    const/4 v1, 0x3
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1

    const/4 v0, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object p1, p1, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v0, 0x3

    iget-object p1, p1, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x1

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    iget-object p2, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/JNetCutDriver;->Sniff(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method protected onPause()V
    .locals 3

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v2, 0x3

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JDeviceManager;->SetMonitorContext(Lcom/arcai/netcut/JMonitorDeviceDlg;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void

    const/4 v2, 0x0
.end method

.method protected onResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v1, 0x4

    invoke-virtual {v0, p0}, Lcom/arcai/netcut/JDeviceManager;->SetMonitorContext(Lcom/arcai/netcut/JMonitorDeviceDlg;)V

    nop

    return-void

    const/4 v1, 0x3
.end method
