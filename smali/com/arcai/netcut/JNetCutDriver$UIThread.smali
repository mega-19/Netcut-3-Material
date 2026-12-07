.class Lcom/arcai/netcut/JNetCutDriver$UIThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JNetCutDriver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UIThread"
.end annotation


# instance fields
.field protected MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JNetCutDriver;Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$UIThread;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$UIThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v0, 0x0

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver$UIThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

    nop

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver$UIThread;->MasterDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x0

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver;->access$400(Lcom/arcai/netcut/JNetCutDriver;)V

    nop

    return-void

    const/4 v0, 0x7
.end method
