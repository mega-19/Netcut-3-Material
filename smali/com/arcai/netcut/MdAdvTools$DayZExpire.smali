.class final Lcom/arcai/netcut/MdAdvTools$DayZExpire;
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
    name = "DayZExpire"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final rule:Lcom/arcai/netcut/MdAdvTools$Rule;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/MdAdvTools$Rule;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$DayZExpire;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$DayZExpire;->rule:Lcom/arcai/netcut/MdAdvTools$Rule;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DayZExpire;->rule:Lcom/arcai/netcut/MdAdvTools$Rule;

    iget-boolean v0, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DayZExpire;->rule:Lcom/arcai/netcut/MdAdvTools$Rule;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/arcai/netcut/MdAdvTools$Rule;->dayz:Z

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DayZExpire;->rule:Lcom/arcai/netcut/MdAdvTools$Rule;

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$1500(Lcom/arcai/netcut/MdAdvTools$Rule;Z)V

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DayZExpire;->ctx:Landroid/content/Context;

    const-string v1, "md_adv_removed"

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
