.class Lcom/arcai/netcut/JNetCutDriver$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver;->OnIdValueMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver;

.field final synthetic val$b:Z


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver;Z)V
    .locals 1

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$6;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v0, 0x7

    iput-boolean p2, p0, Lcom/arcai/netcut/JNetCutDriver$6;->val$b:Z

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver$6;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x7

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver;->access$000(Lcom/arcai/netcut/JNetCutDriver;)Lcom/arcai/netcut/UI/MainActivity2;

    move-result-object v0

    const/4 v2, 0x0

    iget-boolean v1, p0, Lcom/arcai/netcut/JNetCutDriver$6;->val$b:Z

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->SetProtection(Z)V

    nop

    return-void

    const/4 v1, 0x4
.end method
