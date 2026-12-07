.class Lcom/arcai/netcut/JNetCutDriver2$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver2;->HandleIPCBatch2(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$UIMessageWork:Ljava/util/ArrayList;

.field final synthetic val$bUINodeUpdate:Z


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;ZLjava/util/ArrayList;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    iput-boolean p2, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->val$bUINodeUpdate:Z

    const/4 v0, 0x1

    iput-object p3, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->val$UIMessageWork:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->val$bUINodeUpdate:Z

    const/4 v6, 0x6

    if-eqz v0, :cond_0

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver2;->access$400(Lcom/arcai/netcut/JNetCutDriver2;)V

    :cond_0
    const/4 v6, 0x4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->val$UIMessageWork:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    iget-object v2, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->val$UIMessageWork:Ljava/util/ArrayList;

    const/4 v6, 0x5

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v6, 0x4

    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

    const/4 v6, 0x3

    invoke-virtual {v2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v3

    const/4 v6, 0x1

    const/4 v4, 0x1

    if-eq v3, v4, :cond_3

    const/4 v4, 0x5

    if-eq v3, v4, :cond_2

    const/4 v6, 0x2

    const/4 v4, 0x7

    if-eq v3, v4, :cond_1

    packed-switch v3, :pswitch_data_0

    const/4 v6, 0x3

    const-string v3, "IPC MESSAGE"

    const/4 v6, 0x3

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Not understanding message type "

    const/4 v6, 0x6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    invoke-virtual {v2}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;->TypeID()I

    move-result v2

    const/4 v6, 0x3

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    const/4 v0, 0x3

    :pswitch_0
    const/4 v6, 0x6

    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;

    const/4 v6, 0x6

    iget-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v6, 0x5

    invoke-static {v3, v2}, Lcom/arcai/netcut/JNetCutDriver2;->access$600(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageBlackList;)V

    goto :goto_1

    const/4 v5, 0x3

    :cond_1
    const/4 v6, 0x0

    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;

    iget-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v6, 0x6

    invoke-static {v3, v2}, Lcom/arcai/netcut/JNetCutDriver2;->access$500(Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JIPCMessage/JIPCMessageGroundSetting;)V

    const/4 v6, 0x1

    goto :goto_1

    const/4 v4, 0x2

    :cond_2
    check-cast v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;

    iget-object v3, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v3, v3, Lcom/arcai/netcut/JNetCutDriver2;->m_ManagerAction:Lcom/arcai/netcut/JActionManager2;

    const/4 v6, 0x2

    iget-object v2, v2, Lcom/arcai/netcut/JIPCMessage/JIPCMessageMessage;->m_sMessage:Ljava/lang/String;

    invoke-virtual {v3, v2, v0}, Lcom/arcai/netcut/JActionManager2;->ShowMessage(Ljava/lang/String;I)V

    :cond_3
    :goto_1
    :pswitch_1
    add-int/lit8 v1, v1, 0x1

    const/4 v6, 0x6

    goto :goto_0

    const/4 v5, 0x3

    :cond_4
    const/4 v6, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$8;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-static {v0}, Lcom/arcai/netcut/JNetCutDriver2;->access$000(Lcom/arcai/netcut/JNetCutDriver2;)Lcom/arcai/netcut/UI/MainActivityTabLayout;

    move-result-object v0

    const/4 v6, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnNetworkUserDataChanged()V

    nop

    return-void

    const/4 v2, 0x1

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
