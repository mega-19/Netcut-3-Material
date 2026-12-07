.class public Lcom/arcai/netcut/JExpandListView/JListViewFastScan;
.super Lcom/arcai/netcut/JExpandListView/JListItemViewBase;


# instance fields
.field m_MessageFastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

.field public switchimage:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;-><init>()V

    const v0, 0x7f090045

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->m_nResourceID:I

    const/4 v1, 0x7

    const/16 v0, 0x16

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->m_nTypeID:I

    nop

    return-void

    const/4 v1, 0x0
.end method


# virtual methods
.method public GetImageUri(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Landroid/net/Uri;
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v3, 0x4

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 v3, 0x4

    const-string p1, "on"

    const/4 v3, 0x0

    goto :goto_0

    const/4 v2, 0x6

    :cond_0
    const/4 v3, 0x2

    const-string p1, "off"

    :goto_0
    const/4 v3, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x5

    const-string v2, "switch_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v3, 0x5

    return-object p1

    const/4 v3, 0x0
.end method

.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 1

    const/4 v0, 0x6

    const p2, 0x7f07008b

    const/4 v0, 0x7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x4

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->switchimage:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->switchimage:Landroid/widget/ImageView;

    const/4 v0, 0x2

    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x1

    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 2

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->m_MessageFastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->switchimage:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->m_MessageFastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v1, 0x6

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->GetImageUri(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->switchimage:Landroid/widget/ImageView;

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->m_MessageFastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v1, 0x3

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    nop

    return-void

    const/4 v1, 0x3
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f07008b

    if-eq p1, v0, :cond_0

    goto :goto_0

    const/4 v2, 0x4

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->m_MessageFastScan:Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x1

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v2, 0x1

    const/4 v0, 0x1

    const/4 v2, 0x7

    if-ne p1, v0, :cond_1

    const/4 v0, 0x0

    :cond_1
    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewFastScan;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    const/4 v2, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v2, 0x2

    const/16 v1, 0x16

    const/4 v2, 0x7

    invoke-virtual {p1, v1, v0}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    :goto_0
    return-void

    const/4 v2, 0x4
.end method
