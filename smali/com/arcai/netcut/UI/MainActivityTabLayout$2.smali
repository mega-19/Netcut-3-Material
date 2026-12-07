.class Lcom/arcai/netcut/UI/MainActivityTabLayout$2;
.super Lcom/google/android/gms/ads/AdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->onCreate(Landroid/os/Bundle;)V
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

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$2;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/google/android/gms/ads/AdListener;-><init>()V

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public onAdClosed()V
    .locals 5

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$2;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x6

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sUrl2Open:Ljava/lang/String;

    const-string v1, ""

    const/4 v4, 0x3

    if-eq v0, v1, :cond_0

    const/4 v4, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$2;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x6

    new-instance v1, Landroid/content/Intent;

    const/4 v4, 0x3

    const-string v2, "android.intent.action.VIEW"

    iget-object v3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$2;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x1

    iget-object v3, v3, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sUrl2Open:Ljava/lang/String;

    const/4 v4, 0x2

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->startActivity(Landroid/content/Intent;)V

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$2;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v4, 0x4

    const-string v1, ""

    iput-object v1, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_sUrl2Open:Ljava/lang/String;

    :cond_0
    const/4 v4, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$2;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$100(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V

    return-void

    const/4 v0, 0x2
.end method
