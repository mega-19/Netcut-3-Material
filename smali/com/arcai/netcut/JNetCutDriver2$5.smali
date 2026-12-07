.class Lcom/arcai/netcut/JNetCutDriver2$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver2;->UpdateProAcc(Lcom/arcai/netcut/JIPCMessage/JIPCMessageProAccount;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 1

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$5;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$5;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x3

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2$5;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetCutDriver2;->GetIsPro()Z

    move-result v1

    const/4 v2, 0x7

    xor-int/lit8 v1, v1, 0x1

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->ShowAD(Z)V

    nop

    return-void

    const/4 v2, 0x7
.end method
