.class Lcom/arcai/netcut/UI/MainActivityTabLayout$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->closeLocation()V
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

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$11;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$11;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x7

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$400(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Lcom/arcai/netcut/Tools/SimpleLocation;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$11;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-static {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$400(Lcom/arcai/netcut/UI/MainActivityTabLayout;)Lcom/arcai/netcut/Tools/SimpleLocation;

    move-result-object v0

    const/4 v2, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->endUpdates()V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$11;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$402(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/Tools/SimpleLocation;)Lcom/arcai/netcut/Tools/SimpleLocation;

    :cond_0
    nop

    return-void

    const/4 v0, 0x5
.end method
