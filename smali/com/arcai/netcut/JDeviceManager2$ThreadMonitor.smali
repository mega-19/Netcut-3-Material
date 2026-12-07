.class Lcom/arcai/netcut/JDeviceManager2$ThreadMonitor;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JDeviceManager2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ThreadMonitor"
.end annotation


# instance fields
.field protected Master:Lcom/arcai/netcut/JDeviceManager2;

.field final synthetic this$0:Lcom/arcai/netcut/JDeviceManager2;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JDeviceManager2;Lcom/arcai/netcut/JDeviceManager2;)V
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceManager2$ThreadMonitor;->this$0:Lcom/arcai/netcut/JDeviceManager2;

    const/4 v0, 0x4

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x4

    const/4 p1, 0x0

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JDeviceManager2$ThreadMonitor;->Master:Lcom/arcai/netcut/JDeviceManager2;

    const/4 v0, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/JDeviceManager2$ThreadMonitor;->Master:Lcom/arcai/netcut/JDeviceManager2;

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JDeviceManager2$ThreadMonitor;->Master:Lcom/arcai/netcut/JDeviceManager2;

    const/4 v1, 0x4

    invoke-static {v0}, Lcom/arcai/netcut/JDeviceManager2;->access$000(Lcom/arcai/netcut/JDeviceManager2;)V

    nop

    return-void

    const/4 v1, 0x5
.end method
