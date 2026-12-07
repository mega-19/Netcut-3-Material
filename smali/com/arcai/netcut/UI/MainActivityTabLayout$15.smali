.class Lcom/arcai/netcut/UI/MainActivityTabLayout$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnMessagesNoTimeOut(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic val$Context:Landroid/content/Context;

.field final synthetic val$sMessage:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x6

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->val$Context:Landroid/content/Context;

    const/4 v0, 0x0

    iput-object p3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->val$sMessage:Ljava/lang/String;

    const/4 v0, 0x3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->val$Context:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x6

    const-string v1, "OK"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x4

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$002(Lcom/arcai/netcut/UI/MainActivityTabLayout;Landroid/app/AlertDialog;)Landroid/app/AlertDialog;

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$000(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v3, 0x5

    const-string v1, "Notice"

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$000(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->val$sMessage:Ljava/lang/String;

    const/4 v3, 0x4

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$15;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x6

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$000(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v3, 0x5

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    nop

    return-void

    const/4 v1, 0x2
.end method
