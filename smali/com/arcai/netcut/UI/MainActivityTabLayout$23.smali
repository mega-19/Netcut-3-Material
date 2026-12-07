.class Lcom/arcai/netcut/UI/MainActivityTabLayout$23;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnNetworkUserDataChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic val$report:Lcom/arcai/netcut/UI/JNetCutReportFragment;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutReportFragment;)V
    .locals 1

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$23;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$23;->val$report:Lcom/arcai/netcut/UI/JNetCutReportFragment;

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$23;->val$report:Lcom/arcai/netcut/UI/JNetCutReportFragment;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/JNetCutReportFragment;->OnNetworkUserDataChanged()V

    const/4 v1, 0x6

    return-void

    const/4 v1, 0x4
.end method
