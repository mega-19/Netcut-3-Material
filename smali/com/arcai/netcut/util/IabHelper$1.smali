.class Lcom/arcai/netcut/util/IabHelper$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/util/IabHelper;->startSetup(Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/util/IabHelper;

.field final synthetic val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/util/IabHelper;Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;)V
    .locals 1

    const/4 v0, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v4, 0x1

    iget-boolean p1, p1, Lcom/arcai/netcut/util/IabHelper;->mDisposed:Z

    const/4 v4, 0x5

    if-eqz p1, :cond_0

    nop

    return-void

    const/4 v0, 0x6

    :cond_0
    const/4 v4, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const-string v0, "Billing service connected."

    const/4 v4, 0x0

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    invoke-static {p2}, Lcom/android/vending/billing/IInAppBillingService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/vending/billing/IInAppBillingService;

    move-result-object p2

    const/4 v4, 0x1

    iput-object p2, p1, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v4, 0x0

    iget-object p1, p1, Lcom/arcai/netcut/util/IabHelper;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    :try_start_0
    const/4 v4, 0x4

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const-string v0, "Checking for in-app billing 3 support."

    const/4 v4, 0x0

    invoke-virtual {p2, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iget-object p2, p2, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v4, 0x3

    const-string v0, "inapp"

    const/4 v4, 0x5

    const/4 v1, 0x3

    invoke-interface {p2, v1, p1, v0}, Lcom/android/vending/billing/IInAppBillingService;->isBillingSupported(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x5

    const/4 v0, 0x0

    const/4 v4, 0x0

    if-eqz p2, :cond_2

    const/4 v4, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;

    if-eqz p1, :cond_1

    const/4 v4, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;

    const/4 v4, 0x0

    new-instance v1, Lcom/arcai/netcut/util/IabResult;

    const/4 v4, 0x3

    const-string v2, "Error checking for billing v3 support."

    const/4 v4, 0x4

    invoke-direct {v1, p2, v2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v4, 0x6

    invoke-interface {p1, v1}, Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/arcai/netcut/util/IabResult;)V

    :cond_1
    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v4, 0x0

    iput-boolean v0, p1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    const/4 v4, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-boolean v0, p1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionUpdateSupported:Z

    nop

    return-void

    const/4 v2, 0x7

    :cond_2
    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x3

    const-string v3, "In-app billing version 3 supported for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v4, 0x5

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iget-object p2, p2, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const/4 v2, 0x5

    const-string v3, "subs"

    invoke-interface {p2, v2, p1, v3}, Lcom/android/vending/billing/IInAppBillingService;->isBillingSupported(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    const/4 v4, 0x4

    const/4 v2, 0x1

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const-string v3, "Subscription re-signup AVAILABLE."

    const/4 v4, 0x6

    invoke-virtual {p2, v3}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v4, 0x2

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v4, 0x0

    iput-boolean v2, p2, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionUpdateSupported:Z

    const/4 v4, 0x2

    goto :goto_0

    const/4 v1, 0x6

    :cond_3
    const/4 v4, 0x6

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const-string v3, "Subscription re-signup not available."

    invoke-virtual {p2, v3}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-boolean v0, p2, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionUpdateSupported:Z

    :goto_0
    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v4, 0x4

    iget-boolean p2, p2, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionUpdateSupported:Z

    const/4 v4, 0x1

    if-eqz p2, :cond_4

    const/4 v4, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-boolean v2, p1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    const/4 v4, 0x4

    goto :goto_1

    const/4 v1, 0x1

    :cond_4
    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iget-object p2, p2, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    const-string v3, "subs"

    invoke-interface {p2, v1, p1, v3}, Lcom/android/vending/billing/IInAppBillingService;->isBillingSupported(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 v4, 0x0

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const-string p2, "Subscriptions AVAILABLE."

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v4, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-boolean v2, p1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    const/4 v4, 0x5

    goto :goto_1

    const/4 v2, 0x1

    :cond_5
    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Subscriptions NOT AVAILABLE. Response: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x6

    invoke-virtual {p2, p1}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v4, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-boolean v0, p1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionsSupported:Z

    const/4 v4, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v4, 0x6

    iput-boolean v0, p1, Lcom/arcai/netcut/util/IabHelper;->mSubscriptionUpdateSupported:Z

    :goto_1
    const/4 v4, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    iput-boolean v2, p1, Lcom/arcai/netcut/util/IabHelper;->mSetupDone:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;

    if-eqz p1, :cond_6

    const/4 v4, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;

    new-instance p2, Lcom/arcai/netcut/util/IabResult;

    const-string v1, "Setup successful."

    invoke-direct {p2, v0, v1}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    invoke-interface {p1, p2}, Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/arcai/netcut/util/IabResult;)V

    :cond_6
    nop

    return-void

    const/4 v0, 0x4

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;

    const/4 v4, 0x6

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/arcai/netcut/util/IabHelper$1;->val$listener:Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;

    new-instance v0, Lcom/arcai/netcut/util/IabResult;

    const/16 v1, -0x3e9

    const/4 v4, 0x1

    const-string v2, "RemoteException while setting up in-app billing."

    invoke-direct {v0, v1, v2}, Lcom/arcai/netcut/util/IabResult;-><init>(ILjava/lang/String;)V

    const/4 v4, 0x6

    invoke-interface {p2, v0}, Lcom/arcai/netcut/util/IabHelper$OnIabSetupFinishedListener;->onIabSetupFinished(Lcom/arcai/netcut/util/IabResult;)V

    :cond_7
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    return-void

    const/4 v0, 0x2
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const-string v0, "Billing service disconnected."

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/util/IabHelper;->logDebug(Ljava/lang/String;)V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/util/IabHelper$1;->this$0:Lcom/arcai/netcut/util/IabHelper;

    const/4 v0, 0x1

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/arcai/netcut/util/IabHelper;->mService:Lcom/android/vending/billing/IInAppBillingService;

    return-void

    const/4 v1, 0x6
.end method
