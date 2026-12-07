.class Lcom/arcai/netcut/UI/MainActivity2$8;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$8;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x3

    if-eqz p1, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    const/4 v0, 0x2

    :cond_0
    const/4 v0, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$8;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x0

    invoke-static {p1}, Lcom/arcai/netcut/UI/MainActivity2;->access$100(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/app/AlertDialog;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$8;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x5

    invoke-static {p1}, Lcom/arcai/netcut/UI/MainActivity2;->access$100(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/app/AlertDialog;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$8;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-static {p1}, Lcom/arcai/netcut/UI/MainActivity2;->access$100(Lcom/arcai/netcut/UI/MainActivity2;)Landroid/app/AlertDialog;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_1
    :goto_0
    nop

    return-void

    const/4 v0, 0x6
.end method
