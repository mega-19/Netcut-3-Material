.class Lcom/arcai/netcut/UI/JNetCutUserListFragment$3;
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

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$3;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$3;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object p1

    const/4 v1, 0x5

    const/16 p2, 0x1a

    const/4 v1, 0x3

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/arcai/netcut/JNetCutDriver2;->ExecMainAction(II)V

    nop

    return-void

    const/4 v1, 0x5
.end method
