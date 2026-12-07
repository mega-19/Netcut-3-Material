.class Lcom/arcai/netcut/JDeviceManager$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JDeviceManager;->ShowDeviceDlg()V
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

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceManager$2;->this$0:Lcom/arcai/netcut/JDeviceManager;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager$2;->this$0:Lcom/arcai/netcut/JDeviceManager;

    const/4 v1, 0x7

    invoke-static {v0}, Lcom/arcai/netcut/JDeviceManager;->access$100(Lcom/arcai/netcut/JDeviceManager;)Lcom/arcai/netcut/UI/MainActivity2;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->Dlg_Show_DeviceManager()V

    nop

    return-void

    const/4 v1, 0x4
.end method
