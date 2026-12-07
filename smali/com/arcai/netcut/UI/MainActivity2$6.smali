.class Lcom/arcai/netcut/UI/MainActivity2$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->ThreadAdViewRun()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$6;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$6;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->mAdView:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2$6;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v1, v1, Lcom/arcai/netcut/UI/MainActivity2;->adRequest:Lcom/google/android/gms/ads/AdRequest;

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    const/4 v2, 0x2

    return-void

    const/4 v0, 0x5
.end method
