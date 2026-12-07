.class public Lcom/arcai/netcut/util/SkuDetails;
.super Ljava/lang/Object;


# instance fields
.field private final mDescription:Ljava/lang/String;

.field private final mItemType:Ljava/lang/String;

.field private final mJson:Ljava/lang/String;

.field private final mPrice:Ljava/lang/String;

.field private final mPriceAmountMicros:J

.field private final mPriceCurrencyCode:Ljava/lang/String;

.field private final mSku:Ljava/lang/String;

.field private final mTitle:Ljava/lang/String;

.field private final mType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v1, 0x5

    const-string v0, "inapp"

    invoke-direct {p0, v0, p1}, Lcom/arcai/netcut/util/SkuDetails;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v2, 0x4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/util/SkuDetails;->mItemType:Ljava/lang/String;

    iput-object p2, p0, Lcom/arcai/netcut/util/SkuDetails;->mJson:Ljava/lang/String;

    new-instance p1, Lorg/json/JSONObject;

    iget-object p2, p0, Lcom/arcai/netcut/util/SkuDetails;->mJson:Ljava/lang/String;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x7

    const-string p2, "productId"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x7

    iput-object p2, p0, Lcom/arcai/netcut/util/SkuDetails;->mSku:Ljava/lang/String;

    const-string p2, "type"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x5

    iput-object p2, p0, Lcom/arcai/netcut/util/SkuDetails;->mType:Ljava/lang/String;

    const-string p2, "price"

    const/4 v2, 0x0

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/arcai/netcut/util/SkuDetails;->mPrice:Ljava/lang/String;

    const-string p2, "price_amount_micros"

    const/4 v2, 0x4

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    const/4 v2, 0x5

    iput-wide v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mPriceAmountMicros:J

    const/4 v2, 0x3

    const-string p2, "price_currency_code"

    const/4 v2, 0x4

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/util/SkuDetails;->mPriceCurrencyCode:Ljava/lang/String;

    const/4 v2, 0x2

    const-string p2, "title"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x5

    iput-object p2, p0, Lcom/arcai/netcut/util/SkuDetails;->mTitle:Ljava/lang/String;

    const-string p2, "description"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/util/SkuDetails;->mDescription:Ljava/lang/String;

    nop

    return-void

    const/4 v2, 0x1
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mDescription:Ljava/lang/String;

    return-object v0

    const/4 v1, 0x0
.end method

.method public getPrice()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mPrice:Ljava/lang/String;

    const/4 v1, 0x1

    return-object v0

    const/4 v0, 0x4
.end method

.method public getPriceAmountMicros()J
    .locals 3

    const/4 v2, 0x4

    iget-wide v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mPriceAmountMicros:J

    return-wide v0

    const/4 v1, 0x6
.end method

.method public getPriceCurrencyCode()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mPriceCurrencyCode:Ljava/lang/String;

    const/4 v1, 0x3

    return-object v0

    const/4 v1, 0x7
.end method

.method public getSku()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mSku:Ljava/lang/String;

    const/4 v1, 0x3

    return-object v0

    const/4 v1, 0x0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mTitle:Ljava/lang/String;

    const/4 v1, 0x5

    return-object v0

    const/4 v1, 0x0
.end method

.method public getType()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/util/SkuDetails;->mType:Ljava/lang/String;

    const/4 v1, 0x5

    return-object v0

    const/4 v0, 0x4
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const/4 v2, 0x6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x5

    const-string v1, "SkuDetails:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/arcai/netcut/util/SkuDetails;->mJson:Ljava/lang/String;

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x5

    return-object v0

    const/4 v1, 0x7
.end method
