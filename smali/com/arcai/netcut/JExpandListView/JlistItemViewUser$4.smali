.class Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$4;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$4;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    invoke-virtual {p1, p2, p3}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->OnSeekBarChange(IZ)V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    const/4 v1, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$4;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser$4;->this$0:Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;

    iget-object v0, v0, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->m_UI:Lcom/arcai/netcut/JFragmentBase;

    invoke-virtual {v0}, Lcom/arcai/netcut/JFragmentBase;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/JExpandListView/JlistItemViewUser;->OnSeekBarFinishChange(Lcom/arcai/netcut/JNetCutDriver2;)V

    nop

    return-void

    const/4 v1, 0x3
.end method
