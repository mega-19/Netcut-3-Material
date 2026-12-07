.class Lcom/arcai/netcut/UI/MainActivityTabLayout$20;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnOptionUIDataChange()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic val$option:Lcom/arcai/netcut/UI/JNetCutOptionFragment;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutOptionFragment;)V
    .locals 1

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$20;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$20;->val$option:Lcom/arcai/netcut/UI/JNetCutOptionFragment;

    const/4 v0, 0x6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$20;->val$option:Lcom/arcai/netcut/UI/JNetCutOptionFragment;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->OnUIDataChange()V

    nop

    return-void

    const/4 v0, 0x4
.end method
