.class Lcom/arcai/netcut/JNetCutDriver2$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver2;->initNodes()V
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

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$3;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$3;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->clear()V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$3;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v1, 0x7

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_blacklist:Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JBlackListItemManager;->clear()V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$3;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver2;->access$000(Lcom/arcai/netcut/JNetCutDriver2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnNetworkUserDataChanged()V

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$3;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v1, 0x6

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver2;->access$000(Lcom/arcai/netcut/JNetCutDriver2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnBlackListUIDataChange()V

    nop

    return-void

    const/4 v1, 0x6
.end method
