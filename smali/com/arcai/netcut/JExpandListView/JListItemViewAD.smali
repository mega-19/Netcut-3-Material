.class public Lcom/arcai/netcut/JExpandListView/JListItemViewAD;
.super Lcom/arcai/netcut/JExpandListView/JListItemViewBase;


# instance fields
.field adBanner:Lcom/google/android/gms/ads/AdView;

.field adView:Lcom/google/android/gms/ads/AdView;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;-><init>()V

    iput p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->m_nResourceID:I

    iget p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->m_nResourceID:I

    iput p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->m_nTypeID:I

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void

    const/4 v0, 0x5

    iget p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->m_nTypeID:I

    const v0, 0x7f070023

    const/4 v2, 0x5

    const v1, 0x7f09003f

    if-eq p2, v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x3

    check-cast p1, Lcom/google/android/gms/ads/AdView;

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->adView:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x1

    new-instance p1, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {p1}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object p1

    const/4 v2, 0x4

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->adView:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x3

    invoke-virtual {p2, p1}, Lcom/google/android/gms/ads/AdView;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    goto :goto_0

    const/4 v1, 0x2

    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x0

    check-cast p1, Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->adBanner:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x0

    new-instance p1, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {p1}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object p1

    const/4 v2, 0x2

    iget-object p2, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewAD;->adBanner:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x7

    invoke-virtual {p2, p1}, Lcom/google/android/gms/ads/AdView;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    :goto_0
    return-void

    const/4 v0, 0x5
.end method

.method public OnDataChange(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    nop

    return-void

    const/4 v0, 0x3
.end method
