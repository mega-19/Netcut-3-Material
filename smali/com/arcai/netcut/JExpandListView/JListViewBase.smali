.class public Lcom/arcai/netcut/JExpandListView/JListViewBase;
.super Landroid/widget/ListView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    return-void

    const/4 v0, 0x1
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public setAdapter2(Landroid/widget/ListAdapter;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-super {p0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 v0, 0x0

    new-instance p1, Lcom/arcai/netcut/JExpandListView/JListViewBase$1;

    const/4 v0, 0x7

    invoke-direct {p1, p0}, Lcom/arcai/netcut/JExpandListView/JListViewBase$1;-><init>(Lcom/arcai/netcut/JExpandListView/JListViewBase;)V

    const/4 v0, 0x6

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/JExpandListView/JListViewBase;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void

    const/4 v0, 0x5
.end method
