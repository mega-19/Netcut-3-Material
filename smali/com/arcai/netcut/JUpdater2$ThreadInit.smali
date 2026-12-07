.class Lcom/arcai/netcut/JUpdater2$ThreadInit;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JUpdater2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ThreadInit"
.end annotation


# instance fields
.field protected MasterDriver:Lcom/arcai/netcut/JUpdater2;

.field final synthetic this$0:Lcom/arcai/netcut/JUpdater2;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JUpdater2;Lcom/arcai/netcut/JUpdater2;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JUpdater2$ThreadInit;->this$0:Lcom/arcai/netcut/JUpdater2;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x3

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JUpdater2$ThreadInit;->MasterDriver:Lcom/arcai/netcut/JUpdater2;

    const/4 v0, 0x4

    iput-object p2, p0, Lcom/arcai/netcut/JUpdater2$ThreadInit;->MasterDriver:Lcom/arcai/netcut/JUpdater2;

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JUpdater2$ThreadInit;->MasterDriver:Lcom/arcai/netcut/JUpdater2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JUpdater2;->ThreadInitRun()V

    nop

    return-void

    const/4 v0, 0x1
.end method
