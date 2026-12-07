.class Lcom/arcai/netcut/MdStaleCleanup$1;
.super Ljava/lang/Object;
.source "MdStaleCleanup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdStaleCleanup;->run(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lcom/arcai/netcut/MdStaleCleanup$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/arcai/netcut/MdStaleCleanup$1;->val$ctx:Landroid/content/Context;

    # invokes: Lcom/arcai/netcut/MdStaleCleanup;->cleanup(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/arcai/netcut/MdStaleCleanup;->access$000(Landroid/content/Context;)V

    .line 34
    return-void
.end method
