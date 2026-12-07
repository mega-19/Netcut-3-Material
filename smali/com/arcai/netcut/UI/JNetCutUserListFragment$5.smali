.class Lcom/arcai/netcut/UI/JNetCutUserListFragment$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutUserListFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V
    .locals 1

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$5;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$5;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v1, 0x0

    iget-object p1, p1, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedControl:Landroid/view/View;

    invoke-static {p1}, Lcom/arcai/netcut/JExpandListView/JExpandView;->Expand(Landroid/view/View;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$5;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$5;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    iget-object v0, v0, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->m_SpeedControl:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-nez v0, :cond_0

    const/4 v1, 0x4

    const/4 v0, 0x1

    const/4 v1, 0x7

    goto :goto_0

    const/4 v1, 0x1

    :cond_0
    const/4 v1, 0x0

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x1

    invoke-static {p1, v0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->access$002(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Z)Z

    nop

    return-void

    const/4 v1, 0x0
.end method
