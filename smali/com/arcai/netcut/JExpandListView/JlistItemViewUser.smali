.class public Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;
.super Lcom/arcai/netcut/JExpandListView/JListItemViewBase;


# instance fields
.field protected BodyView:Landroid/view/View;

.field protected RootView:Landroid/view/View;

.field protected SpeedControl:Landroid/view/View;

.field protected Speed_Limit_Value:Landroid/widget/TextView;

.field protected Speed_control_seeker:Landroid/widget/SeekBar;

.field protected TimerOff:Landroid/widget/TextView;

.field protected TimerOffButton:Landroid/widget/ImageButton;

.field protected attacker:Landroid/widget/TextView;

.field protected attackimage:Landroid/widget/ImageView;

.field protected blacklist_image:Landroid/widget/ImageButton;

.field protected brand:Landroid/widget/TextView;

.field protected brandimage:Landroid/widget/ImageView;

.field protected expand_image:Landroid/widget/ImageButton;

.field protected ip:Landroid/widget/TextView;

.field protected m_SpeedOff:Landroid/widget/ImageButton;

.field protected m_SpeedOn:Landroid/widget/ImageButton;

.field m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

.field protected mac:Landroid/widget/TextView;

.field protected maccopy:Landroid/widget/ImageButton;

.field protected md_tools:Landroid/widget/ImageButton;

.field protected name:Landroid/widget/TextView;

.field protected on_off_image:Landroid/widget/ImageButton;

.field protected protectimage:Landroid/widget/ImageView;

.field protected protection:Landroid/widget/TextView;

