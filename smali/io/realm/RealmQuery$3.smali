.class Lio/realm/RealmQuery$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/realm/RealmQuery;->findAllSortedAsync(Ljava/lang/String;Lio/realm/Sort;)Lio/realm/RealmResults;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/realm/RealmQuery;

.field final synthetic val$fieldName:Ljava/lang/String;

.field final synthetic val$handoverQueryPointer:J

.field final synthetic val$realmConfiguration:Lio/realm/RealmConfiguration;

.field final synthetic val$sortOrder:Lio/realm/Sort;

.field final synthetic val$weakNotifier:Ljava/lang/ref/WeakReference;

.field final synthetic val$weakRealmResults:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Lio/realm/RealmQuery;Lio/realm/RealmConfiguration;Ljava/lang/String;JLio/realm/Sort;Ljava/lang/ref/WeakReference;Ljava/lang/ref/WeakReference;)V
    .locals 0

    iput-object p1, p0, Lio/realm/RealmQuery$3;->this$0:Lio/realm/RealmQuery;

    iput-object p2, p0, Lio/realm/RealmQuery$3;->val$realmConfiguration:Lio/realm/RealmConfiguration;

    iput-object p3, p0, Lio/realm/RealmQuery$3;->val$fieldName:Ljava/lang/String;

    iput-wide p4, p0, Lio/realm/RealmQuery$3;->val$handoverQueryPointer:J

    iput-object p6, p0, Lio/realm/RealmQuery$3;->val$sortOrder:Lio/realm/Sort;

    iput-object p7, p0, Lio/realm/RealmQuery$3;->val$weakRealmResults:Ljava/lang/ref/WeakReference;

    iput-object p8, p0, Lio/realm/RealmQuery$3;->val$weakNotifier:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Long;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lio/realm/RealmQuery$3;->val$realmConfiguration:Lio/realm/RealmConfiguration;

    invoke-static {v1}, Lio/realm/internal/SharedRealm;->getInstance(Lio/realm/RealmConfiguration;)Lio/realm/internal/SharedRealm;

    move-result-object v1
    :try_end_0
    .catch Lio/realm/internal/async/BadVersionException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lio/realm/RealmQuery$3;->this$0:Lio/realm/RealmQuery;

    iget-object v2, p0, Lio/realm/RealmQuery$3;->val$fieldName:Ljava/lang/String;

    invoke-static {v0, v2}, Lio/realm/RealmQuery;->access$200(Lio/realm/RealmQuery;Ljava/lang/String;)J

    move-result-wide v5

    iget-wide v3, p0, Lio/realm/RealmQuery$3;->val$handoverQueryPointer:J

    iget-object v7, p0, Lio/realm/RealmQuery$3;->val$sortOrder:Lio/realm/Sort;

    move-object v2, v1

    invoke-static/range {v2 .. v7}, Lio/realm/internal/TableQuery;->findAllSortedWithHandover(Lio/realm/internal/SharedRealm;JJLio/realm/Sort;)J

    move-result-wide v2

    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask$Result;->newRealmResultsResponse()Lio/realm/internal/async/QueryUpdateTask$Result;

    move-result-object v0

    iget-object v4, v0, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedTableViews:Ljava/util/IdentityHashMap;

    iget-object v5, p0, Lio/realm/RealmQuery$3;->val$weakRealmResults:Ljava/lang/ref/WeakReference;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->getVersionID()Lio/realm/internal/SharedRealm$VersionID;

    move-result-object v4

    iput-object v4, v0, Lio/realm/internal/async/QueryUpdateTask$Result;->versionID:Lio/realm/internal/SharedRealm$VersionID;

    iget-object v4, p0, Lio/realm/RealmQuery$3;->this$0:Lio/realm/RealmQuery;

    iget-object v5, p0, Lio/realm/RealmQuery$3;->val$weakNotifier:Ljava/lang/ref/WeakReference;

    sget-object v6, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_RESULTS:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-static {v4, v1, v5, v6, v0}, Lio/realm/RealmQuery;->access$000(Lio/realm/RealmQuery;Lio/realm/internal/SharedRealm;Ljava/lang/ref/WeakReference;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;Ljava/lang/Object;)V

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_1
    .catch Lio/realm/internal/async/BadVersionException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->isClosed()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->close()V

    :cond_0
    return-object v0

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-object v0, v1

    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_2

    :catch_2
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    :goto_0
    :try_start_2
    invoke-static {v0}, Lio/realm/log/RealmLog;->error(Ljava/lang/Throwable;)V

    iget-object v2, p0, Lio/realm/RealmQuery$3;->this$0:Lio/realm/RealmQuery;

    iget-object v3, p0, Lio/realm/RealmQuery$3;->val$weakNotifier:Ljava/lang/ref/WeakReference;

    sget-object v4, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->THROW_BACKGROUND_EXCEPTION:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-static {v2, v1, v3, v4, v0}, Lio/realm/RealmQuery;->access$000(Lio/realm/RealmQuery;Lio/realm/internal/SharedRealm;Ljava/lang/ref/WeakReference;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->isClosed()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->close()V

    goto :goto_3

    :catchall_1
    move-exception v0

    goto :goto_2

    :catch_3
    :goto_1
    :try_start_3
    const-string v1, "findAllSortedAsync handover could not complete due to a BadVersionException. Retry is scheduled by a REALM_CHANGED event."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lio/realm/log/RealmLog;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lio/realm/internal/SharedRealm;->isClosed()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lio/realm/internal/SharedRealm;->close()V

    goto :goto_3

    :goto_2
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->isClosed()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->close()V

    :cond_1
    throw v0

    :cond_2
    iget-wide v0, p0, Lio/realm/RealmQuery$3;->val$handoverQueryPointer:J

    invoke-static {v0, v1}, Lio/realm/internal/TableQuery;->nativeCloseQueryHandover(J)V

    :cond_3
    :goto_3
    invoke-static {}, Lio/realm/RealmQuery;->access$100()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Lio/realm/RealmQuery$3;->call()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
