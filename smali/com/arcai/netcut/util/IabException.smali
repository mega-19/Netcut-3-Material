.class public Lcom/arcai/netcut/util/IabException;
.super Ljava/lang/Exception;


# instance fields
.field mResult:Lcom/arcai/netcut/util/IabResult;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 2

    const/4 v1, 0x7

    new-instance v0, Lcom/arcai/netcut/util/IabResult;

    invoke-direct {v0, p1, p2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v1, 0x7

    invoke-direct {p0, v0}, Lcom/arcai/netcut/util/IabException;-><init>(Lcom/arcai/netcut/util/IabResult;)V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/Exception;)V
    .locals 2

    new-instance v0, Lcom/arcai/netcut/util/IabResult;

    invoke-direct {v0, p1, p2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    invoke-direct {p0, v0, p3}, Lcom/arcai/netcut/util/IabException;-><init>(Lcom/arcai/netcut/util/IabResult;Ljava/lang/Exception;)V

    const/4 v1, 0x5

    return-void

    const/4 v1, 0x7
.end method

.method public constructor <init>(Lcom/arcai/netcut/util/IabResult;)V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/arcai/netcut/util/IabException;-><init>(Lcom/arcai/netcut/util/IabResult;Ljava/lang/Exception;)V

    const/4 v1, 0x3

    return-void

    const/4 v1, 0x5
.end method

.method public constructor <init>(Lcom/arcai/netcut/util/IabResult;Ljava/lang/Exception;)V
    .locals 2

    invoke-virtual {p1}, Lcom/arcai/netcut/util/IabResult;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p1, p0, Lcom/arcai/netcut/util/IabException;->mResult:Lcom/arcai/netcut/util/IabResult;

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public getResult()Lcom/arcai/netcut/util/IabResult;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/util/IabException;->mResult:Lcom/arcai/netcut/util/IabResult;

    return-object v0

    const/4 v1, 0x2
.end method
