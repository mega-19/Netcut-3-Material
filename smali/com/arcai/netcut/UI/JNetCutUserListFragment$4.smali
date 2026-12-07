.class Lcom/arcai/netcut/UI/JNetCutUserListFragment$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutUserListFragment;->onClick(Landroid/view/View;)V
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

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$4;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$4;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v1, 0x7

    const/16 p2, 0x1a

    const/4 v1, 0x4

    const/4 v0, 0x1

    const/4 v1, 0x2

    invoke-virtual {p1, p2, v0}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    const/4 v1, 0x1

    return-void

    const/4 v0, 0x4
.end method
