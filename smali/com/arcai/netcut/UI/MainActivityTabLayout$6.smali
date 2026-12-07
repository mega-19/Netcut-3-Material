.class Lcom/arcai/netcut/UI/MainActivityTabLayout$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;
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

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public onQueryInventoryFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Inventory;)V
    .locals 6

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "Netcut"

    const-string v1, "Query inventory finished."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v5, 0x0

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v1, 0x1

    :cond_0
    const/4 v5, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/util/IabResult;->isFailure()Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    const-string v1, "Failed to query inventory: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v5, 0x7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x5

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    return-void

    const/4 v5, 0x6

    :cond_1
    const-string p1, "Netcut"

    const/4 v5, 0x0

    const-string v0, "Query inventory was successful."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v5, 0x4

    const-string p1, "netcut_monthly"

    const/4 v5, 0x1

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/util/Inventory;->getPurchase(Ljava/lang/String;)Lcom/arcai/netcut/util/Purchase;

    move-result-object p1

    const/4 v5, 0x7

    const-string v0, "netcut_yearly"

    const/4 v5, 0x6

    invoke-virtual {p2, v0}, Lcom/arcai/netcut/util/Inventory;->getPurchase(Ljava/lang/String;)Lcom/arcai/netcut/util/Purchase;

    move-result-object v0

    const/4 v5, 0x7

    const/4 v1, 0x0

    const/4 v5, 0x4

    const/4 v2, 0x1

    const/4 v5, 0x5

    if-eqz p1, :cond_2

    const/4 v5, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/util/Purchase;->isAutoRenewing()Z

    move-result v3

    const/4 v5, 0x7

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string v4, "netcut_monthly"

    iput-object v4, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mInfiniteGasSku:Ljava/lang/String;

    const/4 v5, 0x0

    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x2

    iput-boolean v2, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAutoRenewEnabled:Z

    const/4 v5, 0x6

    goto :goto_0

    const/4 v3, 0x3

    :cond_2
    if-eqz v0, :cond_3

    const/4 v5, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/util/Purchase;->isAutoRenewing()Z

    move-result v3

    const/4 v5, 0x3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x1

    const-string v4, "netcut_yearly"

    const/4 v5, 0x2

    iput-object v4, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mInfiniteGasSku:Ljava/lang/String;

    const/4 v5, 0x4

    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iput-boolean v2, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAutoRenewEnabled:Z

    const/4 v5, 0x2

    goto :goto_0

    const/4 v0, 0x4

    :cond_3
    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x7

    const-string v4, ""

    const/4 v5, 0x0

    iput-object v4, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mInfiniteGasSku:Ljava/lang/String;

    const/4 v5, 0x7

    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iput-boolean v1, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mAutoRenewEnabled:Z

    :goto_0
    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x0

    if-nez p1, :cond_4

    const/4 v5, 0x4

    if-eqz v0, :cond_5

    :cond_4
    move v1, v2

    :cond_5
    iput-boolean v1, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mSubscribedToInfiniteGas:Z

    const/4 v5, 0x5

    const-string p1, "Netcut"

    const/4 v5, 0x3

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v5, 0x5

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    const-string v1, "User "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-boolean v1, v1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mSubscribedToInfiniteGas:Z

    if-eqz v1, :cond_6

    const/4 v5, 0x1

    const-string v1, "HAS"

    goto :goto_1

    const/4 v4, 0x2

    :cond_6
    const-string v1, "DOES NOT HAVE"

    :goto_1
    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " infinite gas subscription."

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x1

    iget-boolean p1, p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mSubscribedToInfiniteGas:Z

    if-eqz p1, :cond_7

    const/4 v5, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->ExtendUserThisMonth()V

    :cond_7
    const-string p1, "netcut_one_time_1month_membership"

    const/4 v5, 0x3

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/util/Inventory;->getPurchase(Ljava/lang/String;)Lcom/arcai/netcut/util/Purchase;

    move-result-object p1

    const/4 v5, 0x1

    if-eqz p1, :cond_8

    const/4 v5, 0x0

    const-string p1, "Netcut"

    const/4 v5, 0x3

    const-string v0, "We have gas. Consuming it."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const/4 v5, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object p1, p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v5, 0x4

    const-string v0, "netcut_one_time_1month_membership"

    invoke-virtual {p2, v0}, Lcom/arcai/netcut/util/Inventory;->getPurchase(Ljava/lang/String;)Lcom/arcai/netcut/util/Purchase;

    move-result-object p2

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x2

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mConsumeFinishedListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;

    invoke-virtual {p1, p2, v0}, Lcom/arcai/netcut/util/IabHelper;->consumeAsync(Lcom/arcai/netcut/util/Purchase;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;)V
    :try_end_0
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    const/4 v3, 0x0

    :catch_0
    const/4 v5, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string p2, "Error consuming gas. Another async operation in progress."

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    :goto_2
    const/4 v5, 0x5

    return-void

    const/4 v0, 0x6

    :cond_8
    const-string p1, "netcut_one_time_1year_membership"

    const/4 v5, 0x7

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/util/Inventory;->getPurchase(Ljava/lang/String;)Lcom/arcai/netcut/util/Purchase;

    move-result-object p1

    const/4 v5, 0x7

    if-eqz p1, :cond_9

    const/4 v5, 0x5

    const-string p1, "Netcut"

    const-string v0, "We have gas. Consuming it."

    const/4 v5, 0x7

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_1
    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object p1, p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v5, 0x3

    const-string v0, "netcut_one_time_1year_membership"

    invoke-virtual {p2, v0}, Lcom/arcai/netcut/util/Inventory;->getPurchase(Ljava/lang/String;)Lcom/arcai/netcut/util/Purchase;

    move-result-object p2

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x0

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mConsumeFinishedListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;

    const/4 v5, 0x5

    invoke-virtual {p1, p2, v0}, Lcom/arcai/netcut/util/IabHelper;->consumeAsync(Lcom/arcai/netcut/util/Purchase;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;)V
    :try_end_1
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v5, 0x1

    goto :goto_3

    const/4 v0, 0x7

    :catch_1
    const/4 v5, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$6;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v5, 0x7

    const-string p2, "Error consuming gas. Another async operation in progress."

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    :goto_3
    nop

    return-void

    const/4 v0, 0x6

    :cond_9
    const-string p1, "Netcut"

    const/4 v5, 0x1

    const-string p2, "Initial inventory query finished; enabling main UI."

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v5, 0x1
.end method
