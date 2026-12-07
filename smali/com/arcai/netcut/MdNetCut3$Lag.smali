.class final Lcom/arcai/netcut/MdNetCut3$Lag;
.super Ljava/lang/Object;
.source "MdNetCut3.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdNetCut3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Lag"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final cutMs:I

.field private cutNow:Z

.field private final drv:Lcom/arcai/netcut/JNetCutDriver2;

.field private final endAt:J

.field private final mac:Ljava/lang/String;

.field private final node:Lcom/arcai/netcut/JNetWorkNode2;

.field private final normalMs:I

.field private stopped:Z

.field private final wasOffline:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;Ljava/lang/String;III)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->cutNow:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->stopped:Z

    iput-object p1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p3, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->node:Lcom/arcai/netcut/JNetWorkNode2;

    iput-object p4, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->mac:Ljava/lang/String;

    iput p5, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->cutMs:I

    iput p6, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->normalMs:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    int-to-long p4, p7

    const-wide/16 p6, 0x3e8

    mul-long p4, p4, p6

    add-long/2addr p1, p4

    iput-wide p1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->endAt:J

    invoke-virtual {p3}, Lcom/arcai/netcut/JNetWorkNode2;->isOffline()Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->wasOffline:Z

    return-void
.end method


# virtual methods
.method finish(Z)V
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->stopped:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->stopped:Z

    invoke-static {}, Lcom/arcai/netcut/MdNetCut3;->access$1100()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/arcai/netcut/MdNetCut3;->access$200()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->mac:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_1

    invoke-static {}, Lcom/arcai/netcut/MdNetCut3;->access$200()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->mac:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->wasOffline:Z

    if-nez p1, :cond_2

    :try_start_0
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->node:Lcom/arcai/netcut/JNetWorkNode2;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->ctx:Landroid/content/Context;

    const-string v0, "md_lag_stopped"

    invoke-static {p1, v0}, Lcom/arcai/netcut/MdNetCut3;->access$400(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcai/netcut/MdNetCut3;->access$500(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 6

    iget-boolean v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->stopped:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->endAt:J

    const/4 v4, 0x1

    cmp-long v5, v0, v2

    if-ltz v5, :cond_1

    invoke-virtual {p0, v4}, Lcom/arcai/netcut/MdNetCut3$Lag;->finish(Z)V

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iget-object v1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->node:Lcom/arcai/netcut/JNetWorkNode2;

    iget-boolean v2, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->cutNow:Z

    invoke-virtual {v0, v1, v2}, Lcom/arcai/netcut/JNetCutDriver2;->Cut(Lcom/arcai/netcut/JNetWorkNode2;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    iget-boolean v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->cutNow:Z

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->cutMs:I

    goto :goto_0

    :cond_2
    iget v1, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->normalMs:I

    :goto_0
    int-to-long v1, v1

    xor-int/2addr v0, v4

    iput-boolean v0, p0, Lcom/arcai/netcut/MdNetCut3$Lag;->cutNow:Z

    invoke-static {}, Lcom/arcai/netcut/MdNetCut3;->access$1100()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "MdNetCut3"

    const-string v2, "lag cut failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0, v4}, Lcom/arcai/netcut/MdNetCut3$Lag;->finish(Z)V

    return-void
.end method

.method start()V
    .locals 1

    invoke-static {}, Lcom/arcai/netcut/MdNetCut3;->access$1100()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
