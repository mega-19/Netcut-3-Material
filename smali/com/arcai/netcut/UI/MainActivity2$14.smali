.class Lcom/arcai/netcut/UI/MainActivity2$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->OnMessages(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;

.field final synthetic val$context:Lcom/arcai/netcut/UI/MainActivity2;

.field final synthetic val$p_sMess:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;Lcom/arcai/netcut/UI/MainActivity2;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->val$context:Lcom/arcai/netcut/UI/MainActivity2;

    iput-object p3, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->val$p_sMess:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->isFinishing()Z

    move-result v0

    const/4 v4, 0x2

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v2, 0x0

    :cond_0
    const/4 v4, 0x3

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->val$context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v4, 0x4

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x3

    const-string v1, "OK"

    const/4 v2, 0x7

    const/4 v2, 0x0

    const/4 v4, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v4, 0x4

    invoke-static {v1, v0}, Lcom/arcai/netcut/UI/MainActivity2;->access$102(Lcom/arcai/netcut/UI/MainActivity2;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivity2;->access$100(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v4, 0x3

    const-string v1, "Notice"

    const/4 v4, 0x3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivity2;->access$100(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v4, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->val$p_sMess:Ljava/lang/String;

    const/4 v4, 0x5

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v4, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivity2;->access$100(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$14;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v4, 0x6

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivity2;->access$200(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v1, 0x0

    const-wide/16 v2, 0x1b58

    const/4 v4, 0x6

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    nop

    return-void

    const/4 v3, 0x3
.end method
