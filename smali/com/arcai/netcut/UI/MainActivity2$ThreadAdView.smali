.class Lcom/arcai/netcut/UI/MainActivity2$ThreadAdView;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/UI/MainActivity2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ThreadAdView"
.end annotation


# instance fields
.field protected Parent:Lcom/arcai/netcut/UI/MainActivity2;

.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$ThreadAdView;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x6

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x5

    const/4 p1, 0x0

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$ThreadAdView;->Parent:Lcom/arcai/netcut/UI/MainActivity2;

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$ThreadAdView;->Parent:Lcom/arcai/netcut/UI/MainActivity2;

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$ThreadAdView;->Parent:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v1, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->ThreadAdViewRun()V

    nop

    return-void

    const/4 v1, 0x0
.end method
