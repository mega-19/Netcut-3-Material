.class public Lcom/arcai/netcut/UI/JNetCutOptionFragment;
.super Lcom/arcai/netcut/JFragmentBase;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field private m_JSettingAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

.field private m_NetworkNodesView:Lcom/arcai/netcut/JExpandListView/JListViewBase;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/JFragmentBase;-><init>()V

    const/4 v1, 0x5

    const-string v0, "Options"

    const/4 v1, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_sTitle:Ljava/lang/String;

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public OnUIDataChange()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_JSettingAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;->notifyDataSetChanged()V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x7

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    const/4 v0, 0x3

    return-void

    const/4 v0, 0x6
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f090033

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v1, 0x5

    const p2, 0x7f0700a1

    const/4 v1, 0x6

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x6

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListViewBase;

    const/4 v1, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_NetworkNodesView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

    const/4 v1, 0x7

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->GetParentActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p3

    const/4 v1, 0x0

    iget-object p3, p3, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_options:Lcom/arcai/netcut/JExpandListView/JOptionItemManager;

    const v0, 0x7f07009f

    const/4 v1, 0x1

    invoke-direct {p1, p2, v0, p0, p3}, Lcom/arcai/netcut/JExpandListView/JListViewAdapter;-><init>(Landroid/content/Context;ILandroid/view/View$OnClickListener;Lcom/arcai/netcut/JExpandListView/JListItemManager;)V

    const/4 v1, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_JSettingAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_NetworkNodesView:Lcom/arcai/netcut/JExpandListView/JListViewBase;

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_JSettingAdapters:Lcom/arcai/netcut/JExpandListView/JListViewAdapter;

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/JExpandListView/JListViewBase;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_ViewRoot:Landroid/view/View;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->GetParentActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->m_ViewRoot:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdOptionsPanel;->attach(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    return-object p1

    const/4 v0, 0x7
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1

    return-void

    const/4 v0, 0x4
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x6
.end method
