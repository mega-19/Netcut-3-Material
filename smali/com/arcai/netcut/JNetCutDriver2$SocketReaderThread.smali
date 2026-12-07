.class Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JNetCutDriver2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SocketReaderThread"
.end annotation


# instance fields
.field protected MasterDriver:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver2;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetCutDriver2;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x3

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v0, 0x3

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver2;

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$SocketReaderThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->SocketReaderThreadRun()V

    nop

    return-void

    const/4 v0, 0x5
.end method
