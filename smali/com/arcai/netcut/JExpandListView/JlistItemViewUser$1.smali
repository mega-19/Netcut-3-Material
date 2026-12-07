.class Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->OnAssignView(Landroid/view/View;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    const/4 v1, 0x6

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SpeedControl:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {p1}, Lcom/arcai/netcut/JExpandListView/JExpandView;->Expand(Landroid/view/View;)V

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    const/4 v1, 0x6

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    const/4 v1, 0x2

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_ListItem:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v1, 0x2

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode2;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$1;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    iget-object v0, v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->SpeedControl:Landroid/view/View;

    const/4 v1, 0x7

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x6

    if-nez v0, :cond_0

    const/4 v1, 0x7

    const/4 v0, 0x1

    goto :goto_0

    const/4 v0, 0x1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x6

    iput-boolean v0, p1, Lcom/arcai/netcut/JNetWorkNode2;->m_bSpeedUIExpand:Z

    :cond_1
    return-void

    const/4 v1, 0x2
.end method
