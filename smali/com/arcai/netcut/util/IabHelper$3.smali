.class Lcom/arcai/netcut/util/IabHelper$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/util/IabHelper;->consumeAsyncInternal(Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/util/IabHelper;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$multiListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;

.field final synthetic val$purchases:Ljava/util/List;

.field final synthetic val$singleListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/util/IabHelper;Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;Landroid/os/Handler;Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper$3;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-object p2, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$purchases:Ljava/util/List;

    const/4 v0, 0x6

    iput-object p3, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$singleListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;

    iput-object p4, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$handler:Landroid/os/Handler;

    iput-object p5, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$multiListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;

    const/4 v0, 0x3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v7, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$purchases:Ljava/util/List;

    const/4 v7, 0x4

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v7, 0x1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/util/Purchase;

    :try_start_0
    const/4 v7, 0x6

    iget-object v3, p0, Lcom/arcai/netcut/util/IabHelper$3;->this$0:Lcom/arcai/netcut/util/IabHelper;

    invoke-virtual {v3, v2}, Lcom/arcai/netcut/util/IabHelper;->consume(Lcom/arcai/netcut/util/Purchase;)V

    new-instance v3, Lcom/arcai/netcut/util/IabResult;

    const/4 v4, 0x4

    const/4 v4, 0x0

    const/4 v7, 0x7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x1

    const-string v6, "Successful consume of sku "

    const/4 v7, 0x4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-virtual {v2}, Lcom/arcai/netcut/util/Purchase;->getSku()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x7

    invoke-direct {v3, v4, v2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/arcai/netcut/util/IabException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    const/4 v5, 0x1

    :catch_0
    move-exception v2

    const/4 v7, 0x2

    invoke-virtual {v2}, Lcom/arcai/netcut/util/IabException;->getResult()Lcom/arcai/netcut/util/IabResult;

    move-result-object v2

    const/4 v7, 0x1

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    const/4 v2, 0x7

    :cond_0
    const/4 v7, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v7, 0x4

    invoke-virtual {v1}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iget-boolean v1, v1, Lcom/arcai/netcut/util/IabHelper;->mDisposed:Z

    if-nez v1, :cond_1

    const/4 v7, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$singleListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;

    if-eqz v1, :cond_1

    const/4 v7, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$handler:Landroid/os/Handler;

    new-instance v2, Lcom/arcai/netcut/util/IabHelper$3$1;

    const/4 v7, 0x5

    invoke-direct {v2, p0, v0}, Lcom/arcai/netcut/util/IabHelper$3$1;-><init>(Lcom/arcai/netcut/util/IabHelper$3;Ljava/util/List;)V

    const/4 v7, 0x7

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    const/4 v7, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v7, 0x5

    iget-boolean v1, v1, Lcom/arcai/netcut/util/IabHelper;->mDisposed:Z

    if-nez v1, :cond_2

    const/4 v7, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$multiListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3;->val$handler:Landroid/os/Handler;

    new-instance v2, Lcom/arcai/netcut/util/IabHelper$3$2;

    invoke-direct {v2, p0, v0}, Lcom/arcai/netcut/util/IabHelper$3$2;-><init>(Lcom/arcai/netcut/util/IabHelper$3;Ljava/util/List;)V

    const/4 v7, 0x3

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    nop

    return-void

    const/4 v3, 0x3
.end method
