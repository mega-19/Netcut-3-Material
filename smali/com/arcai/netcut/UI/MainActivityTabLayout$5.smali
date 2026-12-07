.class Lcom/arcai/netcut/UI/MainActivityTabLayout$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;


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

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$5;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "Netcut"

    const/4 v3, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Purchase finished: "

    const/4 v3, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", purchase: "

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$5;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v2, 0x6

    :cond_0
    invoke-virtual {p1}, Lcom/arcai/netcut/util/IabResult;->isFailure()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v3, 0x5

    return-void

    const/4 v1, 0x3

    :cond_1
    const/4 v3, 0x2

    const-string p1, "Netcut"

    const/4 v3, 0x4

    const-string v0, "Purchase successful."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p2}, Lcom/arcai/netcut/util/Purchase;->getSku()Ljava/lang/String;

    move-result-object p1

    const-string v0, "netcut_one_time_1month_membership"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const/4 v3, 0x0

    invoke-virtual {p2}, Lcom/arcai/netcut/util/Purchase;->getSku()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    const-string v0, "netcut_one_time_1year_membership"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v3, 0x2

    if-eqz p1, :cond_3

    :cond_2
    :try_start_0
    const/4 v3, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$5;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x1

    iget-object p1, p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$5;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mConsumeFinishedListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;

    const/4 v3, 0x5

    invoke-virtual {p1, p2, v0}, Lcom/arcai/netcut/util/IabHelper;->consumeAsync(Lcom/arcai/netcut/util/Purchase;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;)V
    :try_end_0
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    nop

    return-void

    const/4 v1, 0x6

    :catch_0
    return-void

    const/4 v1, 0x6
.end method
