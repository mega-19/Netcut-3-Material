.class final Lcom/arcai/netcut/MdAdvTools$RootResult;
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
    name = "RootResult"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final root:Z

.field private final then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;ZLjava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$RootResult;->ctx:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/arcai/netcut/MdAdvTools$RootResult;->root:Z

    iput-object p3, p0, Lcom/arcai/netcut/MdAdvTools$RootResult;->then:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-boolean v0, p0, Lcom/arcai/netcut/MdAdvTools$RootResult;->root:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$RootResult;->ctx:Landroid/content/Context;

    const-string v1, "md_adv_title"

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/arcai/netcut/MdAdvTools$RootResult;->ctx:Landroid/content/Context;

    const-string v3, "md_adv_need_root"

    invoke-static {v2, v3}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/MdAdvTools;->access$300(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$RootResult;->then:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_0
    return-void
.end method
