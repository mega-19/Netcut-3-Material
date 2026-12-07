.class final Lcom/arcai/netcut/MdAdvTools$StopAllTask;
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
    name = "StopAllTask"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$StopAllTask;->ctx:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$StopAllTask;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/arcai/netcut/MdAdvTools;->access$2400(Landroid/content/Context;)V

    return-void
.end method
