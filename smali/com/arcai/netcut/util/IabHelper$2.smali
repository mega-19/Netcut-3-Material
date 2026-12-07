.class Lcom/arcai/netcut/util/IabHelper$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/util/IabHelper;->queryInventoryAsync(ZLjava/util/List;Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/util/IabHelper;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$listener:Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;

.field final synthetic val$moreItemSkus:Ljava/util/List;

.field final synthetic val$moreSubsSkus:Ljava/util/List;

.field final synthetic val$querySkuDetails:Z


# direct methods
.method constructor <init>(Lcom/arcai/netcut/util/IabHelper;ZLjava/util/List;Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;Landroid/os/Handler;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper$2;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-boolean p2, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$querySkuDetails:Z

    const/4 v0, 0x4

    iput-object p3, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$moreItemSkus:Ljava/util/List;

    const/4 v0, 0x7

    iput-object p4, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$moreSubsSkus:Ljava/util/List;

    iput-object p5, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$listener:Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;

    const/4 v0, 0x7

    iput-object p6, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/util/IabResult;

    const-string v1, "Inventory refresh successful."

    const/4 v2, 0x6

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    :try_start_0
    const/4 v5, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$2;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iget-boolean v2, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$querySkuDetails:Z

    const/4 v5, 0x1

    iget-object v3, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$moreItemSkus:Ljava/util/List;

    iget-object v4, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$moreSubsSkus:Ljava/util/List;

    invoke-virtual {v1, v2, v3, v4}, Lcom/arcai/netcut/util/IabHelper;->queryInventory(ZLjava/util/List;Ljava/util/List;)Lcom/arcai/netcut/util/Inventory;

    move-result-object v1
    :try_end_0
    .catch Lcom/arcai/netcut/util/IabException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x6

    goto :goto_0

    const/4 v2, 0x2

    :catch_0
    move-exception v0

    const/4 v5, 0x0

    invoke-virtual {v0}, Lcom/arcai/netcut/util/IabException;->getResult()Lcom/arcai/netcut/util/IabResult;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v1, 0x0

    :goto_0
    const/4 v5, 0x7

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper$2;->this$0:Lcom/arcai/netcut/util/IabHelper;

    invoke-virtual {v2}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper$2;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iget-boolean v2, v2, Lcom/arcai/netcut/util/IabHelper;->mDisposed:Z

    const/4 v5, 0x5

    if-nez v2, :cond_0

    const/4 v5, 0x5

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$listener:Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;

    const/4 v5, 0x3

    if-eqz v2, :cond_0

    const/4 v5, 0x0

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper$2;->val$handler:Landroid/os/Handler;

    const/4 v5, 0x2

    new-instance v3, Lcom/arcai/netcut/util/IabHelper$2$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/arcai/netcut/util/IabHelper$2$1;-><init>(Lcom/arcai/netcut/util/IabHelper$2;Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Inventory;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    const/4 v5, 0x2

    return-void

    const/4 v2, 0x5
.end method
