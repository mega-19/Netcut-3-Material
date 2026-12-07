.class public abstract Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# instance fields
.field private currentPage:I

.field private loading:Z

.field private previousTotalItemCount:I

.field private startingPageIndex:I

.field private visibleThreshold:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    const/4 v2, 0x3

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->visibleThreshold:I

    const/4 v0, 0x0

    const/4 v2, 0x2

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    const/4 v2, 0x3

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->previousTotalItemCount:I

    const/4 v2, 0x4

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    const/4 v2, 0x5

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->startingPageIndex:I

    return-void

    const/4 v1, 0x1
.end method

.method public constructor <init>(I)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->visibleThreshold:I

    const/4 v0, 0x0

    const/4 v0, 0x0

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->previousTotalItemCount:I

    const/4 v1, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x3

    iput-boolean v1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    const/4 v2, 0x2

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->startingPageIndex:I

    iput p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->visibleThreshold:I

    nop

    return-void

    const/4 v2, 0x3
.end method

.method public constructor <init>(II)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x1

    const/4 v0, 0x3

    const/4 v2, 0x7

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->visibleThreshold:I

    const/4 v0, 0x4

    const/4 v0, 0x0

    const/4 v2, 0x3

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    const/4 v2, 0x4

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->previousTotalItemCount:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    const/4 v2, 0x1

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->startingPageIndex:I

    iput p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->visibleThreshold:I

    iput p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->startingPageIndex:I

    iput p2, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public abstract onLoadMore(II)Z
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->previousTotalItemCount:I

    const/4 p3, 0x2

    const/4 p3, 0x1

    if-ge p4, p1, :cond_0

    const/4 v0, 0x0

    iget p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->startingPageIndex:I

    iput p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    iput p4, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->previousTotalItemCount:I

    if-nez p4, :cond_0

    const/4 v0, 0x1

    iput-boolean p3, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    :cond_0
    iget-boolean p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    iget p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->previousTotalItemCount:I

    const/4 v0, 0x3

    if-le p4, p1, :cond_1

    const/4 v0, 0x5

    const/4 p1, 0x0

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    iput p4, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->previousTotalItemCount:I

    iget p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    const/4 v0, 0x4

    add-int/2addr p1, p3

    iput p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    :cond_1
    const/4 v0, 0x6

    iget-boolean p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    if-nez p1, :cond_2

    iget p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->visibleThreshold:I

    const/4 v0, 0x5

    if-ge p2, p1, :cond_2

    iget p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->currentPage:I

    add-int/2addr p1, p3

    const/4 v0, 0x4

    invoke-virtual {p0, p1, p4}, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->onLoadMore(II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcai/netcut/JExpandListView/JListViewScrollMore;->loading:Z

    :cond_2
    nop

    return-void

    const/4 v0, 0x6
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x1
.end method
