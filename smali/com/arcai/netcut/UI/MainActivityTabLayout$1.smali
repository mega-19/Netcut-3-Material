.class Lcom/arcai/netcut/UI/MainActivityTabLayout$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$1;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget p1, p1, Landroid/os/Message;->what:I

    if-eqz p1, :cond_0

    goto :goto_0

    const/4 v0, 0x4

    :cond_0
    const/4 v0, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$1;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$000(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Landroid/app/AlertDialog;

    move-result-object p1

    const/4 v0, 0x3

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$1;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x6

    invoke-static {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$000(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Landroid/app/AlertDialog;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$1;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$000(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_1
    :goto_0
    const/4 v0, 0x4

    return-void

    const/4 v0, 0x5
.end method
