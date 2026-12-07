.class public Lcom/arcai/netcut/util/IabHelper;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;,
        Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;,
        Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;,
        Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;,
        Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;,
        Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;
    }
.end annotation


# static fields
.field public static final BILLING_RESPONSE_RESULT_BILLING_UNAVAILABLE:I = 0x3

.field public static final BILLING_RESPONSE_RESULT_DEVELOPER_ERROR:I = 0x5

.field public static final BILLING_RESPONSE_RESULT_ERROR:I = 0x6

.field public static final BILLING_RESPONSE_RESULT_ITEM_ALREADY_OWNED:I = 0x7

.field public static final BILLING_RESPONSE_RESULT_ITEM_NOT_OWNED:I = 0x8

.field public static final BILLING_RESPONSE_RESULT_ITEM_UNAVAILABLE:I = 0x4

.field public static final BILLING_RESPONSE_RESULT_OK:I = 0x0

.field public static final BILLING_RESPONSE_RESULT_SERVICE_UNAVAILABLE:I = 0x2

.field public static final BILLING_RESPONSE_RESULT_USER_CANCELED:I = 0x1

.field public static final GET_SKU_DETAILS_ITEM_LIST:Ljava/lang/String; = "ITEM_ID_LIST"

.field public static final GET_SKU_DETAILS_ITEM_TYPE_LIST:Ljava/lang/String; = "ITEM_TYPE_LIST"

.field public static final IABHELPER_BAD_RESPONSE:I = -0x3ea

.field public static final IABHELPER_ERROR_BASE:I = -0x3e8

.field public static final IABHELPER_INVALID_CONSUMPTION:I = -0x3f2

.field public static final IABHELPER_MISSING_TOKEN:I = -0x3ef

.field public static final IABHELPER_REMOTE_EXCEPTION:I = -0x3e9

.field public static final IABHELPER_SEND_INTENT_FAILED:I = -0x3ec

.field public static final IABHELPER_SUBSCRIPTIONS_NOT_AVAILABLE:I = -0x3f1

.field public static final IABHELPER_SUBSCRIPTION_UPDATE_NOT_AVAILABLE:I = -0x3f3

.field public static final IABHELPER_UNKNOWN_ERROR:I = -0x3f0

.field public static final IABHELPER_UNKNOWN_PURCHASE_RESPONSE:I = -0x3ee

.field public static final IABHELPER_USER_CANCELLED:I = -0x3ed

.field public static final IABHELPER_VERIFICATION_FAILED:I = -0x3eb

.field public static final INAPP_CONTINUATION_TOKEN:Ljava/lang/String; = "INAPP_CONTINUATION_TOKEN"

.field public static final ITEM_TYPE_INAPP:Ljava/lang/String; = "inapp"

.field public static final ITEM_TYPE_SUBS:Ljava/lang/String; = "subs"

.field public static final RESPONSE_BUY_INTENT:Ljava/lang/String; = "BUY_INTENT"

.field public static final RESPONSE_CODE:Ljava/lang/String; = "RESPONSE_CODE"

.field public static final RESPONSE_GET_SKU_DETAILS_LIST:Ljava/lang/String; = "DETAILS_LIST"

.field public static final RESPONSE_INAPP_ITEM_LIST:Ljava/lang/String; = "INAPP_PURCHASE_ITEM_LIST"

.field public static final RESPONSE_INAPP_PURCHASE_DATA:Ljava/lang/String; = "INAPP_PURCHASE_DATA"

.field public static final RESPONSE_INAPP_PURCHASE_DATA_LIST:Ljava/lang/String; = "INAPP_PURCHASE_DATA_LIST"

.field public static final RESPONSE_INAPP_SIGNATURE:Ljava/lang/String; = "INAPP_DATA_SIGNATURE"

.field public static final RESPONSE_INAPP_SIGNATURE_LIST:Ljava/lang/String; = "INAPP_DATA_SIGNATURE_LIST"


# instance fields
.field mAsyncInProgress:Z

.field private final mAsyncInProgressLock:Ljava/lang/Object;

.field mAsyncOperation:Ljava/lang/String;

.field mContext:Landroid/content/Context;

.field mDebugLog:Z

.field mDebugTag:Ljava/lang/String;

.field mDisposeAfterAsync:Z

.field mDisposed:Z

.field mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

.field mPurchasingItemType:Ljava/lang/String;

.field mRequestCode:I

.field mService:Lcom/android/vending/billing/IInAppBillingService;

.field mServiceConn:Landroid/content/ServiceConnection;

.field mSetupDone:Z

.field mSignatureBase64:Ljava/lang/String;

.field mSubscriptionUpdateSupported:Z

.field mSubscriptionsSupported:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x7

    const/4 v0, 0x0

    const/4 v2, 0x2

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugLog:Z

    const-string v1, "IabHelper"

    iput-object v1, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugTag:Ljava/lang/String;

    const/4 v2, 0x2

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSetupDone:Z

    const/4 v2, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDisposed:Z

    const/4 v2, 0x7

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDisposeAfterAsync:Z

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    const/4 v2, 0x4

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionUpdateSupported:Z

    const/4 v2, 0x5

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgress:Z

    const/4 v2, 0x5

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgressLock:Ljava/lang/Object;

    const/4 v2, 0x2

    const-string v0, ""

    const/4 v2, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncOperation:Ljava/lang/String;

    const/4 v2, 0x5

    const/4 v0, 0x0

    const/4 v2, 0x2

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSignatureBase64:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    const/4 v2, 0x2

    iput-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mSignatureBase64:Ljava/lang/String;

    const/4 v2, 0x4

    const-string p1, "IAB helper created."

    const/4 v2, 0x6

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    nop

    return-void

    const/4 v1, 0x6
.end method

.method private checkNotDisposed()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDisposed:Z

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "IabHelper was disposed of, so it cannot be used."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x6

    throw v0

    :cond_0
    nop

    return-void

    const/4 v1, 0x3
.end method

