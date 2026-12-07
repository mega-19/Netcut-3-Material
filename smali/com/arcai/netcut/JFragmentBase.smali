.class public Lcom/arcai/netcut/JFragmentBase;
.super Landroid/support/v4/app/Fragment;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public m_Parent:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field public m_ParentActivity:Landroid/app/Activity;

.field public m_ViewRoot:Landroid/view/View;

.field public m_sTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, 0x4

    const/4 v0, 0x0

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_ParentActivity:Landroid/app/Activity;

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_Parent:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/arcai/netcut/JFragmentBase;->GetParentActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    const/4 v1, 0x4

    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const/4 v1, 0x7

    check-cast v0, Lcom/arcai/netcut/JNetCutApp;

    const/4 v1, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutApp;->getDriver2()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    return-object v0

    const/4 v0, 0x3
.end method

.method public GetParentActivity()Landroid/app/Activity;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_ParentActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_ParentActivity:Landroid/app/Activity;

    const/4 v1, 0x1

    goto :goto_0

    const/4 v1, 0x3

    :cond_0
    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/JFragmentBase;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    const/4 v1, 0x7

    const/4 v0, 0x0

    return-object v0

    const/4 v0, 0x5

    :cond_1
    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JFragmentBase;->SetParent(Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_ParentActivity:Landroid/app/Activity;

    return-object v0

    const/4 v0, 0x7
.end method

.method public SetParent(Landroid/app/Activity;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JFragmentBase;->m_ParentActivity:Landroid/app/Activity;

    iget-object p1, p0, Lcom/arcai/netcut/JFragmentBase;->m_ParentActivity:Landroid/app/Activity;

    const/4 v0, 0x5

    check-cast p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JFragmentBase;->m_Parent:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    return-void

    const/4 v0, 0x4
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/content/Context;)V

    const/4 v1, 0x7

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JFragmentBase;->SetParent(Landroid/app/Activity;)V

    :cond_0
    nop

    return-void

    const/4 v0, 0x1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x7

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public onDestroy()V
    .locals 4

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    iget-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_sTitle:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x3

    iget-object v2, p0, Lcom/arcai/netcut/JFragmentBase;->m_sTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Destory"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v2, 0x3
.end method

.method public onDestroyView()V
    .locals 4

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroyView()V

    iget-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_sTitle:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcai/netcut/JFragmentBase;->m_sTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " DestoryView"

    const/4 v3, 0x3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x7

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v3, 0x6
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public onResume()V
    .locals 4

    const/4 v3, 0x3

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    iget-object v0, p0, Lcom/arcai/netcut/JFragmentBase;->m_sTitle:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/JFragmentBase;->m_sTitle:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " OnResume"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v3, 0x6
.end method
