.class public Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewSlowScan;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arcai/netcut/JIPCMessageViewBase;


# instance fields
.field public switchimage:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public GetImageUri(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Landroid/net/Uri;
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v3, 0x2

    iget p1, p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;->m_nValue:I

    const/4 v3, 0x1

    const/4 v1, 0x1

    const/4 v3, 0x5

    if-ne p1, v1, :cond_0

    const/4 v3, 0x2

    const-string p1, "on"

    goto :goto_0

    const/4 v0, 0x3

    :cond_0
    const-string p1, "off"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switch_"

    const/4 v3, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x3

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v3, 0x2

    return-object p1

    const/4 v1, 0x3
.end method

.method public GetResourceID()I
    .locals 2

    const v0, 0x7f090047

    return v0

    const/4 v1, 0x2
.end method

.method public PumpUpViewID(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f070092

    const/4 v1, 0x6

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewSlowScan;->switchimage:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    nop

    return-void

    const/4 v1, 0x7
.end method

.method public TypeID()I
    .locals 2

    const/4 v1, 0x2

    const/16 v0, 0x8

    const/4 v1, 0x1

    return v0

    const/4 v1, 0x2
.end method

.method public UpdateView(Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 3

    check-cast p1, Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewSlowScan;->switchimage:Landroid/widget/ImageView;

    const/4 v2, 0x5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewSlowScan;->GetImageUri(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JIPCMessage/JIPCMessageViewSlowScan;->switchimage:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    return-void

    const/4 v2, 0x3
.end method
