.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arcai/netcut/JIPCMessageViewBase;


# instance fields
.field public method1:Landroid/widget/ImageView;

.field public method2:Landroid/widget/ImageView;

.field public method3:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public GetImageUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switch_"

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x6

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    const/4 v1, 0x4
.end method

.method public GetResourceID()I
    .locals 2

    const/4 v1, 0x1

    const v0, 0x7f090043

    return v0

    const/4 v1, 0x1
.end method

.method public PumpUpViewID(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f070087

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x7

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const v0, 0x7f070088

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method2:Landroid/widget/ImageView;

    const v0, 0x7f070089

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x6

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method3:Landroid/widget/ImageView;

    const/4 v1, 0x2

    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v1, 0x0

    return-void

    const/4 v1, 0x1
.end method

.method public TypeID()I
    .locals 2

    const/4 v0, 0x5

    return v0

    const/4 v1, 0x6
.end method

.method public UpdateView(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 3

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const/4 v2, 0x1

    const-string v1, "off"

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method2:Landroid/widget/ImageView;

    const-string v1, "off"

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method3:Landroid/widget/ImageView;

    const-string v1, "off"

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method3:Landroid/widget/ImageView;

    const/4 v2, 0x7

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method2:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const/4 v2, 0x2

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x2

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v2, 0x4

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    const/4 v2, 0x0

    :pswitch_0
    const/4 v2, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method3:Landroid/widget/ImageView;

    const/4 v2, 0x7

    const-string v0, "on"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    goto :goto_0

    const/4 v0, 0x6

    :pswitch_1
    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method2:Landroid/widget/ImageView;

    const/4 v2, 0x0

    const-string v0, "on"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v2, 0x5

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x2

    goto :goto_0

    const/4 v0, 0x1

    :pswitch_2
    iget-object p1, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->method1:Landroid/widget/ImageView;

    const-string v0, "on"

    const/4 v2, 0x7

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewCutOffMethod;->GetImageUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
