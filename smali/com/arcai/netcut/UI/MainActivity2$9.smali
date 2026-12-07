.class Lcom/arcai/netcut/UI/MainActivity2$9;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$9;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void

    const/4 v0, 0x2
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 1

    if-nez p2, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$9;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x4

    const/4 p2, 0x0

    const/4 v0, 0x1

    iput-boolean p2, p1, Lcom/arcai/netcut/UI/MainActivity2;->m_isScrolling:Z

    const/4 v0, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$9;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x5

    iget-object p1, p1, Lcom/arcai/netcut/UI/MainActivity2;->m_JNetworkNodeAdapters:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x6

    goto :goto_0

    const/4 v0, 0x5

    :cond_0
    const/4 v0, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$9;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 p2, 0x4

    const/4 p2, 0x1

    const/4 v0, 0x7

    iput-boolean p2, p1, Lcom/arcai/netcut/UI/MainActivity2;->m_isScrolling:Z

    :goto_0
    nop

    return-void

    const/4 v0, 0x0
.end method
