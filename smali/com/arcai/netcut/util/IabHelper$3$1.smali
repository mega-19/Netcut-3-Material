.class Lcom/arcai/netcut/util/IabHelper$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/util/IabHelper$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcai/netcut/util/IabHelper$3;

.field final synthetic val$results:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/util/IabHelper$3;Ljava/util/List;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper$3$1;->this$1:Lcom/arcai/netcut/util/IabHelper$3;

    const/4 v0, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/util/IabHelper$3$1;->val$results:Ljava/util/List;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper$3$1;->this$1:Lcom/arcai/netcut/util/IabHelper$3;

    iget-object v0, v0, Lcom/arcai/netcut/util/IabHelper$3;->val$singleListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3$1;->this$1:Lcom/arcai/netcut/util/IabHelper$3;

    iget-object v1, v1, Lcom/arcai/netcut/util/IabHelper$3;->val$purchases:Ljava/util/List;

    const/4 v2, 0x4

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x1

    check-cast v1, Lcom/arcai/netcut/util/Purchase;

    const/4 v4, 0x7

    iget-object v3, p0, Lcom/arcai/netcut/util/IabHelper$3$1;->val$results:Ljava/util/List;

    const/4 v4, 0x2

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x6

    check-cast v2, Lcom/arcai/netcut/util/IabResult;

    const/4 v4, 0x6

    invoke-interface {v0, v1, v2}, Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;->onConsumeFinished(Lcom/arcai/netcut/util/Purchase;Lcom/arcai/netcut/util/IabResult;)V

    nop

    return-void

    const/4 v0, 0x5
.end method
