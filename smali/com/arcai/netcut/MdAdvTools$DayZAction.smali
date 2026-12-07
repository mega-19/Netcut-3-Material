.class final Lcom/arcai/netcut/MdAdvTools$DayZAction;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdAdvTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DayZAction"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final drv:Lcom/arcai/netcut/JNetCutDriver2;

.field private final node:Lcom/arcai/netcut/JNetWorkNode2;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p3, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->node:Lcom/arcai/netcut/JNetWorkNode2;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v2, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->node:Lcom/arcai/netcut/JNetWorkNode2;

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/MdAdvTools;->access$1400(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)Lcom/arcai/netcut/MdAdvTools$Rule;

    move-result-object v0

    iget-boolean v1, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->gate:Z

    if-nez v1, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->ctx:Landroid/content/Context;

    const-string v1, "md_adv_need_mitm"

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v1, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$1500(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->ctx:Landroid/content/Context;

    const-string v1, "md_adv_removed"

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$1500(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    iget-object v1, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->ctx:Landroid/content/Context;

    const-string v2, "md_adv_applied"

    invoke-static {v1, v2}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$DayZExpire;

    iget-object v3, p0, Lcom/arcai/netcut/MdAdvTools$DayZAction;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3, v0}, Lcom/arcai/netcut/MdAdvTools$DayZExpire;-><init>(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V

    const-wide/32 v3, 0x15f90

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
