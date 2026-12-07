.class public Lcom/arcai/netcut/JIPCMessageArrayAdapter;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;",
        ">;"
    }
.end annotation


# instance fields
.field private final m_Context:Lcom/arcai/netcut/JGoProDlg;

.field private m_DevManager:Lcom/arcai/netcut/JDeviceManager;

.field private m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JGoProDlg;)V
    .locals 2

    const/4 v1, 0x4

    const v0, 0x7f09003b

    const/4 v1, 0x6

    invoke-direct {p0, p1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_Context:Lcom/arcai/netcut/JGoProDlg;

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_Context:Lcom/arcai/netcut/JGoProDlg;

    invoke-virtual {p1}, Lcom/arcai/netcut/JGoProDlg;->getApplication()Landroid/app/Application;

    move-result-object p1

    const/4 v1, 0x0

    check-cast p1, Lcom/arcai/netcut/JNetCutApp;

    const/4 v1, 0x5

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetCutApp;->getDriver()Lcom/arcai/netcut/JNetCutDriver;

    move-result-object p1

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x7

    iget-object p1, p1, Lcom/arcai/netcut/JNetCutDriver;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_DevManager:Lcom/arcai/netcut/JDeviceManager;

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public getCount()I
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    invoke-virtual {v0}, Lcom/arcai/netcut/JGoProSettingManager;->GetCount()I

    move-result v0

    const/4 v1, 0x0

    return v0

    const/4 v0, 0x3
.end method

.method public getItemViewType(I)I
    .locals 2

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JGoProSettingManager;->GetType(I)I

    move-result p1

    const/4 v1, 0x0

    return p1

    const/4 v0, 0x3
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    iget-object p3, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x4

    iget-object p3, p3, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    invoke-virtual {p3, p1}, Lcom/arcai/netcut/JGoProSettingManager;->GetAt(I)Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    move-result-object p3

    const/4 v2, 0x0

    if-nez p2, :cond_0

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_Context:Lcom/arcai/netcut/JGoProDlg;

    invoke-virtual {v0}, Lcom/arcai/netcut/JGoProDlg;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v2, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v1, v1, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    const/4 v2, 0x3

    invoke-virtual {v1, p1}, Lcom/arcai/netcut/JGoProSettingManager;->GetViewHolder(I)Lcom/arcai/netcut/JIPCMessageViewBase;

    move-result-object p1

    const/4 v2, 0x5

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/arcai/netcut/JIPCMessageViewBase;->GetResourceID()I

    move-result p2

    const/4 v2, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-virtual {v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const/4 v2, 0x5

    invoke-interface {p1, p2}, Lcom/arcai/netcut/JIPCMessageViewBase;->PumpUpViewID(Landroid/view/View;)V

    goto :goto_0

    const/4 v2, 0x3

    :cond_0
    const/4 v2, 0x2

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x7

    check-cast p1, Lcom/arcai/netcut/JIPCMessageViewBase;

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    invoke-interface {p1, p3}, Lcom/arcai/netcut/JIPCMessageViewBase;->UpdateView(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V

    :cond_2
    return-object p2

    const/4 v0, 0x0
.end method

.method public getViewTypeCount()I
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessageArrayAdapter;->m_netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver;->m_ProSettingManager:Lcom/arcai/netcut/JGoProSettingManager;

    invoke-virtual {v0}, Lcom/arcai/netcut/JGoProSettingManager;->GetTypeCount()I

    move-result v0

    return v0

    const/4 v0, 0x0
.end method
