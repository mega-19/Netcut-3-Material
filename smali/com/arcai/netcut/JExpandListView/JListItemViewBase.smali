.class public Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
.super Lcom/arcai/netcut/JExpandListView/JExpandView;

# interfaces
.implements Lcom/arcai/netcut/JExpandListView/JListItemViewInterFace;
.implements Landroid/view/View$OnClickListener;


# instance fields
.field body:Landroid/view/View;

.field group:Landroid/view/View;

.field groupCount:Landroid/widget/TextView;

.field groupName:Landroid/widget/TextView;

.field head:Landroid/view/View;

.field public m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

.field public m_UI:Lcom/arcai/netcut/JFragmentBase;

.field public m_nResourceID:I

.field public m_nTypeID:I

.field root:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JExpandView;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public GetResourceID()I
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_nResourceID:I

    const/4 v1, 0x0

    return v0

    const/4 v1, 0x5
.end method

.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 1

    return-void

    const/4 v0, 0x2
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public PumpUpViewID(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 3

    move-object v0, p2

    move-object v0, p2

    const/4 v2, 0x2

    check-cast v0, Lcom/arcai/netcut/JFragmentBase;

    const/4 v2, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    const v0, 0x7f0700c5

    const/4 v2, 0x5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->root:Landroid/view/View;

    const v0, 0x7f070074

    const/4 v2, 0x7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->group:Landroid/view/View;

    const v0, 0x7f070076

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x5

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->groupName:Landroid/widget/TextView;

    const v0, 0x7f070075

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Landroid/widget/TextView;

    const/4 v2, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->groupCount:Landroid/widget/TextView;

    const v0, 0x7f070077

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->head:Landroid/view/View;

    const v0, 0x7f070030

    const/4 v2, 0x5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x2

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->body:Landroid/view/View;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->head:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->body:Landroid/view/View;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->head:Landroid/view/View;

    new-instance v1, Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;

    const/4 v2, 0x7

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;-><init>(Lcom/arcai/netcut/JExpandListView/JListItemViewBase;)V

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    nop

    return-void

    const/4 v2, 0x1
.end method

.method public TypeID()I
    .locals 2

    const/4 v1, 0x7

    iget v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_nTypeID:I

    return v0

    const/4 v1, 0x2
.end method

.method public UpdateView(Lcom/arcai/netcut/JExpandListView/JListItemBase;Z)V
    .locals 3

    const/4 v2, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->root:Landroid/view/View;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v2, 0x3

    iget-boolean v0, v0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHide:Z

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->SetExpand(ZLandroid/view/View;)V

    :cond_0
    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->group:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->group:Landroid/view/View;

    const/4 v2, 0x2

    invoke-static {p2, v0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->SetExpand(ZLandroid/view/View;)V

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->groupName:Landroid/widget/TextView;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->groupName:Landroid/widget/TextView;

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    iget-object v0, v0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sGroupName:Ljava/lang/String;

    const/4 v2, 0x3

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->groupCount:Landroid/widget/TextView;

    const/4 v2, 0x2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->groupCount:Landroid/widget/TextView;

    const/4 v2, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    iget v1, v1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_nGroupCount:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x6

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V

    return-void

    const/4 v0, 0x6
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    nop

    return-void

    const/4 v0, 0x7
.end method
