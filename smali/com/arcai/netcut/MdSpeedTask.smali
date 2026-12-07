.class public Lcom/arcai/netcut/MdSpeedTask;
.super Ljava/lang/Object;
.source "MdSpeedTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final context:Landroid/content/Context;

.field private final progress:Landroid/app/ProgressDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/arcai/netcut/MdSpeedTask;->context:Landroid/content/Context;

    .line 19
    iput-object p2, p0, Lcom/arcai/netcut/MdSpeedTask;->progress:Landroid/app/ProgressDialog;

    .line 20
    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 24
    invoke-static {}, Lcom/arcai/netcut/MdSpeedTest;->measureAll()[Ljava/lang/String;

    move-result-object v0

    .line 25
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/arcai/netcut/MdSpeedUi;

    iget-object v3, p0, Lcom/arcai/netcut/MdSpeedTask;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/arcai/netcut/MdSpeedTask;->progress:Landroid/app/ProgressDialog;

    invoke-direct {v2, v3, v4, v0}, Lcom/arcai/netcut/MdSpeedUi;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;[Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 26
    return-void
.end method
