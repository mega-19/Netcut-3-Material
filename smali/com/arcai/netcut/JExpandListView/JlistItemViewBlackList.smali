.class public Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;
.super Lcom/arcai/netcut/JExpandListView/JListItemViewBase;


# instance fields
.field public m_Img_blacklist:Landroid/widget/ImageView;

.field public m_Mac:Landroid/widget/TextView;

.field public m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

.field public m_Name:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x4

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;-><init>()V

    const v0, 0x7f090041

    const/4 v1, 0x1

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_nResourceID:I

    const/16 v0, 0x14

    const/4 v1, 0x0

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_nTypeID:I

    return-void

    const/4 v1, 0x7
.end method


# virtual methods
.method public GetImageUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v3, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "blacklist_"

    const/4 v3, 0x3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x7

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    const/4 v0, 0x7
.end method

.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2

    const v0, 0x7f070084

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Img_blacklist:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Img_blacklist:Landroid/widget/ImageView;

    const/4 v1, 0x2

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x0

    const v0, 0x7f07002e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Name:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Name:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x0

    const p2, 0x7f07002f

    const/4 v1, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v1, 0x4

    check-cast p2, Landroid/widget/TextView;

    const/4 v1, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Mac:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    nop

    return-void

    const/4 v1, 0x7
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 2

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Img_blacklist:Landroid/widget/ImageView;

    const-string v0, "on"

    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Img_blacklist:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Name:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    const/4 v1, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Name:Landroid/widget/TextView;

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    const/4 v1, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_Mac:Landroid/widget/TextView;

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    iget-object v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sMacStr:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 v1, 0x1

    return-void

    const/4 v1, 0x1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v2, 0x6

    const v0, 0x7f070084

    if-eq p1, v0, :cond_0

    goto :goto_0

    const/4 v1, 0x2

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewBlackList;->m_MessageBlackListItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    const/4 v2, 0x0

    iget-object v0, v0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;->m_sMacBuf:[B

    const/4 v2, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->NodeBlackList([BZ)V

    :goto_0
    nop

    return-void

    const/4 v2, 0x5
.end method