.field protected titlename:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;-><init>()V

    const/4 v1, 0x7

    const v0, 0x7f09004a

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_nResourceID:I

    const/4 v0, 0x7

    const/4 v0, 0x1

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_nTypeID:I

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public OpenTools()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    if-eqz v0, :done

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    if-eqz v1, :done

    invoke-virtual {v1}, Lcom/arcai/netcut/JFragmentBase;->GetParentActivity()Landroid/app/Activity;

    move-result-object v2

    if-eqz v2, :done

    invoke-virtual {v1}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v1

    if-eqz v1, :done

    invoke-static {v2, v1, v0}, Lcom/arcai/netcut/MdNetCut3;->show(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    :done
    return-void
.end method

.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const v0, 0x7f0700c5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->RootView:Landroid/view/View;

    const v0, 0x7f0700b8

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    const v0, 0x7f0700bd

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->titlename:Landroid/widget/TextView;

    const/4 v1, 0x4

    const v0, 0x7f0700a7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x3

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->name:Landroid/widget/TextView;

    const/4 v1, 0x6

    const v0, 0x7f070096

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->ip:Landroid/widget/TextView;

    const v0, 0x7f0700a2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->mac:Landroid/widget/TextView;

    const v0, 0x7f070085

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->maccopy:Landroid/widget/ImageButton;

    const/4 v1, 0x5

    const v0, 0x7f070032

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x3

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->brand:Landroid/widget/TextView;

    const v0, 0x7f070034

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->brandimage:Landroid/widget/ImageView;

    const/4 v1, 0x2

    const v0, 0x7f0700c1

    const/4 v1, 0x7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x7

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->protection:Landroid/widget/TextView;

    const v0, 0x7f0700c2

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x6

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->protectimage:Landroid/widget/ImageView;

    const v0, 0x7f070028

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->attacker:Landroid/widget/TextView;

    const/4 v1, 0x5

    const v0, 0x7f070029

    const/4 v1, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->attackimage:Landroid/widget/ImageView;

    const/4 v1, 0x2

    const v0, 0x7f070005

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x5

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->TimerOff:Landroid/widget/TextView;

    const v0, 0x7f070004

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    const/4 v1, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->TimerOffButton:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->TimerOffButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0700f3

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SpeedControl:Landroid/view/View;

    const/4 v1, 0x3

    const v0, 0x7f070086

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x5

    check-cast v0, Landroid/widget/ImageButton;

    const/4 v1, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_SpeedOff:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    const v0, 0x7f07008c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x3

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_SpeedOn:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->name:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->titlename:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->maccopy:Landroid/widget/ImageButton;

    invoke-virtual {v0, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x7

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->RootView:Landroid/view/View;

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x0

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SpeedControl:Landroid/view/View;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    const/4 v1, 0x2

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_SpeedOff:Landroid/widget/ImageButton;

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$2;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$2;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    const/4 v1, 0x4

    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_SpeedOn:Landroid/widget/ImageButton;

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$3;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$3;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    const/4 v1, 0x7

    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x1

    const p2, 0x7f0700db

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v1, 0x1

    check-cast p2, Landroid/widget/SeekBar;

    const/4 v1, 0x5

    iput-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    const p2, 0x7f0700dc

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x7

    check-cast p1, Landroid/widget/TextView;

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_Limit_Value:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    const/4 v1, 0x6

    const/4 p2, 0x4

    const/4 v1, 0x6

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    const/4 p2, 0x4

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    const/4 v1, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    new-instance p2, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$4;

    invoke-direct {p2, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$4;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    const/4 v1, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setTag(Ljava/lang/Object;)V

    const v0, 0x7f07011c

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->RootView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->md_tools:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    new-instance v1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$5;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$5;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->RootView:Landroid/view/View;

    new-instance v1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->titlename:Landroid/widget/TextView;

    new-instance v1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->name:Landroid/widget/TextView;

    new-instance v1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    new-instance v1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;

    invoke-direct {v1, p0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$6;-><init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 3

    const/4 v2, 0x3

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->root:Landroid/view/View;

    const/4 v2, 0x6

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->IsContainName()Z

    move-result v0

    const/4 v2, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->root:Landroid/view/View;

    const/4 v2, 0x0

    invoke-static {v0, v1}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SetExpand(ZLandroid/view/View;)V

    :cond_0
    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->brandimage:Landroid/widget/ImageView;

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_IconImg:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->protectimage:Landroid/widget/ImageView;

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_protectImg:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->attackimage:Landroid/widget/ImageView;

    const/4 v2, 0x2

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_attackImg:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_OnOffImg:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->TimerOffButton:Landroid/widget/ImageButton;

    const/4 v2, 0x2

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_TimerImg:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->titlename:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetTitle()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->name:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->ip:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->mac:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->brand:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getBrand()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->protection:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_sDefenderStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->attacker:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_sAttackerStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->TimerOff:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_sScheDuleCountDownStr:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->TimerOffButton:Landroid/widget/ImageButton;

    const/4 v2, 0x4

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->maccopy:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->name:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    const/4 v2, 0x7

    if-eqz v0, :cond_1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SpeedControl:Landroid/view/View;

    if-eqz v0, :cond_1

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v2, 0x3

    check-cast v0, Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x2

    iget-boolean v0, v0, Lcom/arcai/netcut/JNetWorkNode2;->m_bSpeedUIExpand:Z

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SpeedControl:Landroid/view/View;

    const/4 v2, 0x7

    invoke-static {v0, v1}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SetExpand(ZLandroid/view/View;)V

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->GetSpeedLimit()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_Limit_Value:Landroid/widget/TextView;

    const/4 v2, 0x6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Speed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetWorkNode2;->GetSpeedLimit()I

    move-result v1

    const/4 v2, 0x4

    mul-int/lit8 v1, v1, 0x19

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    const-string v1, "%"

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    nop

    return-void

    const/4 v1, 0x0
.end method

.method public OnSeekBarChange(IZ)V
    .locals 3

    const/4 v2, 0x1

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_Limit_Value:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x6

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Speed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    mul-int/lit8 p1, p1, 0x19

    const/4 v2, 0x4

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    const-string v0, "online"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    new-instance p2, Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x6

    const-string v0, "android.resource://com.arcai.netcut/drawable/"

    const/4 v2, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x6

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v2, 0x3

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->on_off_image:Landroid/widget/ImageButton;

    const/4 v2, 0x6

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setImageURI(Landroid/net/Uri;)V

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public OnSeekBarFinishChange(Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 3

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    const/4 v2, 0x3

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    if-eqz v1, :cond_0

    const/4 v2, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/arcai/netcut/JNetCutDriver2;->NodeSpeed(Lcom/arcai/netcut/JNetWorkNode2;I)V

    :cond_0
    nop

    return-void

    const/4 v2, 0x0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    const/4 v2, 0x2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v2, 0x5

    const v0, 0x7f070085

    if-eq p1, v0, :cond_1

    const/4 v2, 0x7

    const v0, 0x7f0700c5

    const/4 v2, 0x7

    if-eq p1, v0, :cond_0

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    const/4 v2, 0x6

    const-string p1, "netcutuser"

    const-string v0, "root clicked"

    const/4 v2, 0x3

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x4

    if-eqz p1, :cond_2

    const/4 v2, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_netWorkNode:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v2, 0x1

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetWorkNode2;->GetOnOffSpeedValue()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->NodeSpeed(Lcom/arcai/netcut/JNetWorkNode2;I)V

    goto :goto_0

    const/4 v1, 0x1

    :cond_1
    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/arcai/netcut/JFragmentBase;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->mac:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x7

    invoke-static {p1, v0}, Lcom/arcai/netcut/tools2;->setClipboard(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    :goto_0
    nop

    return-void

    const/4 v0, 0x7
.end method
