.class Lcom/arcai/netcut/JNetCutDriver$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver;->NotifyUIMessage(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver;

.field final synthetic val$sMess:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$3;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver$3;->val$sMess:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver$3;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver;->access$000(Lcom/arcai/netcut/JNetCutDriver;)Lcom/arcai/netcut/UI/MainActivity2;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver$3;->val$sMess:Ljava/lang/String;

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->OnMessages(Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x0
.end method
