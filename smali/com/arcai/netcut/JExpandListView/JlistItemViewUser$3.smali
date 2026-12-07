.class Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$3;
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

    const/4 v0, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$3;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$3;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    iget-object p1, p1, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->Speed_control_seeker:Landroid/widget/SeekBar;

    const/4 v0, 0x4

    const/4 v1, 0x7

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v1, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$3;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$3;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    iget-object v0, v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->OnSeekBarFinishChange(Lcom/arcai/netcut/JNetCutDriver2;)V

    return-void

    const/4 v1, 0x6
.end method
