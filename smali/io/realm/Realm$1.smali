.class Lio/realm/Realm$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/realm/Realm;->executeTransactionAsync(Lio/realm/Realm$Transaction;Lio/realm/Realm$Transaction$OnSuccess;Lio/realm/Realm$Transaction$OnError;)Lio/realm/RealmAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/realm/Realm;

.field final synthetic val$onError:Lio/realm/Realm$Transaction$OnError;

.field final synthetic val$onSuccess:Lio/realm/Realm$Transaction$OnSuccess;

.field final synthetic val$realmConfiguration:Lio/realm/RealmConfiguration;

.field final synthetic val$transaction:Lio/realm/Realm$Transaction;


# direct methods
.method constructor <init>(Lio/realm/Realm;Lio/realm/RealmConfiguration;Lio/realm/Realm$Transaction;Lio/realm/Realm$Transaction$OnSuccess;Lio/realm/Realm$Transaction$OnError;)V
    .locals 0

    iput-object p1, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iput-object p2, p0, Lio/realm/Realm$1;->val$realmConfiguration:Lio/realm/RealmConfiguration;

    iput-object p3, p0, Lio/realm/Realm$1;->val$transaction:Lio/realm/Realm$Transaction;

    iput-object p4, p0, Lio/realm/Realm$1;->val$onSuccess:Lio/realm/Realm$Transaction$OnSuccess;

    iput-object p5, p0, Lio/realm/Realm$1;->val$onError:Lio/realm/Realm$Transaction$OnError;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Throwable;

    iget-object v2, p0, Lio/realm/Realm$1;->val$realmConfiguration:Lio/realm/RealmConfiguration;

    invoke-static {v2}, Lio/realm/Realm;->getInstance(Lio/realm/RealmConfiguration;)Lio/realm/Realm;

    move-result-object v2

    invoke-virtual {v2}, Lio/realm/Realm;->beginTransaction()V

    const/4 v3, 0x0

    :try_start_0
    iget-object v4, p0, Lio/realm/Realm$1;->val$transaction:Lio/realm/Realm$Transaction;

    invoke-interface {v4, v2}, Lio/realm/Realm$Transaction;->execute(Lio/realm/Realm;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v2, v3}, Lio/realm/Realm;->commitTransaction(Z)V

    invoke-virtual {v2}, Lio/realm/Realm;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    invoke-virtual {v2}, Lio/realm/Realm;->isClosed()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v2}, Lio/realm/Realm;->isInTransaction()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Lio/realm/Realm;->cancelTransaction()V

    goto :goto_1

    :cond_2
    aget-object v4, v1, v3

    if-eqz v4, :cond_3

    const-string v4, "Could not cancel transaction, not currently in a transaction."

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v4, v5}, Lio/realm/log/RealmLog;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    :goto_1
    invoke-virtual {v2}, Lio/realm/Realm;->close()V

    :cond_4
    aget-object v1, v1, v3

    iget-object v2, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    invoke-virtual {v2}, Lio/realm/Realm;->hasValidNotifier()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-nez v2, :cond_7

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iget-object v0, v0, Lio/realm/Realm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v0, v0, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    new-instance v2, Lio/realm/Realm$1$1;

    invoke-direct {v2, p0}, Lio/realm/Realm$1$1;-><init>(Lio/realm/Realm$1;)V

    invoke-interface {v0, v2}, Lio/realm/internal/RealmNotifier;->post(Ljava/lang/Runnable;)V

    :cond_5
    if-eqz v1, :cond_11

    iget-object v0, p0, Lio/realm/Realm$1;->val$onError:Lio/realm/Realm$Transaction$OnError;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iget-object v0, v0, Lio/realm/Realm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v0, v0, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    new-instance v2, Lio/realm/Realm$1$2;

    invoke-direct {v2, p0, v1}, Lio/realm/Realm$1$2;-><init>(Lio/realm/Realm$1;Ljava/lang/Throwable;)V

    invoke-interface {v0, v2}, Lio/realm/internal/RealmNotifier;->post(Ljava/lang/Runnable;)V

    goto/16 :goto_3

    :cond_6
    iget-object v0, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iget-object v0, v0, Lio/realm/Realm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v0, v0, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    new-instance v2, Lio/realm/Realm$1$3;

    invoke-direct {v2, p0, v1}, Lio/realm/Realm$1$3;-><init>(Lio/realm/Realm$1;Ljava/lang/Throwable;)V

    invoke-interface {v0, v2}, Lio/realm/internal/RealmNotifier;->post(Ljava/lang/Runnable;)V

    goto/16 :goto_3

    :cond_7
    if-eqz v1, :cond_11

    instance-of v0, v1, Ljava/lang/RuntimeException;

    if-eqz v0, :cond_8

    check-cast v1, Ljava/lang/RuntimeException;

    throw v1

    :cond_8
    instance-of v0, v1, Ljava/lang/Exception;

    if-eqz v0, :cond_9

    new-instance v0, Lio/realm/exceptions/RealmException;

    const-string v2, "Async transaction failed"

    invoke-direct {v0, v2, v1}, Lio/realm/exceptions/RealmException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_9
    instance-of v0, v1, Ljava/lang/Error;

    if-eqz v0, :cond_11

    check-cast v1, Ljava/lang/Error;

    throw v1

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :catch_0
    move-exception v0

    :try_start_1
    aput-object v0, v1, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v2}, Lio/realm/Realm;->isClosed()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {v2}, Lio/realm/Realm;->isInTransaction()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v2}, Lio/realm/Realm;->cancelTransaction()V

    goto :goto_2

    :cond_a
    aget-object v0, v1, v3

    if-eqz v0, :cond_b

    const-string v0, "Could not cancel transaction, not currently in a transaction."

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0, v4}, Lio/realm/log/RealmLog;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_b
    :goto_2
    invoke-virtual {v2}, Lio/realm/Realm;->close()V

    :cond_c
    aget-object v0, v1, v3

    iget-object v1, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    invoke-virtual {v1}, Lio/realm/Realm;->hasValidNotifier()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_e

    if-eqz v0, :cond_11

    iget-object v1, p0, Lio/realm/Realm$1;->val$onError:Lio/realm/Realm$Transaction$OnError;

    if-eqz v1, :cond_d

    iget-object v1, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iget-object v1, v1, Lio/realm/Realm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v1, v1, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    new-instance v2, Lio/realm/Realm$1$2;

    invoke-direct {v2, p0, v0}, Lio/realm/Realm$1$2;-><init>(Lio/realm/Realm$1;Ljava/lang/Throwable;)V

    invoke-interface {v1, v2}, Lio/realm/internal/RealmNotifier;->post(Ljava/lang/Runnable;)V

    goto :goto_3

    :cond_d
    iget-object v1, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iget-object v1, v1, Lio/realm/Realm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v1, v1, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    new-instance v2, Lio/realm/Realm$1$3;

    invoke-direct {v2, p0, v0}, Lio/realm/Realm$1$3;-><init>(Lio/realm/Realm$1;Ljava/lang/Throwable;)V

    invoke-interface {v1, v2}, Lio/realm/internal/RealmNotifier;->post(Ljava/lang/Runnable;)V

    goto :goto_3

    :cond_e
    if-eqz v0, :cond_11

    instance-of v1, v0, Ljava/lang/RuntimeException;

    if-eqz v1, :cond_f

    check-cast v0, Ljava/lang/RuntimeException;

    throw v0

    :cond_f
    instance-of v1, v0, Ljava/lang/Exception;

    if-eqz v1, :cond_10

    new-instance v1, Lio/realm/exceptions/RealmException;

    const-string v2, "Async transaction failed"

    invoke-direct {v1, v2, v0}, Lio/realm/exceptions/RealmException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_10
    instance-of v1, v0, Ljava/lang/Error;

    if-eqz v1, :cond_11

    check-cast v0, Ljava/lang/Error;

    throw v0

    :cond_11
    :goto_3
    return-void

    :goto_4
    invoke-virtual {v2}, Lio/realm/Realm;->isClosed()Z

    move-result v4

    if-nez v4, :cond_14

    invoke-virtual {v2}, Lio/realm/Realm;->isInTransaction()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-virtual {v2}, Lio/realm/Realm;->cancelTransaction()V

    goto :goto_5

    :cond_12
    aget-object v4, v1, v3

    if-eqz v4, :cond_13

    const-string v4, "Could not cancel transaction, not currently in a transaction."

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v4, v5}, Lio/realm/log/RealmLog;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_13
    :goto_5
    invoke-virtual {v2}, Lio/realm/Realm;->close()V

    :cond_14
    aget-object v1, v1, v3

    iget-object v2, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    invoke-virtual {v2}, Lio/realm/Realm;->hasValidNotifier()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-nez v2, :cond_16

    if-eqz v1, :cond_19

    iget-object v2, p0, Lio/realm/Realm$1;->val$onError:Lio/realm/Realm$Transaction$OnError;

    if-eqz v2, :cond_15

    iget-object v2, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iget-object v2, v2, Lio/realm/Realm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v2, v2, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    new-instance v3, Lio/realm/Realm$1$2;

    invoke-direct {v3, p0, v1}, Lio/realm/Realm$1$2;-><init>(Lio/realm/Realm$1;Ljava/lang/Throwable;)V

    invoke-interface {v2, v3}, Lio/realm/internal/RealmNotifier;->post(Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_15
    iget-object v2, p0, Lio/realm/Realm$1;->this$0:Lio/realm/Realm;

    iget-object v2, v2, Lio/realm/Realm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v2, v2, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    new-instance v3, Lio/realm/Realm$1$3;

    invoke-direct {v3, p0, v1}, Lio/realm/Realm$1$3;-><init>(Lio/realm/Realm$1;Ljava/lang/Throwable;)V

    invoke-interface {v2, v3}, Lio/realm/internal/RealmNotifier;->post(Ljava/lang/Runnable;)V

    goto :goto_6

    :cond_16
    if-eqz v1, :cond_19

    instance-of v2, v1, Ljava/lang/RuntimeException;

    if-eqz v2, :cond_17

    check-cast v1, Ljava/lang/RuntimeException;

    throw v1

    :cond_17
    instance-of v2, v1, Ljava/lang/Exception;

    if-eqz v2, :cond_18

    new-instance v0, Lio/realm/exceptions/RealmException;

    const-string v2, "Async transaction failed"

    invoke-direct {v0, v2, v1}, Lio/realm/exceptions/RealmException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_18
    instance-of v2, v1, Ljava/lang/Error;

    if-eqz v2, :cond_19

    check-cast v1, Ljava/lang/Error;

    throw v1

    :cond_19
    :goto_6
    throw v0
.end method
