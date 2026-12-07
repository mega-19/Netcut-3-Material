.class final Lcom/arcai/netcut/MdAdvTools$RootTask;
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
    name = "RootTask"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final then:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$RootTask;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$RootTask;->then:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$000()Z

    move-result v0

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/arcai/netcut/MdAdvTools$RootResult;

    iget-object v3, p0, Lcom/arcai/netcut/MdAdvTools$RootTask;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/arcai/netcut/MdAdvTools$RootTask;->then:Ljava/lang/Runnable;

    invoke-direct {v2, v3, v0, v4}, Lcom/arcai/netcut/MdAdvTools$RootResult;-><init>(Landroid/content/Context;ZLjava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
