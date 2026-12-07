.class Lcom/arcai/netcut/UI/MainActivityTabLayout$19;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnProAccountUIDataChange()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic val$member:Lcom/arcai/netcut/UI/JNetCutMemberFragment;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$19;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x6

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$19;->val$member:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$19;->val$member:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->OnUIDataChange()V

    const/4 v1, 0x6

    return-void

    const/4 v0, 0x4
.end method
