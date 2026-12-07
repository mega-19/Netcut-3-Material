.class public Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;
.super Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public m_MessageCutOffMethod:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

.field public method1:Landroid/widget/ImageView;

.field public method2:Landroid/widget/ImageView;

.field public method3:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;-><init>()V

    const v0, 0x7f090043

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->m_nResourceID:I

    const/4 v0, 0x5

    const/4 v1, 0x4

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public GetImageUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switch_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x6

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x3

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v3, 0x0

    return-object p1

    const/4 v2, 0x3
.end method

.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 1

    const/4 v0, 0x6

    const p2, 0x7f070087

    const/4 v0, 0x3

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x7

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const/4 v0, 0x2

    const p2, 0x7f070088

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x2

    check-cast p2, Landroid/widget/ImageView;

    const/4 v0, 0x1

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method2:Landroid/widget/ImageView;

    const p2, 0x7f070089

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x6

    check-cast p2, Landroid/widget/ImageView;

    const/4 v0, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method3:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method1:Landroid/widget/ImageView;

    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x4

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method2:Landroid/widget/ImageView;

    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method3:Landroid/widget/ImageView;

    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x2

    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 3

    const/4 v2, 0x6

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->m_MessageCutOffMethod:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const-string v1, "off"

    const/4 v2, 0x0

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method2:Landroid/widget/ImageView;

    const-string v1, "off"

    const/4 v2, 0x2

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method3:Landroid/widget/ImageView;

    const-string v1, "off"

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method3:Landroid/widget/ImageView;

    const/4 v2, 0x6

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method2:Landroid/widget/ImageView;

    const/4 v2, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const/4 v2, 0x7

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x4

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    const/4 v2, 0x7

    :pswitch_0
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method3:Landroid/widget/ImageView;

    const/4 v2, 0x3

    const-string v0, "on"

    const/4 v2, 0x7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v2, 0x7

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    goto :goto_0

    const/4 v0, 0x7

    :pswitch_1
    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method2:Landroid/widget/ImageView;

    const-string v0, "on"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    goto :goto_0

    const/4 v2, 0x5

    :pswitch_2
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const/4 v2, 0x5

    const-string v0, "on"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    :goto_0
    nop

    return-void

    const/4 v0, 0x7

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v2, 0x1

    const/4 v0, 0x5

    packed-switch p1, :pswitch_data_0

    const/4 v2, 0x0

    goto :goto_0

    const/4 v1, 0x0

    :pswitch_0
    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v2, 0x7

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    const/4 v2, 0x7

    goto :goto_0

    const/4 v0, 0x4

    :pswitch_1
    const/4 v2, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v2, 0x5

    const/4 v1, 0x1

    const/4 v2, 0x7

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    const/4 v2, 0x2

    goto :goto_0

    const/4 v0, 0x3

    :pswitch_2
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewCutOffMethod;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v1, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    :goto_0
    return-void

    const/4 v0, 0x0

    :pswitch_data_0
    .packed-switch 0x7f070087
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
