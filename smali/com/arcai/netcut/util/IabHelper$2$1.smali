.class Lcom/arcai/netcut/util/IabHelper$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/util/IabHelper$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcai/netcut/util/IabHelper$2;

.field final synthetic val$inv_f:Lcom/arcai/netcut/util/Inventory;

.field final synthetic val$result_f:Lcom/arcai/netcut/util/IabResult;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/util/IabHelper$2;Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Inventory;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper$2$1;->this$1:Lcom/arcai/netcut/util/IabHelper$2;

    iput-object p2, p0, Lcom/arcai/netcut/util/IabHelper$2$1;->val$result_f:Lcom/arcai/netcut/util/IabResult;

    iput-object p3, p0, Lcom/arcai/netcut/util/IabHelper$2$1;->val$inv_f:Lcom/arcai/netcut/util/Inventory;

    const/4 v0, 0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper$2$1;->this$1:Lcom/arcai/netcut/util/IabHelper$2;

    const/4 v3, 0x2

    iget-object v0, v0, Lcom/arcai/netcut/util/IabHelper$2;->val$listener:Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$2$1;->val$result_f:Lcom/arcai/netcut/util/IabResult;

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper$2$1;->val$inv_f:Lcom/arcai/netcut/util/Inventory;

    invoke-interface {v0, v1, v2}, Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;->onQueryInventoryFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Inventory;)V

    const/4 v3, 0x4

    return-void

    const/4 v3, 0x6
.end method
