.class Lcom/arcai/netcut/JDeviceManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JDeviceManager;->OnDeviceMessage(Lcom/arcai/netcut/JIPCMessage/JIPCMessageDevice;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JDeviceManager;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JDeviceManager;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceManager$1;->this$0:Lcom/arcai/netcut/JDeviceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager$1;->this$0:Lcom/arcai/netcut/JDeviceManager;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    const/4 v2, 0x4

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager$1;->this$0:Lcom/arcai/netcut/JDeviceManager;

    const/4 v2, 0x1

    iget-object v0, v0, Lcom/arcai/netcut/JDeviceManager;->m_DevArray:Ljava/util/ArrayList;

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/JDeviceManager$1;->this$0:Lcom/arcai/netcut/JDeviceManager;

    iget-object v1, v1, Lcom/arcai/netcut/JDeviceManager;->m_DeviceMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager$1;->this$0:Lcom/arcai/netcut/JDeviceManager;

    invoke-static {v0}, Lcom/arcai/netcut/JDeviceManager;->access$000(Lcom/arcai/netcut/JDeviceManager;)Lcom/arcai/netcut/JMonitorDeviceDlg;

    move-result-object v0

    const/4 v2, 0x5

    invoke-virtual {v0}, Lcom/arcai/netcut/JMonitorDeviceDlg;->OnDataChanged()V

    const/4 v2, 0x1

    return-void

    const/4 v1, 0x2
.end method
