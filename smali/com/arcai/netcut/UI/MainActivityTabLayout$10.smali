.class Lcom/arcai/netcut/UI/MainActivityTabLayout$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->ThreadLocationReaderRun()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic val$nLocationProvider:I


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;I)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$10;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iput p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$10;->val$nLocationProvider:I

    const/4 v0, 0x6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$10;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$10;->val$nLocationProvider:I

    invoke-static {v0, v1}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->access$300(Lcom/arcai/netcut/UI/MainActivityTabLayout;I)V

    nop

    return-void

    const/4 v2, 0x2
.end method
