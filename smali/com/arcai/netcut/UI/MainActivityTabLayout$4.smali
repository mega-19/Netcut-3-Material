.class Lcom/arcai/netcut/UI/MainActivityTabLayout$4;
.super Landroid/content/BroadcastReceiver;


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

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$4;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x5

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    nop

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    const-string v1, "android.net.wifi.STATE_CHANGE"

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x5

    if-eqz v0, :cond_0

    const/4 v2, 0x3

    const-string v0, "networkInfo"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    const/4 v2, 0x1

    check-cast p2, Landroid/net/NetworkInfo;

    const/4 v2, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$4;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {p1, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$200(Lcom/arcai/netcut/UI/MainActivityTabLayout;Landroid/net/NetworkInfo;)V

    :cond_0
    const/4 v2, 0x5

    return-void

    const/4 v1, 0x1
.end method
