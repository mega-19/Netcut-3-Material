.class Lcom/arcai/netcut/UI/MainActivityTabLayout$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->ShowAd()V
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

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$9;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$9;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->isFinishing()Z

    move-result v0

    const/4 v2, 0x6

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v0, 0x3

    :cond_0
    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$9;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v1, 0x5

    const/4 v1, 0x1

    const/4 v2, 0x2

    iput-boolean v1, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->mShowAd:Z

    nop

    return-void

    const/4 v2, 0x0
.end method
