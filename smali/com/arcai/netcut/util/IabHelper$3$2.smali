.class Lcom/arcai/netcut/util/IabHelper$3$2;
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

    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper$3$2;->this$1:Lcom/arcai/netcut/util/IabHelper$3;

    const/4 v0, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/util/IabHelper$3$2;->val$results:Ljava/util/List;

    const/4 v0, 0x3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper$3$2;->this$1:Lcom/arcai/netcut/util/IabHelper$3;

    iget-object v0, v0, Lcom/arcai/netcut/util/IabHelper$3;->val$multiListener:Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper$3$2;->this$1:Lcom/arcai/netcut/util/IabHelper$3;

    const/4 v3, 0x7

    iget-object v1, v1, Lcom/arcai/netcut/util/IabHelper$3;->val$purchases:Ljava/util/List;

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper$3$2;->val$results:Ljava/util/List;

    const/4 v3, 0x7

    invoke-interface {v0, v1, v2}, Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;->onConsumeMultiFinished(Ljava/util/List;Ljava/util/List;)V

    nop

    return-void

    const/4 v0, 0x0
.end method
