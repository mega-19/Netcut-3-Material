.class Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->PumpUpViewID(Landroid/view/View;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JExpandListView/JListItemViewBase;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JExpandListView/JListItemViewBase;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;->this$0:Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;->this$0:Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->body:Landroid/view/View;

    const/4 v1, 0x3

    invoke-static {p1}, Lcom/arcai/netcut/JExpandListView/JExpandView;->Expand(Landroid/view/View;)V

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;->this$0:Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const/4 v1, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;->this$0:Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    const/4 v1, 0x0

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase$1;->this$0:Lcom/arcai/netcut/JExpandListView/JListItemViewBase;

    iget-object v0, v0, Lcom/arcai/netcut/JExpandListView/JListItemViewBase;->body:Landroid/view/View;

    const/4 v1, 0x7

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x5

    if-nez v0, :cond_0

    const/4 v1, 0x1

    const/4 v0, 0x1

    goto :goto_0

    const/4 v1, 0x4

    :cond_0
    const/4 v1, 0x7

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    iput-boolean v0, p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bExpanded:Z

    :cond_1
    nop

    return-void

    const/4 v1, 0x3
.end method
