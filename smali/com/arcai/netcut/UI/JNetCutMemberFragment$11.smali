.class Lcom/arcai/netcut/UI/JNetCutMemberFragment$11;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutMemberFragment;->ShowLoginDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$11;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$11;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "http://www.arcai.com/netCut/Internet.php?query=forget_netcut_pro_account"

    const/4 v3, 0x4

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->startActivity(Landroid/content/Intent;)V

    nop

    return-void

    const/4 v1, 0x0
.end method
