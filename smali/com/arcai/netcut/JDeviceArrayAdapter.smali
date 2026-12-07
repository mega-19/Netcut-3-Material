.class public Lcom/arcai/netcut/JDeviceArrayAdapter;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;",
        ">;"
    }
.end annotation


# instance fields
.field private final m_Context:Lcom/arcai/netcut/JMonitorDeviceDlg;

.field private m_DevManager:Lcom/arcai/netcut/JDeviceManager;

.field private m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JMonitorDeviceDlg;)V
    .locals 2

    const v0, 0x7f09003b

    invoke-direct {p0, p1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_Context:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_Context:Lcom/arcai/netcut/JMonitorDeviceDlg;

    invoke-virtual {p1}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getApplication()Landroid/app/Application;

    move-result-object p1

    const/4 v1, 0x1

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v1, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver()Lcom/arcai/netcut/JNetCutDriver;

    move-result-object p1

    const/4 v1, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x5

    iget-object p1, p1, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object p1, p1, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_Context:Lcom/arcai/netcut/JMonitorDeviceDlg;

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JDeviceManager;->SetMonitorContext(Lcom/arcai/netcut/JMonitorDeviceDlg;)V

    return-void

    const/4 v1, 0x6
.end method


# virtual methods
.method public getCount()I
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v1, 0x7

    iget-object v0, v0, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0

    const/4 v1, 0x4
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    iget-object p3, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v2, 0x4

    iget-object p3, p3, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    const/4 v2, 0x6

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x3

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;

    const/4 v2, 0x7

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/arcai/netcut/JDeviceArrayAdapter;->m_Context:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 v2, 0x0

    invoke-virtual {p2}, Lcom/arcai/netcut/JMonitorDeviceDlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v2, 0x4

    const p3, 0x7f090039

    const/4 v2, 0x4

    const/4 v0, 0x0

    const/4 v2, 0x5

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const/4 v2, 0x0

    new-instance p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;

    invoke-direct {p3}, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;-><init>()V

    const v0, 0x7f070083

    const/4 v2, 0x7

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->connection_img:Landroid/widget/ImageView;

    const/4 v2, 0x3

    const v0, 0x7f070113

    const/4 v2, 0x7

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->name:Landroid/widget/TextView;

    const/4 v2, 0x1

    const v0, 0x7f070110

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->ip:Landroid/widget/TextView;

    const/4 v2, 0x7

    const v0, 0x7f070111

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x6

    check-cast v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    iput-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->mac:Landroid/widget/TextView;

    const v0, 0x7f07010f

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->gate:Landroid/widget/TextView;

    const v0, 0x7f07010e

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Landroid/widget/TextView;

    const/4 v2, 0x1

    iput-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->connection:Landroid/widget/TextView;

    const/4 v2, 0x6

    const v0, 0x7f070112

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Landroid/widget/TextView;

    const/4 v2, 0x3

    iput-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->working:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x7

    goto :goto_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    const/4 v2, 0x5

    check-cast p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;

    :goto_0
    iget-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->connection_img:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->GetImageUri()Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x4

    iget-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->name:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sDevName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->ip:Landroid/widget/TextView;

    const/4 v2, 0x3

    iget-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sIPStr:Ljava/lang/String;

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->mac:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sMacStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    iget-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->gate:Landroid/widget/TextView;

    const/4 v2, 0x5

    iget-object v1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->m_sGateIPStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->connection:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->GetConnectionStr()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    iget-object p3, p3, Lcom/arcai/netcut/JDeviceArrayAdapter$ViewHolder;->working:Landroid/widget/TextView;

    const/4 v2, 0x7

    invoke-virtual {p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;->GetWorkingStr()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    return-object p2

    const/4 v0, 0x1
.end method
