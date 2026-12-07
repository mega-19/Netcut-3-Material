.class public Lcom/arcai/netcut/util/IabResult;
.super Ljava/lang/Object;


# instance fields
.field mMessage:Ljava/lang/String;

.field mResponse:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 2

    const/4 v1, 0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    iput p1, p0, Lcom/arcai/netcut/util/IabResult;->mResponse:I

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    const/4 v1, 0x2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    goto :goto_0

    const/4 v1, 0x7

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    const-string p2, " (response: "

    const/4 v1, 0x7

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-static {p1}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x6

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/util/IabResult;->mMessage:Ljava/lang/String;

    const/4 v1, 0x0

    goto :goto_1

    const/4 v0, 0x5

    :cond_1
    :goto_0
    const/4 v1, 0x0

    invoke-static {p1}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/util/IabResult;->mMessage:Ljava/lang/String;

    :goto_1
    return-void

    const/4 v1, 0x2
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/util/IabResult;->mMessage:Ljava/lang/String;

    return-object v0

    const/4 v0, 0x3
.end method

.method public getResponse()I
    .locals 2

    const/4 v1, 0x7

    iget v0, p0, Lcom/arcai/netcut/util/IabResult;->mResponse:I

    return v0

    const/4 v0, 0x7
.end method

.method public isFailure()Z
    .locals 2

    invoke-virtual {p0}, Lcom/arcai/netcut/util/IabResult;->isSuccess()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/lit8 v0, v0, 0x1

    return v0

    const/4 v1, 0x0
.end method

.method public isSuccess()Z
    .locals 2

    const/4 v1, 0x0

    iget v0, p0, Lcom/arcai/netcut/util/IabResult;->mResponse:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    goto :goto_0

    const/4 v1, 0x5

    :cond_0
    const/4 v1, 0x6

    const/4 v0, 0x0

    :goto_0
    return v0

    const/4 v0, 0x0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IabResult: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/util/IabResult;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x5

    return-object v0

    const/4 v1, 0x3
.end method
