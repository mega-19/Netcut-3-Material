.class Lcom/arcai/netcut/JNetCutDriver2$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver2;->OnOrderStatus(Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$OderStatus:Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;)V
    .locals 1

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$4;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v0, 0x3

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver2$4;->val$OderStatus:Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$4;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x6

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver2;->access$000(Lcom/arcai/netcut/JNetCutDriver2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v0

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2$4;->val$OderStatus:Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnOrderStatus(Lcom/arcai/netcut/JIPCMessage/JIPCMessageOrderStatus;)V

    nop

    return-void

    const/4 v2, 0x3
.end method
