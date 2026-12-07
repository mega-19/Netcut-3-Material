.class Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JNetCutDriver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SocketReaderThread"
.end annotation


# instance fields
.field protected MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v0, 0x5

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x4

    const/4 p1, 0x0

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver$SocketReaderThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver;->SocketReaderThreadRun()V

    nop

    return-void

    const/4 v1, 0x2
.end method
