.class Lcom/arcai/netcut/JUpdater2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JUpdater2;->doNewVersionUpdate(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JUpdater2;

.field final synthetic val$p_Filename:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JUpdater2;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JUpdater2$1;->this$0:Lcom/arcai/netcut/JUpdater2;

    const/4 v0, 0x3

    iput-object p2, p0, Lcom/arcai/netcut/JUpdater2$1;->val$p_Filename:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JUpdater2$1;->this$0:Lcom/arcai/netcut/JUpdater2;

    invoke-static {v0}, Lcom/arcai/netcut/JUpdater2;->access$000(Lcom/arcai/netcut/JUpdater2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v0

    const/4 v4, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->isFinishing()Z

    move-result v0

    const/4 v4, 0x2

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v3, 0x4

    :cond_0
    const/4 v4, 0x3

    new-instance v0, Landroid/content/Intent;

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/JUpdater2$1;->this$0:Lcom/arcai/netcut/JUpdater2;

    const/4 v4, 0x1

    invoke-static {v1}, Lcom/arcai/netcut/JUpdater2;->access$000(Lcom/arcai/netcut/JUpdater2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v1

    const/4 v4, 0x6

    invoke-virtual {v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/arcai/netcut/UI/updateDialog;

    const/4 v4, 0x6

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "filepath"

    iget-object v2, p0, Lcom/arcai/netcut/JUpdater2$1;->this$0:Lcom/arcai/netcut/JUpdater2;

    invoke-static {v2}, Lcom/arcai/netcut/JUpdater2;->access$000(Lcom/arcai/netcut/JUpdater2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v2

    const/4 v4, 0x7

    iget-object v3, p0, Lcom/arcai/netcut/JUpdater2$1;->val$p_Filename:Ljava/lang/String;

    const/4 v4, 0x4

    invoke-virtual {v2, v3}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v4, 0x2

    iget-object v1, p0, Lcom/arcai/netcut/JUpdater2$1;->this$0:Lcom/arcai/netcut/JUpdater2;

    const/4 v4, 0x7

    invoke-static {v1}, Lcom/arcai/netcut/JUpdater2;->access$000(Lcom/arcai/netcut/JUpdater2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v1

    const/4 v4, 0x3

    invoke-virtual {v1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/arcai/netcut/JUpdater2$1;->this$0:Lcom/arcai/netcut/JUpdater2;

    invoke-static {v0}, Lcom/arcai/netcut/JUpdater2;->access$000(Lcom/arcai/netcut/JUpdater2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v0

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->finish()V

    const/4 v4, 0x5

    return-void

    const/4 v4, 0x6
.end method
