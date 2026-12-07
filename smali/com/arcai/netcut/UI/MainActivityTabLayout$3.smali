.class Lcom/arcai/netcut/UI/MainActivityTabLayout$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;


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

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public onIabSetupFinished(Lcom/arcai/netcut/util/IabResult;)V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "Netcut"

    const/4 v3, 0x0

    const-string v1, "Setup finished."

    const/4 v3, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/arcai/netcut/util/IabResult;->isSuccess()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x2

    const-string v2, "Problem setting up in-app billing: "

    const/4 v3, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    nop

    return-void

    const/4 v3, 0x0

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x5

    iget-object p1, p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v3, 0x2

    if-nez p1, :cond_1

    return-void

    const/4 v0, 0x1

    :cond_1
    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v0, Lcom/arcai/netcut/util/IabBroadcastReceiver;

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x0

    invoke-direct {v0, v1}, Lcom/arcai/netcut/util/IabBroadcastReceiver;-><init>(Lcom/arcai/netcut/util/IabBroadcastReceiver$IabBroadcastListener;)V

    iput-object v0, p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiver:Lcom/arcai/netcut/util/IabBroadcastReceiver;

    const/4 v3, 0x1

    new-instance p1, Landroid/content/IntentFilter;

    const/4 v3, 0x0

    const-string v0, "com.android.vending.billing.PURCHASES_UPDATED"

    const/4 v3, 0x7

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v1, v1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mBroadcastReceiver:Lcom/arcai/netcut/util/IabBroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string p1, "Netcut"

    const-string v0, "Setup successful. Querying inventory."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const/4 v3, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object p1, p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x2

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mGotInventoryListener:Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/util/IabHelper;->queryInventoryAsync(Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;)V
    :try_end_0
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    const/4 v2, 0x1

    :catch_0
    const/4 v3, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$3;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x2

    const-string v0, "Error querying inventory. Another async operation in progress."

    const/4 v3, 0x5

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    :catch_1
    :goto_0
    nop

    return-void

    const/4 v3, 0x2
.end method
