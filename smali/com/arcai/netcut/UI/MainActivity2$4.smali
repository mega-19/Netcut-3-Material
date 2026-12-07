.class Lcom/arcai/netcut/UI/MainActivity2$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->HideAd()V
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

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$4;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$4;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v1, 0x5

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$4;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->mAdView:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x7

    const/16 v1, 0x8

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->setVisibility(I)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$4;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x4

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->mAdView:Lcom/google/android/gms/ads/AdView;

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->pause()V

    nop

    return-void

    const/4 v2, 0x4
.end method
