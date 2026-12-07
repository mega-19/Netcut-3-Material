.class final Lcom/arcai/netcut/MdAdvTools$CallbackPost;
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
    name = "CallbackPost"
.end annotation


# instance fields
.field private final cb:Lcom/arcai/netcut/MdAdvTools$Callback;

.field private final ok:Z

.field private final out:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdAdvTools$Callback;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$CallbackPost;->cb:Lcom/arcai/netcut/MdAdvTools$Callback;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$CallbackPost;->out:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/arcai/netcut/MdAdvTools$CallbackPost;->ok:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$CallbackPost;->cb:Lcom/arcai/netcut/MdAdvTools$Callback;

    iget-object v1, p0, Lcom/arcai/netcut/MdAdvTools$CallbackPost;->out:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/arcai/netcut/MdAdvTools$CallbackPost;->ok:Z

    invoke-interface {v0, v1, v2}, Lcom/arcai/netcut/MdAdvTools$Callback;->done(Ljava/lang/String;Z)V

    return-void
.end method
