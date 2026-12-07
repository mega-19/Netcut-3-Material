.class public Lcom/arcai/netcut/InteractiveArrayAdapter;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/arcai/netcut/JNetWorkNode;",
        ">;"
    }
.end annotation


# instance fields
.field private final m_Context:Lcom/arcai/netcut/UI/MainActivity2;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 2

    const/4 v1, 0x1

    const v0, 0x7f09003b

    invoke-direct {p0, p1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/InteractiveArrayAdapter;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    nop

    return-void

    const/4 v1, 0x6
.end method


# virtual methods
.method public getCount()I
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/InteractiveArrayAdapter;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v1, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver;->getNodesCount()I

    move-result v0

    return v0

    const/4 v1, 0x5
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    iget-object p3, p0, Lcom/arcai/netcut/InteractiveArrayAdapter;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v4, 0x2

    iget-object p3, p3, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v4, 0x4

    invoke-virtual {p3, p1}, Lcom/arcai/netcut/JNetCutDriver;->getNode(I)Lcom/arcai/netcut/JNetWorkNode;

    move-result-object p3

    const/4 v4, 0x3

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/arcai/netcut/InteractiveArrayAdapter;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {p2}, Lcom/arcai/netcut/UI/MainActivity2;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v4, 0x7

    const v0, 0x7f09003b

    const/4 v4, 0x4

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const/4 v4, 0x7

    new-instance v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;

    const/4 v4, 0x6

    invoke-direct {v0}, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;-><init>()V

    const v1, 0x7f070078

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->header:Landroid/widget/TextView;

    const/4 v4, 0x4

    const v1, 0x7f0700b8

    const/4 v4, 0x7

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->on_off_image:Landroid/widget/ImageButton;

    const/4 v4, 0x0

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->on_off_image:Landroid/widget/ImageButton;

    iget-object v2, p0, Lcom/arcai/netcut/InteractiveArrayAdapter;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v4, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0700a7

    const/4 v4, 0x1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->name:Landroid/widget/TextView;

    const/4 v4, 0x5

    const v1, 0x7f070096

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->ip:Landroid/widget/TextView;

    const v1, 0x7f0700a2

    const/4 v4, 0x3

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x6

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->mac:Landroid/widget/TextView;

    const/4 v4, 0x4

    const v1, 0x7f070032

    const/4 v4, 0x3

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v4, 0x5

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->brand:Landroid/widget/TextView;

    const v1, 0x7f070034

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->brandimage:Landroid/widget/ImageView;

    const v1, 0x7f0700c1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x4

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->protection:Landroid/widget/TextView;

    const/4 v4, 0x6

    const v1, 0x7f0700c2

    const/4 v4, 0x7

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x0

    check-cast v1, Landroid/widget/ImageView;

    const/4 v4, 0x2

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->protectimage:Landroid/widget/ImageView;

    const/4 v4, 0x4

    const v1, 0x7f070028

    const/4 v4, 0x1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x4

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->attacker:Landroid/widget/TextView;

    const/4 v4, 0x2

    const v1, 0x7f070029

    const/4 v4, 0x6

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->attackimage:Landroid/widget/ImageView;

    const/4 v4, 0x5

    const v1, 0x7f070005

    const/4 v4, 0x3

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x7

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOff:Landroid/widget/TextView;

    const v1, 0x7f070004

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x3

    check-cast v1, Landroid/widget/ImageButton;

    const/4 v4, 0x2

    iput-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOffButton:Landroid/widget/ImageButton;

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOffButton:Landroid/widget/ImageButton;

    const/4 v4, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/InteractiveArrayAdapter;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    const/4 v2, 0x4

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x4

    check-cast v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;

    :goto_0
    if-nez p3, :cond_1

    goto/16 :goto_3

    const/4 v4, 0x6

    :cond_1
    const/4 v4, 0x5

    iget-boolean v1, p3, Lcom/arcai/netcut/JNetWorkNode;->m_bNeedHeader:Z

    const/4 v2, 0x4

    const/4 v2, 0x0

    const/4 v4, 0x5

    if-eqz v1, :cond_3

    const/4 v4, 0x5

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->header:Landroid/widget/TextView;

    const/4 v4, 0x1

    iget-object v3, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sHeaderName:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    const/4 v1, 0x1

    const/4 v4, 0x3

    if-le p1, v1, :cond_2

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOffButton:Landroid/widget/ImageButton;

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->on_off_image:Landroid/widget/ImageButton;

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 v4, 0x6

    goto :goto_1

    const/4 v3, 0x2

    :cond_2
    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOffButton:Landroid/widget/ImageButton;

    const/4 v4, 0x5

    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 v4, 0x0

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->on_off_image:Landroid/widget/ImageButton;

    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    :goto_1
    const/4 v4, 0x4

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->header:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v4, 0x2

    goto :goto_2

    const/4 v2, 0x2

    :cond_3
    const/4 v4, 0x4

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->header:Landroid/widget/TextView;

    const/4 v4, 0x2

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOffButton:Landroid/widget/ImageButton;

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->on_off_image:Landroid/widget/ImageButton;

    const/4 v4, 0x5

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    :goto_2
    const/4 v4, 0x4

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->brandimage:Landroid/widget/ImageView;

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_IconImg:Landroid/net/Uri;

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v4, 0x1

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->protectimage:Landroid/widget/ImageView;

    const/4 v4, 0x3

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_protectImg:Landroid/net/Uri;

    const/4 v4, 0x7

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v4, 0x7

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->attackimage:Landroid/widget/ImageView;

    const/4 v4, 0x7

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_attackImg:Landroid/net/Uri;

    const/4 v4, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v4, 0x4

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->on_off_image:Landroid/widget/ImageButton;

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_OnOffImg:Landroid/net/Uri;

    const/4 v4, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOffButton:Landroid/widget/ImageButton;

    const/4 v4, 0x7

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_TimerImg:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->name:Landroid/widget/TextView;

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sNodeName:Ljava/lang/String;

    const/4 v4, 0x5

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->ip:Landroid/widget/TextView;

    const/4 v4, 0x7

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sIPs:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->mac:Landroid/widget/TextView;

    const/4 v4, 0x6

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sMacString:Ljava/lang/String;

    const/4 v4, 0x7

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->brand:Landroid/widget/TextView;

    const/4 v4, 0x2

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sBrand:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x5

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->protection:Landroid/widget/TextView;

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sDefenderStr:Ljava/lang/String;

    const/4 v4, 0x7

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->attacker:Landroid/widget/TextView;

    const/4 v4, 0x6

    iget-object v2, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sAttackerStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOff:Landroid/widget/TextView;

    iget-object p3, p3, Lcom/arcai/netcut/JNetWorkNode;->m_sScheDuleCountDownStr:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    iget-object p3, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->TimerOffButton:Landroid/widget/ImageButton;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    iget-object p3, v0, Lcom/arcai/netcut/InteractiveArrayAdapter$ViewHolder;->on_off_image:Landroid/widget/ImageButton;

    const/4 v4, 0x4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    :goto_3
    const/4 v4, 0x4

    return-object p2

    const/4 v2, 0x3
.end method