.method public static getResponseDesc(I)Ljava/lang/String;
    .locals 4

    const-string v0, "0:OK/1:User Canceled/2:Unknown/3:Billing Unavailable/4:Item unavailable/5:Developer Error/6:Error/7:Item Already Owned/8:Item not owned"

    const/4 v3, 0x5

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    const-string v1, "0:OK/-1001:Remote exception during initialization/-1002:Bad response received/-1003:Purchase signature verification failed/-1004:Send intent failed/-1005:User cancelled/-1006:Unknown purchase response/-1007:Missing token/-1008:Unknown error/-1009:Subscriptions not available/-1010:Invalid consumption attempt"

    const/4 v3, 0x3

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/16 v2, -0x3e8

    const/4 v3, 0x6

    if-gt p0, v2, :cond_1

    const/4 v3, 0x2

    sub-int/2addr v2, p0

    if-ltz v2, :cond_0

    const/4 v3, 0x7

    array-length v0, v1

    const/4 v3, 0x6

    if-ge v2, v0, :cond_0

    aget-object p0, v1, v2

    const/4 v3, 0x4

    return-object p0

    const/4 v2, 0x1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    const-string p0, ":Unknown IAB Helper Error"

    const/4 v3, 0x2

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x5

    return-object p0

    const/4 v2, 0x2

    :cond_1
    const/4 v3, 0x3

    if-ltz p0, :cond_3

    const/4 v3, 0x2

    array-length v1, v0

    if-lt p0, v1, :cond_2

    goto :goto_0

    const/4 v3, 0x1

    :cond_2
    aget-object p0, v0, p0

    const/4 v3, 0x5

    return-object p0

    const/4 v1, 0x2

    :cond_3
    :goto_0
    const/4 v3, 0x5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x6

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":Unknown"

    const/4 v3, 0x3

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x6

    return-object p0

    const/4 v3, 0x6
.end method


# virtual methods
.method checkSetupDone(Ljava/lang/String;)V
    .locals 4

    const/4 v3, 0x3

    iget-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSetupDone:Z

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x2

    const-string v1, "Illegal state for operation ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    const-string v1, "): IAB helper is not set up."

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x1

    const-string v2, "IAB helper is not set up. Can\'t perform operation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x3

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    nop

    return-void

    const/4 v0, 0x6
.end method

.method consume(Lcom/arcai/netcut/util/Purchase;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabException;
        }
    .end annotation

    const/4 v5, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const/4 v5, 0x7

    const-string v0, "consume"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    const/4 v5, 0x4

    iget-object v0, p1, Lcom/arcai/netcut/util/Purchase;->mItemType:Ljava/lang/String;

    const/4 v5, 0x3

    const-string v1, "inapp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x4

    if-nez v0, :cond_0

    const/4 v5, 0x5

    new-instance v0, Lcom/arcai/netcut/util/IabException;

    const/4 v5, 0x3

    const/16 v1, -0x3f2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Items of type \'"

    const/4 v5, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    iget-object p1, p1, Lcom/arcai/netcut/util/Purchase;->mItemType:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x5

    const-string p1, "\' can\'t be consumed."

    const/4 v5, 0x0

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x6

    invoke-direct {v0, v1, p1}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_0
    :try_start_0
    const/4 v5, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/util/Purchase;->getToken()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/util/Purchase;->getSku()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    if-eqz v0, :cond_3

    const/4 v5, 0x7

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v5, 0x1

    goto/16 :goto_0

    const/4 v5, 0x2

    :cond_1
    const/4 v5, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Consuming sku: "

    const/4 v5, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x4

    const-string v3, ", token: "

    const/4 v5, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x4

    invoke-virtual {p0, v2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    const/4 v5, 0x7

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v0}, Lcom/android/vending/billing/IInAppBillingService;->consumePurchase(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v5, 0x3

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x5

    const-string v2, "Successfully consumed sku: "

    const/4 v5, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x6

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v5, 0x7

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x2

    const-string v3, "Error consuming consuming sku "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    const-string v3, ". "

    const/4 v5, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x7

    invoke-static {v0}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x6

    invoke-virtual {p0, v2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    new-instance v2, Lcom/arcai/netcut/util/IabException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error consuming sku "

    const/4 v5, 0x2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x3

    invoke-direct {v2, v0, v1}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;)V

    throw v2

    :cond_3
    :goto_0
    const/4 v5, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x3

    const-string v2, "Can\'t consume "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". No token."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x4

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 v5, 0x1

    new-instance v0, Lcom/arcai/netcut/util/IabException;

    const/16 v2, -0x3ef

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x1

    const-string v4, "PurchaseInfo is missing token for sku: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    const-string v1, " "

    const/4 v5, 0x1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x2

    invoke-direct {v0, v2, v1}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;)V

    const/4 v5, 0x2

    throw v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const/4 v5, 0x7

    new-instance v1, Lcom/arcai/netcut/util/IabException;

    const/4 v5, 0x3

    const/16 v2, -0x3e9

    const/4 v5, 0x6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Remote exception while consuming. PurchaseInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x3

    invoke-direct {v1, v2, p1, v0}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;Ljava/lang/Exception;)V

    const/4 v5, 0x4

    throw v1
.end method

