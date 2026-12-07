.class Lcom/arcai/netcut/MdNetCut3$1;
.super Ljava/lang/Object;
.source "MdNetCut3.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdNetCut3;->show(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$drv:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$mac:Ljava/lang/String;

.field final synthetic val$node:Lcom/arcai/netcut/JNetWorkNode2;

.field final synthetic val$offline:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;Landroid/content/Context;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$mac:Ljava/lang/String;

    iput-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p3, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    iput-object p4, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iput-boolean p5, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$offline:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 p1, 0x0

    const/4 v0, 0x1

    packed-switch p2, :pswitch_data_0

    :try_start_0
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    goto/16 :goto_1

    :pswitch_0
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdAdvTools;->show(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto/16 :goto_2

    :pswitch_1
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdAdvTools;->dns(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto/16 :goto_2

    :pswitch_2
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdAdvTools;->startDayZ(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto/16 :goto_2

    :pswitch_3
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdNetCut3;->access$600(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto :goto_2

    :pswitch_4
    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$mac:Ljava/lang/String;

    invoke-static {p2, v0}, Lcom/arcai/netcut/MdNetCut3;->access$000(Ljava/lang/String;Z)V

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetWorkNode2;->isOffline()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 p1, 0x1

    :cond_0
    invoke-virtual {p2, v1, p1}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-boolean p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$offline:Z

    if-eqz p2, :cond_1

    const-string p2, "md_console_started"

    goto :goto_0

    :cond_1
    const-string p2, "md_console_stopped"

    :goto_0
    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$400(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$500(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    :pswitch_5
    invoke-static {}, Lcom/arcai/netcut/MdNetCut3;->access$200()Ljava/util/Map;

    move-result-object p1

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$mac:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$mac:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/arcai/netcut/MdNetCut3;->access$000(Ljava/lang/String;Z)V

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdNetCut3;->access$300(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto :goto_2

    :pswitch_6
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdNetCut3;->access$100(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto :goto_2

    :pswitch_8
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdTrafficMonitor;->show(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto/16 :goto_2

    :pswitch_7
    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$mac:Ljava/lang/String;

    invoke-static {p2, v0}, Lcom/arcai/netcut/MdNetCut3;->access$000(Ljava/lang/String;Z)V

    iget-object p2, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetWorkNode2;->isOffline()Z

    move-result v2

    if-nez v2, :cond_3

    const/4 p1, 0x1

    :cond_3
    invoke-virtual {p2, v1, p1}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :goto_1
    invoke-static {p1}, Lcom/arcai/netcut/MdNetCut3;->access$700(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    goto :goto_4

    :goto_3
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$1;->val$ctx:Landroid/content/Context;

    const-string p2, "md_tools_error"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$400(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdNetCut3;->access$500(Landroid/content/Context;Ljava/lang/String;)V

    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
