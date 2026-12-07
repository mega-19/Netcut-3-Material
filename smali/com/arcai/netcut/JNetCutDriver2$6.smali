.class Lcom/arcai/netcut/JNetCutDriver2$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver2;->OnIdValueMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageIDValue;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$SettingItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$6;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver2$6;->val$SettingItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$6;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x2

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Item_options:Lcom/arcai/netcut/JExpandListView/JOptionItemManager;

    iget-object v1, p0, Lcom/arcai/netcut/JNetCutDriver2$6;->val$SettingItem:Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    check-cast v1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JOptionItemManager;->OnMessage(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V

    nop

    return-void

    const/4 v0, 0x0
.end method
