.class Lcom/arcai/netcut/UI/Schedule_Offline_dlg$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->HideAd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)V
    .locals 1

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$7;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$7;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->isFinishing()Z

    move-result v0

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    const/4 v2, 0x2

    return-void

    const/4 v0, 0x7

    :cond_0
    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$7;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v2, 0x6

    iget-object v0, v0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->mAdView:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x2

    const/16 v1, 0x8

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->setVisibility(I)V

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$7;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    iget-object v0, v0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->mAdView:Lcom/google/android/gms/ads/AdView;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdView;->pause()V

    nop

    return-void

    const/4 v0, 0x2
.end method