.method public consumeAsync(Lcom/arcai/netcut/util/Purchase;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const/4 v1, 0x1

    const-string v0, "consume"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    const/4 p1, 0x0

    const/4 v1, 0x6

    invoke-virtual {p0, v0, p2, p1}, Lcom/arcai/netcut/util/IabHelper;->consumeAsyncInternal(Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;)V

    return-void

    const/4 v0, 0x2
.end method

.method public consumeAsync(Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcai/netcut/util/Purchase;",
            ">;",
            "Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v1, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const/4 v1, 0x1

    const-string v0, "consume"

    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    const/4 v0, 0x4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/arcai/netcut/util/IabHelper;->consumeAsyncInternal(Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;)V

    const/4 v1, 0x6

    return-void

    const/4 v1, 0x1
.end method

.method consumeAsyncInternal(Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcai/netcut/util/Purchase;",
            ">;",
            "Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;",
            "Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v8, 0x4

    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    const/4 v8, 0x2

    const-string v0, "consume"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->flagStartAsync(Ljava/lang/String;)V

    new-instance v6, Ljava/lang/Thread;

    const/4 v8, 0x2

    new-instance v7, Lcom/arcai/netcut/util/IabHelper$3;

    move-object v0, v7

    move-object v0, v7

    move-object v1, p0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v3, p2

    move-object v5, p3

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/arcai/netcut/util/IabHelper$3;-><init>(Lcom/arcai/netcut/util/IabHelper;Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$OnConsumeFinishedListener;Landroid/os/Handler;Lcom/arcai/netcut/util/IabHelper$OnConsumeMultiFinishedListener;)V

    const/4 v8, 0x7

    invoke-direct {v6, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    const/4 v8, 0x1

    return-void

    const/4 v5, 0x0
.end method

.method public dispose()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgressLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const/4 v4, 0x2

    iget-boolean v1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgress:Z

    const/4 v4, 0x2

    if-eqz v1, :cond_0

    const/4 v4, 0x6

    new-instance v1, Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t dispose because an async operation ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    iget-object v3, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncOperation:Ljava/lang/String;

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    const-string v3, ") is in progress."

    const/4 v4, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x5

    invoke-direct {v1, v2}, Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    const/4 v4, 0x0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x6

    const-string v0, "Disposing."

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v4, 0x2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSetupDone:Z

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_1

    const-string v0, "Unbinding from service."

    const/4 v4, 0x6

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    :cond_1
    const/4 v4, 0x5

    const/4 v0, 0x1

    const/4 v4, 0x7

    iput-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDisposed:Z

    const/4 v4, 0x7

    const/4 v0, 0x0

    const/4 v4, 0x4

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    const/4 v4, 0x1

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v4, 0x0

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    nop

    return-void

    const/4 v0, 0x0

    :catchall_0
    move-exception v1

    :try_start_1
    const/4 v4, 0x7

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public disposeWhenFinished()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgressLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const/4 v2, 0x5

    iget-boolean v1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgress:Z

    if-eqz v1, :cond_0

    const-string v1, "Will dispose after async operation finishes."

    const/4 v2, 0x0

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v1, 0x1

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/arcai/netcut/util/IabHelper;->mDisposeAfterAsync:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    const/4 v1, 0x4

    :cond_0
    :try_start_1
    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/arcai/netcut/util/IabHelper;->dispose()V
    :try_end_1
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :goto_0
    :try_start_2
    const/4 v2, 0x4

    monitor-exit v0

    nop

    return-void

    const/4 v2, 0x3

    :catchall_0
    move-exception v1

    const/4 v2, 0x3

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public enableDebugLogging(Z)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    iput-boolean p1, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugLog:Z

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public enableDebugLogging(ZLjava/lang/String;)V
    .locals 1

    const/4 v0, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const/4 v0, 0x3

    iput-boolean p1, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugLog:Z

    iput-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugTag:Ljava/lang/String;

    return-void

    const/4 v0, 0x3
.end method

.method flagEndAsync()V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgressLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const-string v2, "Ending async operation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncOperation:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const-string v1, ""

    iput-object v1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncOperation:Ljava/lang/String;

    const/4 v1, 0x3

    const/4 v1, 0x0

    const/4 v3, 0x6

    iput-boolean v1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgress:Z

    const/4 v3, 0x1

    iget-boolean v1, p0, Lcom/arcai/netcut/util/IabHelper;->mDisposeAfterAsync:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x4

    if-eqz v1, :cond_0

    :try_start_1
    invoke-virtual {p0}, Lcom/arcai/netcut/util/IabHelper;->dispose()V
    :try_end_1
    .catch Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_0
    :try_start_2
    const/4 v3, 0x5

    monitor-exit v0

    nop

    return-void

    const/4 v0, 0x6

    :catchall_0
    move-exception v1

    const/4 v3, 0x4

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method flagStartAsync(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgressLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    const/4 v4, 0x5

    iget-boolean v1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgress:Z

    if-eqz v1, :cond_0

    new-instance v1, Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t start async operation ("

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") because another async operation ("

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncOperation:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    const-string p1, ") is in progress."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x2

    invoke-direct {v1, p1}, Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncOperation:Ljava/lang/String;

    const/4 v4, 0x2

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/arcai/netcut/util/IabHelper;->mAsyncInProgress:Z

    const/4 v4, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x2

    const-string v2, "Starting async operation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    monitor-exit v0

    nop

    return-void

    const/4 v1, 0x2

    :catchall_0
    move-exception p1

    const/4 v4, 0x4

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x6

    throw p1
.end method

.method getResponseCodeFromBundle(Landroid/os/Bundle;)I
    .locals 4

    const/4 v3, 0x3

    const-string v0, "RESPONSE_CODE"

    const/4 v3, 0x7

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "Bundle with null response code, assuming OK (known issue)"

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 p1, 0x7

    const/4 p1, 0x0

    return p1

    const/4 v1, 0x0

    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v3, 0x6

    if-eqz v0, :cond_1

    const/4 v3, 0x4

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    const/4 v2, 0x7

    :cond_1
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_2

    check-cast p1, Ljava/lang/Long;

    const/4 v3, 0x1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/4 v3, 0x7

    long-to-int p1, v0

    return p1

    const/4 v3, 0x3

    :cond_2
    const-string v0, "Unexpected type for bundle response code."

    const/4 v3, 0x4

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v3, 0x3

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 v3, 0x7

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected type for bundle response code: "

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x6

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x4

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getResponseCodeFromIntent(Landroid/content/Intent;)I
    .locals 4

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v3, 0x3

    const-string v0, "RESPONSE_CODE"

    const/4 v3, 0x7

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    const-string p1, "Intent with no response code, assuming OK (known issue)"

    const/4 v3, 0x6

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 p1, 0x5

    const/4 p1, 0x0

    return p1

    const/4 v3, 0x7

    :cond_0
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/Integer;

    const/4 v3, 0x3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    const/4 v1, 0x2

    :cond_1
    instance-of v0, p1, Ljava/lang/Long;

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/4 v3, 0x1

    long-to-int p1, v0

    const/4 v3, 0x2

    return p1

    const/4 v1, 0x3

    :cond_2
    const/4 v3, 0x7

    const-string v0, "Unexpected type for intent response code."

    const/4 v3, 0x2

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 v3, 0x1

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x6

    const-string v2, "Unexpected type for intent response code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const/4 v3, 0x5

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x6

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public handleActivityResult(IILandroid/content/Intent;)Z
    .locals 8

    iget v0, p0, Lcom/arcai/netcut/util/IabHelper;->mRequestCode:I

    const/4 v7, 0x1

    const/4 v1, 0x0

    const/4 v7, 0x1

    if-eq p1, v0, :cond_0

    return v1

    const/4 v2, 0x5

    :cond_0
    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const/4 v7, 0x0

    const-string p1, "handleActivityResult"

    const/4 v7, 0x0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    const/4 v7, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    const/4 v7, 0x1

    const/16 p1, -0x3ea

    const/4 v0, 0x2

    const/4 v0, 0x1

    const/4 v2, 0x0

    if-nez p3, :cond_2

    const-string p2, "Null data in IAB activity result."

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    new-instance p2, Lcom/arcai/netcut/util/IabResult;

    const/4 v7, 0x4

    const-string p3, "Null data in IAB result"

    invoke-direct {p2, p1, p3}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz p1, :cond_1

    const/4 v7, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x6

    invoke-interface {p1, p2, v2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_1
    return v0

    const/4 v6, 0x5

    :cond_2
    const/4 v7, 0x6

    invoke-virtual {p0, p3}, Lcom/arcai/netcut/util/IabHelper;->getResponseCodeFromIntent(Landroid/content/Intent;)I

    move-result v3

    const/4 v7, 0x0

    const-string v4, "INAPP_PURCHASE_DATA"

    invoke-virtual {p3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x2

    const-string v5, "INAPP_DATA_SIGNATURE"

    invoke-virtual {p3, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, -0x4

    const/4 v6, -0x1

    const/4 v7, 0x7

    if-ne p2, v6, :cond_9

    if-nez v3, :cond_9

    const-string p2, "Successful resultcode from purchase activity."

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v7, 0x0

    new-instance p2, Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Purchase data: "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v7, 0x1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x6

    const-string v3, "Data signature: "

    const/4 v7, 0x6

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Extras: "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v7, 0x4

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v7, 0x7

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected item type: "

    const/4 v7, 0x7

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchasingItemType:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    if-eqz v4, :cond_7

    const/4 v7, 0x6

    if-nez v5, :cond_3

    const/4 v7, 0x2

    goto/16 :goto_0

    const/4 v4, 0x6

    :cond_3
    :try_start_0
    new-instance p2, Lcom/arcai/netcut/util/Purchase;

    iget-object p3, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchasingItemType:Ljava/lang/String;

    invoke-direct {p2, p3, v4, v5}, Lcom/arcai/netcut/util/Purchase;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/arcai/netcut/util/Purchase;->getSku()Ljava/lang/String;

    move-result-object p3

    iget-object v3, p0, Lcom/arcai/netcut/util/IabHelper;->mSignatureBase64:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/arcai/netcut/util/Security;->verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    const/4 v7, 0x6

    if-nez v3, :cond_5

    const/4 v7, 0x6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x4

    const-string v3, "Purchase signature verification FAILED for sku "

    const/4 v7, 0x7

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x1

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 v7, 0x7

    new-instance v1, Lcom/arcai/netcut/util/IabResult;

    const/4 v7, 0x6

    const/16 v3, -0x3eb

    const/4 v7, 0x3

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Signature verification failed for sku "

    const/4 v7, 0x2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v7, 0x3

    invoke-direct {v1, v3, p3}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    iget-object p3, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x1

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    invoke-interface {p3, v1, p2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_4
    return v0

    const/4 v5, 0x3

    :cond_5
    const-string p3, "Purchase signature successfully verified."

    const/4 v7, 0x3

    invoke-virtual {p0, p3}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz p1, :cond_c

    const/4 v7, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x4

    new-instance p3, Lcom/arcai/netcut/util/IabResult;

    const-string v2, "Success"

    invoke-direct {p3, v1, v2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v7, 0x7

    invoke-interface {p1, p3, p2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    goto/16 :goto_1

    const/4 v7, 0x5

    :catch_0
    move-exception p2

    const/4 v7, 0x6

    const-string p3, "Failed to parse purchase data."

    invoke-virtual {p0, p3}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 v7, 0x0

    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v7, 0x4

    new-instance p2, Lcom/arcai/netcut/util/IabResult;

    const/4 v7, 0x3

    const-string p3, "Failed to parse purchase data."

    const/4 v7, 0x3

    invoke-direct {p2, p1, p3}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v7, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    if-eqz p1, :cond_6

    const/4 v7, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    invoke-interface {p1, p2, v2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_6
    const/4 v7, 0x0

    return v0

    const/4 v7, 0x6

    :cond_7
    :goto_0
    const-string p1, "BUG: either purchaseData or dataSignature is null."

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x7

    const-string p2, "Extras: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    const/4 v7, 0x6

    invoke-virtual {p2}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v7, 0x0

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    new-instance p1, Lcom/arcai/netcut/util/IabResult;

    const/16 p2, -0x3f0

    const/4 v7, 0x4

    const-string p3, "IAB returned null purchaseData or dataSignature"

    const/4 v7, 0x7

    invoke-direct {p1, p2, p3}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v7, 0x4

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x6

    if-eqz p2, :cond_8

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    invoke-interface {p2, p1, v2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_8
    return v0

    const/4 v1, 0x5

    :cond_9
    if-ne p2, v6, :cond_a

    const/4 v7, 0x6

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Result code was OK but in-app billing response was not OK: "

    const/4 v7, 0x0

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x7

    invoke-static {v3}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object p2

    const/4 v7, 0x2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v7, 0x2

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x0

    if-eqz p1, :cond_c

    new-instance p1, Lcom/arcai/netcut/util/IabResult;

    const-string p2, "Problem purchashing item."

    const/4 v7, 0x3

    invoke-direct {p1, v3, p2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v7, 0x7

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x0

    invoke-interface {p2, p1, v2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    const/4 v7, 0x3

    goto :goto_1

    const/4 v3, 0x5

    :cond_a
    if-nez p2, :cond_b

    const/4 v7, 0x5

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Purchase canceled - Response: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object p2

    const/4 v7, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v7, 0x7

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v7, 0x5

    new-instance p1, Lcom/arcai/netcut/util/IabResult;

    const/4 v7, 0x1

    const/16 p2, -0x3ed

    const-string p3, "User canceled."

    invoke-direct {p1, p2, p3}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x2

    if-eqz p2, :cond_c

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x3

    invoke-interface {p2, p1, v2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    goto :goto_1

    const/4 v0, 0x5

    :cond_b
    const/4 v7, 0x2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x6

    const-string p3, "Purchase failed. Result code: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    const-string p2, ". Response: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x4

    invoke-static {v3}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object p2

    const/4 v7, 0x7

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/4 v7, 0x5

    new-instance p1, Lcom/arcai/netcut/util/IabResult;

    const/4 v7, 0x4

    const/16 p2, -0x3ee

    const/4 v7, 0x0

    const-string p3, "Unknown purchase response."

    invoke-direct {p1, p2, p3}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v7, 0x0

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x5

    if-eqz p2, :cond_c

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    const/4 v7, 0x2

    invoke-interface {p2, p1, v2}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_c
    :goto_1
    return v0

    const/4 v5, 0x7
.end method

.method public launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v6, 0x3

    const-string v5, ""

    move-object v0, p0

    move-object v0, p0

    move-object v1, p1

    move-object v1, p1

    move-object v2, p2

    const/4 v6, 0x6

    move v3, p3

    move v3, p3

    move-object v4, p4

    move-object v4, p4

    const/4 v6, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/arcai/netcut/util/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    nop

    return-void

    const/4 v1, 0x2
.end method

.method public launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const-string v3, "inapp"

    const/4 v4, 0x5

    const/4 v4, 0x0

    move-object v0, p0

    move-object v0, p0

    move-object v1, p1

    move-object v1, p1

    move-object v2, p2

    const/4 v8, 0x4

    move v5, p3

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v7, p5

    invoke-virtual/range {v0 .. v7}, Lcom/arcai/netcut/util/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    nop

    return-void

    const/4 v3, 0x7
.end method

.method public launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    move-object v1, p0

    move-object v1, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v10, p3

    move/from16 v11, p5

    move/from16 v11, p5

    move-object/from16 v12, p6

    invoke-direct {v1}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const-string v2, "launchPurchaseFlow"

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/util/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    const-string v2, "launchPurchaseFlow"

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/util/IabHelper;->flagStartAsync(Ljava/lang/String;)V

    const-string v2, "subs"

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v13, 0x5

    const/4 v13, 0x0

    if-eqz v2, :cond_1

    iget-boolean v2, v1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    if-nez v2, :cond_1

    new-instance v2, Lcom/arcai/netcut/util/IabResult;

    const/16 v3, -0x3f1

    const-string v4, "Subscriptions are not available."

    invoke-direct {v2, v3, v4}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    if-eqz v12, :cond_0

    invoke-interface {v12, v2, v13}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_0
    nop

    return-void

    const/4 v2, 0x0

    :cond_1
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Constructing buy intent for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", item type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    if-eqz p4, :cond_5

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    const/4 v5, 0x6

    :cond_2
    iget-boolean v2, v1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionUpdateSupported:Z

    if-nez v2, :cond_4

    new-instance v2, Lcom/arcai/netcut/util/IabResult;

    const/16 v3, -0x3f3

    const-string v4, "Subscription updates are not available."

    invoke-direct {v2, v3, v4}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    if-eqz v12, :cond_3

    invoke-interface {v12, v2, v13}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_3
    return-void

    const/4 v7, 0x6

    :cond_4
    iget-object v2, v1, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v3, 0x5

    iget-object v4, v1, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, p4

    move-object/from16 v5, p4

    move-object v6, v9

    move-object v6, v9

    move-object v7, v10

    move-object/from16 v8, p7

    move-object/from16 v8, p7

    invoke-interface/range {v2 .. v8}, Lcom/android/vending/billing/IInAppBillingService;->getBuyIntentToReplaceSkus(ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    goto :goto_1

    const/4 v12, 0x1

    :cond_5
    :goto_0
    iget-object v2, v1, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v3, 0x3

    iget-object v4, v1, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    move-object v5, v9

    move-object v5, v9

    move-object v6, v10

    move-object/from16 v7, p7

    move-object/from16 v7, p7

    invoke-interface/range {v2 .. v7}, Lcom/android/vending/billing/IInAppBillingService;->getBuyIntent(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v2}, Lcom/arcai/netcut/util/IabHelper;->getResponseCodeFromBundle(Landroid/os/Bundle;)I

    move-result v3

    if-eqz v3, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to buy item, Error response: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    new-instance v2, Lcom/arcai/netcut/util/IabResult;

    const-string v4, "Unable to buy item"

    invoke-direct {v2, v3, v4}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    if-eqz v12, :cond_6

    invoke-interface {v12, v2, v13}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_6
    return-void

    const/4 v6, 0x1

    :cond_7
    const-string v3, "BUY_INTENT"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/app/PendingIntent;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Launching buy intent for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". Request code: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    iput v11, v1, Lcom/arcai/netcut/util/IabHelper;->mRequestCode:I

    iput-object v12, v1, Lcom/arcai/netcut/util/IabHelper;->mPurchaseListener:Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;

    iput-object v10, v1, Lcom/arcai/netcut/util/IabHelper;->mPurchasingItemType:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v3

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    const/4 v2, 0x4

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object v2, p1

    move v4, v11

    move v4, v11

    invoke-virtual/range {v2 .. v8}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;III)V
    :try_end_0
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    const/4 v13, 0x4

    :catch_0
    move-exception v0

    move-object v2, v0

    move-object v2, v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RemoteException while launching purchase flow for sku "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    invoke-virtual {v1}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    new-instance v2, Lcom/arcai/netcut/util/IabResult;

    const/16 v3, -0x3e9

    const-string v4, "Remote exception while starting purchase flow"

    invoke-direct {v2, v3, v4}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    if-eqz v12, :cond_8

    invoke-interface {v12, v2, v13}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    goto :goto_2

    const/4 v4, 0x4

    :catch_1
    move-exception v0

    move-object v2, v0

    move-object v2, v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SendIntentException while launching purchase flow for sku "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/content/IntentSender$SendIntentException;->printStackTrace()V

    invoke-virtual {v1}, Lcom/arcai/netcut/util/IabHelper;->flagEndAsync()V

    new-instance v2, Lcom/arcai/netcut/util/IabResult;

    const/16 v3, -0x3ec

    const-string v4, "Failed to send intent."

    invoke-direct {v2, v3, v4}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    if-eqz v12, :cond_8

    invoke-interface {v12, v2, v13}, Lcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;->onIabPurchaseFinished(Lcom/arcai/netcut/util/IabResult;Lcom/arcai/netcut/util/Purchase;)V

    :cond_8
    :goto_2
    nop

    return-void

    const/4 v2, 0x0
.end method

.method public launchSubscriptionPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v6, 0x1

    const-string v5, ""

    move-object v0, p0

    move-object v0, p0

    move-object v1, p1

    move-object v1, p1

    move-object v2, p2

    const/4 v6, 0x5

    move v3, p3

    move v3, p3

    move-object v4, p4

    move-object v4, p4

    const/4 v6, 0x7

    invoke-virtual/range {v0 .. v5}, Lcom/arcai/netcut/util/IabHelper;->launchSubscriptionPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    nop

    return-void

    const/4 v1, 0x6
.end method

.method public launchSubscriptionPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const-string v3, "subs"

    const/4 v8, 0x5

    const/4 v4, 0x0

    move-object v0, p0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v2, p2

    const/4 v8, 0x3

    move v5, p3

    move v5, p3

    move-object v6, p4

    move-object v6, p4

    move-object v7, p5

    move-object v7, p5

    const/4 v8, 0x2

    invoke-virtual/range {v0 .. v7}, Lcom/arcai/netcut/util/IabHelper;->launchPurchaseFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/arcai/netcut/util/IabHelper$OnIabPurchaseFinishedListener;Ljava/lang/String;)V

    const/4 v8, 0x5

    return-void

    const/4 v5, 0x1
.end method

.method logDebug(Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x5

    iget-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugLog:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugTag:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    nop

    return-void

    const/4 v0, 0x0
.end method

.method logError(Ljava/lang/String;)V
    .locals 4

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "In-app billing error: "

    const/4 v3, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    const/4 v0, 0x5
.end method

.method logWarn(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mDebugTag:Ljava/lang/String;

    const/4 v3, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "In-app billing warning: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x7

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    return-void

    const/4 v3, 0x5
.end method

.method public queryInventory()Lcom/arcai/netcut/util/Inventory;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabException;
        }
    .end annotation

    const/4 v0, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v0}, Lcom/arcai/netcut/util/IabHelper;->queryInventory(ZLjava/util/List;Ljava/util/List;)Lcom/arcai/netcut/util/Inventory;

    move-result-object v0

    const/4 v2, 0x2

    return-object v0

    const/4 v1, 0x3
.end method

.method public queryInventory(ZLjava/util/List;Ljava/util/List;)Lcom/arcai/netcut/util/Inventory;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/arcai/netcut/util/Inventory;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabException;
        }
    .end annotation

    const/4 v2, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const-string v0, "queryInventory"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Lcom/arcai/netcut/util/Inventory;

    invoke-direct {v0}, Lcom/arcai/netcut/util/Inventory;-><init>()V

    const/4 v2, 0x1

    const-string v1, "inapp"

    const/4 v2, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/arcai/netcut/util/IabHelper;->queryPurchases(Lcom/arcai/netcut/util/Inventory;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    new-instance p1, Lcom/arcai/netcut/util/IabException;

    const/4 v2, 0x2

    const-string p2, "Error refreshing inventory (querying owned items)."

    invoke-direct {p1, v1, p2}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;)V

    const/4 v2, 0x7

    throw p1

    :cond_0
    const/4 v2, 0x7

    if-eqz p1, :cond_1

    const-string v1, "inapp"

    invoke-virtual {p0, v1, v0, p2}, Lcom/arcai/netcut/util/IabHelper;->querySkuDetails(Ljava/lang/String;Lcom/arcai/netcut/util/Inventory;Ljava/util/List;)I

    move-result p2

    const/4 v2, 0x6

    if-eqz p2, :cond_1

    new-instance p1, Lcom/arcai/netcut/util/IabException;

    const-string p3, "Error refreshing inventory (querying prices of items)."

    invoke-direct {p1, p2, p3}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_1
    iget-boolean p2, p0, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    if-eqz p2, :cond_3

    const/4 v2, 0x7

    const-string p2, "subs"

    invoke-virtual {p0, v0, p2}, Lcom/arcai/netcut/util/IabHelper;->queryPurchases(Lcom/arcai/netcut/util/Inventory;Ljava/lang/String;)I

    move-result p2

    const/4 v2, 0x5

    if-eqz p2, :cond_2

    new-instance p1, Lcom/arcai/netcut/util/IabException;

    const/4 v2, 0x5

    const-string p3, "Error refreshing inventory (querying owned subscriptions)."

    const/4 v2, 0x1

    invoke-direct {p1, p2, p3}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_2
    if-eqz p1, :cond_3

    const-string p1, "subs"

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v0, p3}, Lcom/arcai/netcut/util/IabHelper;->querySkuDetails(Ljava/lang/String;Lcom/arcai/netcut/util/Inventory;Ljava/util/List;)I

    move-result p1

    const/4 v2, 0x7

    if-eqz p1, :cond_3

    const/4 v2, 0x6

    new-instance p2, Lcom/arcai/netcut/util/IabException;

    const-string p3, "Error refreshing inventory (querying prices of subscriptions)."

    invoke-direct {p2, p1, p3}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;)V

    throw p2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return-object v0

    const/4 v2, 0x7

    :catch_0
    move-exception p1

    const/4 v2, 0x6

    new-instance p2, Lcom/arcai/netcut/util/IabException;

    const/4 v2, 0x5

    const/16 p3, -0x3ea

    const-string v0, "Error parsing JSON response while refreshing inventory."

    invoke-direct {p2, p3, v0, p1}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;Ljava/lang/Exception;)V

    throw p2

    :catch_1
    move-exception p1

    const/4 v2, 0x6

    new-instance p2, Lcom/arcai/netcut/util/IabException;

    const/16 p3, -0x3e9

    const/4 v2, 0x5

    const-string v0, "Remote exception while refreshing inventory."

    const/4 v2, 0x2

    invoke-direct {p2, p3, v0, p1}, Lcom/arcai/netcut/util/IabException;-><init>(ILjava/lang/String;Ljava/lang/Exception;)V

    throw p2
.end method

.method public queryInventoryAsync(Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x6

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v0, p1}, Lcom/arcai/netcut/util/IabHelper;->queryInventoryAsync(ZLjava/util/List;Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;)V

    return-void

    const/4 v2, 0x0
.end method

.method public queryInventoryAsync(ZLjava/util/List;Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/arcai/netcut/util/IabHelper$IabAsyncInProgressException;
        }
    .end annotation

    const/4 v9, 0x4

    new-instance v6, Landroid/os/Handler;

    const/4 v9, 0x4

    invoke-direct {v6}, Landroid/os/Handler;-><init>()V

    const/4 v9, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const-string v0, "queryInventory"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->checkSetupDone(Ljava/lang/String;)V

    const-string v0, "refresh inventory"

    const/4 v9, 0x2

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->flagStartAsync(Ljava/lang/String;)V

    const/4 v9, 0x6

    new-instance v7, Ljava/lang/Thread;

    const/4 v9, 0x6

    new-instance v8, Lcom/arcai/netcut/util/IabHelper$2;

    move-object v0, v8

    move-object v0, v8

    move-object v1, p0

    const/4 v9, 0x5

    move v2, p1

    move v2, p1

    move-object v3, p2

    move-object v3, p2

    move-object v4, p3

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/arcai/netcut/util/IabHelper$2;-><init>(Lcom/arcai/netcut/util/IabHelper;ZLjava/util/List;Ljava/util/List;Lcom/arcai/netcut/util/IabHelper$QueryInventoryFinishedListener;Landroid/os/Handler;)V

    invoke-direct {v7, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/4 v9, 0x5

    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void

    const/4 v3, 0x0
.end method

.method queryPurchases(Lcom/arcai/netcut/util/Inventory;Ljava/lang/String;)I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v12, 0x6

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v12, 0x6

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x3

    const-string v1, "Querying owned items, item type: "

    const/4 v12, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v12, 0x0

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v12, 0x6

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v12, 0x7

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x0

    const-string v1, "Package name: "

    const/4 v12, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v12, 0x3

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v12, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v1, 0x0

    move v2, v0

    move v2, v0

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x2

    const-string v4, "Calling getPurchases with continuation token: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x2

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v12, 0x5

    invoke-virtual {p0, v3}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v12, 0x7

    iget-object v3, p0, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v4, 0x6

    const/4 v4, 0x3

    const/4 v12, 0x6

    iget-object v5, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v12, 0x3

    invoke-interface {v3, v4, v5, p2, v1}, Lcom/android/vending/billing/IInAppBillingService;->getPurchases(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/arcai/netcut/util/IabHelper;->getResponseCodeFromBundle(Landroid/os/Bundle;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x0

    const-string v5, "Owned items response: "

    const/4 v12, 0x2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x4

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x2

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v12, 0x7

    if-eqz v3, :cond_0

    const/4 v12, 0x3

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v12, 0x4

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x4

    const-string p2, "getPurchases() failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v12, 0x4

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v12, 0x2

    return v3

    const/4 v12, 0x5

    :cond_0
    const/4 v12, 0x7

    const-string v3, "INAPP_PURCHASE_ITEM_LIST"

    const/4 v12, 0x5

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    const/4 v12, 0x1

    if-eqz v3, :cond_7

    const-string v3, "INAPP_PURCHASE_DATA_LIST"

    const/4 v12, 0x3

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    const/4 v12, 0x0

    if-eqz v3, :cond_7

    const-string v3, "INAPP_DATA_SIGNATURE_LIST"

    const/4 v12, 0x7

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    const/4 v12, 0x3

    if-nez v3, :cond_1

    goto/16 :goto_3

    const/4 v6, 0x2

    :cond_1
    const-string v3, "INAPP_PURCHASE_ITEM_LIST"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v12, 0x3

    const-string v4, "INAPP_PURCHASE_DATA_LIST"

    const/4 v12, 0x2

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v12, 0x7

    const-string v5, "INAPP_DATA_SIGNATURE_LIST"

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    const/4 v12, 0x0

    move v6, v2

    move v6, v2

    const/4 v12, 0x2

    move v2, v0

    move v2, v0

    :goto_1
    const/4 v12, 0x6

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v12, 0x1

    if-ge v2, v7, :cond_4

    const/4 v12, 0x6

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    const/4 v12, 0x5

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    const/4 v12, 0x4

    check-cast v9, Ljava/lang/String;

    iget-object v10, p0, Lcom/arcai/netcut/util/IabHelper;->mSignatureBase64:Ljava/lang/String;

    invoke-static {v10, v7, v8}, Lcom/arcai/netcut/util/Security;->verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    const/4 v12, 0x5

    if-eqz v10, :cond_3

    new-instance v10, Ljava/lang/StringBuilder;

    const/4 v12, 0x2

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Sku is owned: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x5

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x3

    invoke-virtual {p0, v9}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v12, 0x2

    new-instance v9, Lcom/arcai/netcut/util/Purchase;

    const/4 v12, 0x5

    invoke-direct {v9, p2, v7, v8}, Lcom/arcai/netcut/util/Purchase;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x2

    invoke-virtual {v9}, Lcom/arcai/netcut/util/Purchase;->getToken()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    const/4 v12, 0x3

    if-eqz v8, :cond_2

    const/4 v12, 0x1

    const-string v8, "BUG: empty/null token!"

    const/4 v12, 0x0

    invoke-virtual {p0, v8}, Lcom/arcai/netcut/util/IabHelper;->logWarn(Ljava/lang/String;)V

    const/4 v12, 0x2

    new-instance v8, Ljava/lang/StringBuilder;

    const/4 v12, 0x5

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Purchase data: "

    const/4 v12, 0x5

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v12, 0x1

    invoke-virtual {p0, v7}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p1, v9}, Lcom/arcai/netcut/util/Inventory;->addPurchase(Lcom/arcai/netcut/util/Purchase;)V

    const/4 v12, 0x7

    goto :goto_2

    const/4 v2, 0x1

    :cond_3
    const/4 v12, 0x7

    const-string v6, "Purchase signature verification **FAILED**. Not adding item."

    const/4 v12, 0x6

    invoke-virtual {p0, v6}, Lcom/arcai/netcut/util/IabHelper;->logWarn(Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const/4 v12, 0x1

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "   Purchase data: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x0

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v12, 0x3

    invoke-virtual {p0, v6}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v12, 0x4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "   Signature: "

    const/4 v12, 0x7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v12, 0x4

    invoke-virtual {p0, v6}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v6, 0x2

    const/4 v6, 0x1

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    const/4 v10, 0x5

    :cond_4
    const/4 v12, 0x2

    const-string v2, "INAPP_CONTINUATION_TOKEN"

    const/4 v12, 0x7

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Continuation token: "

    const/4 v12, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v12, 0x2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    invoke-virtual {p0, v2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v12, 0x6

    if-eqz v2, :cond_6

    const/4 v12, 0x5

    if-eqz v6, :cond_5

    const/4 v12, 0x3

    const/16 v0, -0x3eb

    :cond_5
    const/4 v12, 0x7

    return v0

    const/4 v4, 0x1

    :cond_6
    move v2, v6

    move v2, v6

    const/4 v12, 0x0

    goto/16 :goto_0

    const/4 v2, 0x7

    :cond_7
    :goto_3
    const-string p1, "Bundle returned from getPurchases() doesn\'t contain required fields."

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/16 p1, -0x3ea

    const/4 v12, 0x0

    return p1

    const/4 v7, 0x1
.end method

.method querySkuDetails(Ljava/lang/String;Lcom/arcai/netcut/util/Inventory;Ljava/util/List;)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/util/Inventory;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v8, 0x2

    const-string v0, "Querying SKU details."

    const/4 v8, 0x5

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v8, 0x1

    new-instance v0, Ljava/util/ArrayList;

    const/4 v8, 0x6

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/util/Inventory;->getAllOwnedSkus(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    const/4 v8, 0x3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v8, 0x5

    if-eqz p3, :cond_1

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    const/4 v8, 0x7

    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v8, 0x0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v8, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v8, 0x1

    if-nez v2, :cond_0

    const/4 v8, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    const/4 v7, 0x7

    :cond_1
    const/4 v8, 0x2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p3

    const/4 v8, 0x4

    const/4 v1, 0x0

    const/4 v8, 0x6

    if-nez p3, :cond_2

    const-string p1, "queryPrices: nothing to do because there are no SKUs."

    const/4 v8, 0x1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    return v1

    const/4 v0, 0x3

    :cond_2
    new-instance p3, Ljava/util/ArrayList;

    const/4 v8, 0x1

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v8, 0x7

    div-int/lit8 v2, v2, 0x14

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    rem-int/lit8 v3, v3, 0x14

    const/4 v8, 0x7

    move v4, v1

    move v4, v1

    :goto_1
    if-ge v4, v2, :cond_4

    const/4 v8, 0x0

    new-instance v5, Ljava/util/ArrayList;

    const/4 v8, 0x2

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    mul-int/lit8 v6, v4, 0x14

    add-int/lit8 v7, v6, 0x14

    invoke-virtual {v0, v6, v7}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v6

    const/4 v8, 0x5

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    const/4 v8, 0x5

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/4 v8, 0x5

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x5

    goto :goto_2

    const/4 v0, 0x6

    :cond_3
    invoke-virtual {p3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    const/4 v8, 0x6

    goto :goto_1

    const/4 v5, 0x1

    :cond_4
    if-eqz v3, :cond_6

    const/4 v8, 0x4

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    mul-int/lit8 v2, v2, 0x14

    const/4 v8, 0x3

    add-int/2addr v3, v2

    const/4 v8, 0x7

    invoke-virtual {v0, v2, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v0

    const/4 v8, 0x4

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    const/4 v8, 0x7

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v8, 0x3

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x5

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x0

    goto :goto_3

    const/4 v3, 0x5

    :cond_5
    const/4 v8, 0x3

    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_7
    const/4 v8, 0x7

    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v8, 0x3

    if-eqz v0, :cond_a

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const/4 v8, 0x3

    const-string v3, "ITEM_ID_LIST"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const/4 v8, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v8, 0x4

    const/4 v3, 0x3

    const/4 v8, 0x6

    iget-object v4, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x2

    invoke-interface {v0, v3, v4, p1, v2}, Lcom/android/vending/billing/IInAppBillingService;->getSkuDetails(ILjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    const/4 v8, 0x5

    const-string v2, "DETAILS_LIST"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->getResponseCodeFromBundle(Landroid/os/Bundle;)I

    move-result p1

    const/4 v8, 0x3

    if-eqz p1, :cond_8

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "getSkuDetails() failed: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x2

    invoke-static {p1}, Lcom/arcai/netcut/util/IabHelper;->getResponseDesc(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x7

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v8, 0x1

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v8, 0x1

    return p1

    const/4 v4, 0x3

    :cond_8
    const-string p1, "getSkuDetails() returned a bundle with neither an error nor a detail list."

    const/4 v8, 0x3

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/util/IabHelper;->logError(Ljava/lang/String;)V

    const/16 p1, -0x3ea

    const/4 v8, 0x0

    return p1

    const/4 v6, 0x4

    :cond_9
    const-string v2, "DETAILS_LIST"

    const/4 v8, 0x7

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v8, 0x2

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    const/4 v8, 0x3

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v8, 0x0

    if-eqz v2, :cond_7

    const/4 v8, 0x6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v8, 0x7

    new-instance v3, Lcom/arcai/netcut/util/SkuDetails;

    invoke-direct {v3, p1, v2}, Lcom/arcai/netcut/util/SkuDetails;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x5

    const-string v4, "Got sku details: "

    const/4 v8, 0x2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x2

    invoke-virtual {p0, v2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v8, 0x6

    invoke-virtual {p2, v3}, Lcom/arcai/netcut/util/Inventory;->addSkuDetails(Lcom/arcai/netcut/util/SkuDetails;)V

    goto :goto_4

    const/4 v5, 0x6

    :cond_a
    return v1

    const/4 v5, 0x0
.end method

.method public startSetup(Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;)V
    .locals 4

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    const/4 v3, 0x0

    iget-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSetupDone:Z

    if-eqz v0, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const/4 v3, 0x3

    const-string v0, "IAB helper is already set up."

    const/4 v3, 0x3

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x3

    throw p1

    :cond_0
    const/4 v3, 0x6

    const-string v0, "Starting in-app billing setup."

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    new-instance v0, Lcom/arcai/netcut/util/IabHelper$1;

    const/4 v3, 0x6

    invoke-direct {v0, p0, p1}, Lcom/arcai/netcut/util/IabHelper$1;-><init>(Lcom/arcai/netcut/util/IabHelper;Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;)V

    iput-object v0, p0, Lcom/arcai/netcut/util/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.vending.billing.InAppBillingService.BIND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x3

    const-string v1, "com.android.vending"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v3, 0x5

    if-nez v1, :cond_1

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/arcai/netcut/util/IabHelper;->mServiceConn:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    goto :goto_0

    const/4 v3, 0x0

    :cond_1
    if-eqz p1, :cond_2

    new-instance v0, Lcom/arcai/netcut/util/IabResult;

    const/4 v3, 0x7

    const/4 v1, 0x3

    const-string v2, "Billing service unavailable on device."

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v3, 0x5

    invoke-interface {p1, v0}, Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/arcai/netcut/util/IabResult;)V

    :cond_2
    :goto_0
    nop

    return-void

    const/4 v0, 0x1
.end method

.method public subscriptionsSupported()Z
    .locals 2

    invoke-direct {p0}, Lcom/arcai/netcut/util/IabHelper;->checkNotDisposed()V

    iget-boolean v0, p0, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    return v0

    const/4 v1, 0x2
.end method
