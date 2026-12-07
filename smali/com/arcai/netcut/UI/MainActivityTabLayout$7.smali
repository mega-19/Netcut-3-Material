.class Lcom/arcai/netcut/UI/MainActivityTabLayout$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;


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

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$7;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public onConsumeFinished(Lcom/arcai/netcut/util/Purchase;Lcom/arcai/netcut/util/IabResult;)V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "Netcut"

    const/4 v3, 0x6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    const-string v2, "Consumption finished. Purchase: "

    const/4 v3, 0x4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$7;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v3, 0x3

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mHelper:Lcom/arcai/netcut/util/IabHelper;

    const/4 v3, 0x0

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v2, 0x7

    :cond_0
    const/4 v3, 0x5

    invoke-virtual {p2}, Lcom/arcai/netcut/util/IabResult;->isSuccess()Z

    move-result v0

    const/4 v3, 0x2

    if-eqz v0, :cond_1

    const/4 v3, 0x5

    const-string p2, "Netcut"

    const/4 v3, 0x5

    const-string v0, "Consumption successful. Provisioning."

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x4

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$7;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {p1}, Lcom/arcai/netcut/util/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {p1}, Lcom/arcai/netcut/util/Purchase;->getToken()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {p1}, Lcom/arcai/netcut/util/Purchase;->getOrderId()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    invoke-virtual {p2, v0, v1, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->ExtendUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    goto :goto_0

    const/4 v3, 0x7

    :cond_1
    const/4 v3, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$7;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error while consuming: "

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v3, 0x6

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->complain(Ljava/lang/String;)V

    :goto_0
    const/4 v3, 0x3

    const-string p1, "Netcut"

    const/4 v3, 0x2

    const-string p2, "End consumption flow."

    const/4 v3, 0x3

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v3, 0x4
.end method
