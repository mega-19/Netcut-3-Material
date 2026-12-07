.class public Lcom/arcai/netcut/JExpandListView/JExpandView;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    return-void

    const/4 v0, 0x4
.end method

.method public static Expand(Landroid/view/View;)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 v2, 0x3

    const/4 v0, 0x1

    goto :goto_0

    const/4 v2, 0x3

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v2, 0x3

    invoke-static {v0, p0}, Lcom/arcai/netcut/JExpandListView/JExpandView;->SetExpand(ZLandroid/view/View;)V

    const/4 v2, 0x4

    return-void

    const/4 v1, 0x3
.end method

.method public static SetExpand(ZLandroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v3, 0x0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x3

    if-eqz p0, :cond_0

    move v2, v1

    move v2, v1

    const/4 v3, 0x0

    goto :goto_0

    const/4 v0, 0x0

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x1

    rsub-int/lit8 v2, v2, 0x0

    :goto_0
    const/4 v3, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz v0, :cond_1

    const/4 v3, 0x2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_1
    if-nez p0, :cond_2

    const/4 v3, 0x2

    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    nop

    return-void

    const/4 v3, 0x3
.end method
