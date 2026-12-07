.class Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ThreadLocationReader"
.end annotation


# instance fields
.field protected MasterDriver:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x1

    const/4 p1, 0x0

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;->MasterDriver:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x7

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;->MasterDriver:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$ThreadLocationReader;->MasterDriver:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v1, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->ThreadLocationReaderRun()V

    nop

    return-void

    const/4 v1, 0x2
.end method
