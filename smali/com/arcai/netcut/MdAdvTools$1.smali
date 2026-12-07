.class Lcom/arcai/netcut/MdAdvTools$1;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdAdvTools;->menu(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$drv:Lcom/arcai/netcut/JNetCutDriver2;

.field final synthetic val$node:Lcom/arcai/netcut/JNetWorkNode2;

.field final synthetic val$r:Lcom/arcai/netcut/MdAdvTools$Rule;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    iput-object p3, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p4, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    packed-switch p2, :pswitch_data_0

    :try_start_0
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$1100(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;)V

    goto :goto_1

    :pswitch_1
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/arcai/netcut/MdAdvTools;->access$1000(Landroid/content/Context;)V

    goto :goto_1

    :pswitch_2
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdAdvTools;->startDayZ(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V

    goto :goto_1

    :pswitch_3
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    invoke-static {p1}, Lcom/arcai/netcut/MdAdvTools;->access$900(Landroid/content/Context;)V

    goto :goto_1

    :pswitch_4
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$800(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    goto :goto_1

    :pswitch_5
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$700(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    goto :goto_1

    :pswitch_6
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$600(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    goto :goto_1

    :pswitch_7
    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$r:Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$500(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :goto_0
    invoke-static {p1}, Lcom/arcai/netcut/MdAdvTools;->access$1200(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    goto :goto_3

    :goto_2
    const-string p2, "MdAdvTools"

    const-string v0, "menu action"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$1;->val$ctx:Landroid/content/Context;

    const-string p2, "md_adv_error"

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
