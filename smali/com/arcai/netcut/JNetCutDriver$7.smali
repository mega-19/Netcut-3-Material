.class Lcom/arcai/netcut/JNetCutDriver$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver;->HandleIPCBatch2(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver;

.field final synthetic val$UIMessageWork:Ljava/util/ArrayList;

.field final synthetic val$bUINodeUpdate:Z


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver;ZLjava/util/ArrayList;)V
    .locals 1

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$7;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    iput-boolean p2, p0, Lcom/arcai/netcut/JNetCutDriver$7;->val$bUINodeUpdate:Z

    iput-object p3, p0, Lcom/arcai/netcut/JNetCutDriver$7;->val$UIMessageWork:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver$7;->val$bUINodeUpdate:Z

    if-eqz v0, :cond_0

    const/4 v6, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver$7;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v6, 0x4

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver;->access$200(Lcom/arcai/netcut/JNetCutDriver;)V

    :cond_0
    const/4 v0, 0x6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v6, 0x5

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver$7;->val$UIMessageWork:Ljava/util/ArrayList;

    const/4 v6, 0x3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x5

    if-ge v1, v2, :cond_3

    const/4 v6, 0x2

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver$7;->val$UIMessageWork:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    invoke-virtual {v2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v3

    const/4 v6, 0x3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    const/4 v4, 0x5

    if-eq v3, v4, :cond_1

    const/4 v6, 0x2

    const-string v3, "IPC MESSAGE"

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v6, 0x6

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    const-string v5, "Not understanding message type "

    const/4 v6, 0x5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    invoke-virtual {v2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x6

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    const/4 v5, 0x2

    :cond_1
    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;

    iget-object v3, p0, Lcom/arcai/netcut/JNetCutDriver$7;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v6, 0x7

    iget-object v3, v3, Lcom/arcai/netcut/JNetCutDriver;->m_ManagerAction:Lcom/arcai/netcut/JActionManager;

    iget-object v2, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_sMessage:Ljava/lang/String;

    invoke-virtual {v3, v2, v0}, Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V

    :cond_2
    :goto_1
    const/4 v6, 0x6

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    const/4 v2, 0x4

    :cond_3
    const/4 v6, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver$7;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver;->access$000(Lcom/arcai/netcut/JNetCutDriver;)Lcom/arcai/netcut/UI/MainActivity2;

    move-result-object v0

    const/4 v6, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->OnDataChanged()V

    nop

    return-void

    const/4 v6, 0x3
.end method
