.class final Lio/realm/HandlerController;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field private static final NO_REALM_QUERY:Ljava/lang/Boolean;


# instance fields
.field final asyncRealmResults:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;",
            "Lio/realm/RealmQuery<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;"
        }
    .end annotation
.end field

.field private autoRefresh:Z

.field final changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lio/realm/RealmChangeListener<",
            "+",
            "Lio/realm/BaseRealm;",
            ">;>;"
        }
    .end annotation
.end field

.field final emptyAsyncRealmObject:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/internal/RealmObjectProxy;",
            ">;",
            "Lio/realm/RealmQuery<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;"
        }
    .end annotation
.end field

.field private final pendingOnSuccessAsyncTransactionCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field final realm:Lio/realm/BaseRealm;

.field final realmObjects:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/internal/RealmObjectProxy;",
            ">;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final referenceQueueAsyncRealmResults:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;"
        }
    .end annotation
.end field

.field final referenceQueueRealmObject:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Lio/realm/RealmModel;",
            ">;"
        }
    .end annotation
.end field

.field private final referenceQueueSyncRealmResults:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;"
        }
    .end annotation
.end field

.field final syncRealmResults:Lio/realm/internal/IdentitySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/realm/internal/IdentitySet<",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private updateAsyncQueriesTask:Ljava/util/concurrent/Future;

.field final weakChangeListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/RealmChangeListener<",
            "+",
            "Lio/realm/BaseRealm;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sput-object v0, Lio/realm/HandlerController;->NO_REALM_QUERY:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>(Lio/realm/BaseRealm;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->referenceQueueAsyncRealmResults:Ljava/lang/ref/ReferenceQueue;

    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->referenceQueueSyncRealmResults:Ljava/lang/ref/ReferenceQueue;

    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->referenceQueueRealmObject:Ljava/lang/ref/ReferenceQueue;

    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->emptyAsyncRealmObject:Ljava/util/Map;

    new-instance v0, Lio/realm/internal/IdentitySet;

    invoke-direct {v0}, Lio/realm/internal/IdentitySet;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->syncRealmResults:Lio/realm/internal/IdentitySet;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/realm/HandlerController;->pendingOnSuccessAsyncTransactionCallbacks:Ljava/util/List;

    iput-object p1, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    return-void
.end method

.method private collectAsyncRealmResultsCallbacks(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lio/realm/HandlerController;->collectRealmResultsCallbacks(Ljava/util/Iterator;Ljava/util/List;)V

    return-void
.end method

.method private collectRealmResultsCallbacks(Ljava/util/Iterator;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;>;",
            "Ljava/util/List<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;)V"
        }
    .end annotation

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/realm/RealmResults;

    if-nez v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lio/realm/RealmResults;->isLoaded()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lio/realm/RealmResults;->syncIfNeeded()V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private collectSyncRealmResultsCallbacks(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->syncRealmResults:Lio/realm/internal/IdentitySet;

    invoke-virtual {v0}, Lio/realm/internal/IdentitySet;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lio/realm/HandlerController;->collectRealmResultsCallbacks(Ljava/util/Iterator;Ljava/util/List;)V

    return-void
.end method

.method private completedAsyncQueriesUpdate(Lio/realm/internal/async/QueryUpdateTask$Result;)V
    .locals 8

    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v0, v0, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    invoke-virtual {v0}, Lio/realm/internal/SharedRealm;->getVersionID()Lio/realm/internal/SharedRealm$VersionID;

    move-result-object v0

    iget-object v1, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->versionID:Lio/realm/internal/SharedRealm$VersionID;

    invoke-virtual {v0, v1}, Lio/realm/internal/SharedRealm$VersionID;->compareTo(Lio/realm/internal/SharedRealm$VersionID;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    const-string p1, "COMPLETED_UPDATE_ASYNC_QUERIES %s caller is more advanced, Looper will updates queries"

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p0, v0, v1

    invoke-static {p1, v0}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    if-eqz v0, :cond_1

    const-string v0, "COMPLETED_UPDATE_ASYNC_QUERIES %s caller is behind advance_read"

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p0, v3, v1

    invoke-static {v0, v3}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_0
    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v0, v0, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v3, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->versionID:Lio/realm/internal/SharedRealm$VersionID;

    invoke-virtual {v0, v3}, Lio/realm/internal/SharedRealm;->refresh(Lio/realm/internal/SharedRealm$VersionID;)V
    :try_end_0
    .catch Lio/realm/internal/async/BadVersionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Failed to advance Caller Realm to Worker Realm version"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v3, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedTableViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v3}, Ljava/util/IdentityHashMap;->size()I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    iget-object p1, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedTableViews:Ljava/util/IdentityHashMap;

    invoke-virtual {p1}, Ljava/util/IdentityHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/realm/RealmResults;

    if-nez v5, :cond_2

    iget-object v3, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lio/realm/RealmResults;->swapTableViewPointer(J)V

    invoke-virtual {v5}, Lio/realm/RealmResults;->syncIfNeeded()V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "COMPLETED_UPDATE_ASYNC_QUERIES updating RealmResults %s"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p0, v5, v1

    aput-object v4, v5, v2

    invoke-static {v3, v5}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-direct {p0, v0}, Lio/realm/HandlerController;->collectSyncRealmResultsCallbacks(Ljava/util/List;)V

    invoke-virtual {p0, v0}, Lio/realm/HandlerController;->notifyAllListeners(Ljava/util/List;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lio/realm/HandlerController;->updateAsyncQueriesTask:Ljava/util/concurrent/Future;

    :goto_2
    return-void
.end method

.method private completedAsyncRealmObject(Lio/realm/internal/async/QueryUpdateTask$Result;)V
    .locals 6
    .annotation build Ledu/umd/cs/findbugs/annotations/SuppressFBWarnings;
        value = {
            "RC_REF_COMPARISON_BAD_PRACTICE_BOOLEAN"
        }
    .end annotation

    iget-object v0, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedRow:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_6

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/internal/RealmObjectProxy;

    if-eqz v1, :cond_6

    iget-object v2, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v2, v2, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    invoke-virtual {v2}, Lio/realm/internal/SharedRealm;->getVersionID()Lio/realm/internal/SharedRealm$VersionID;

    move-result-object v2

    iget-object v3, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->versionID:Lio/realm/internal/SharedRealm$VersionID;

    invoke-virtual {v2, v3}, Lio/realm/internal/SharedRealm$VersionID;->compareTo(Lio/realm/internal/SharedRealm$VersionID;)I

    move-result v2

    if-nez v2, :cond_1

    iget-object p1, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedRow:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, v0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/realm/HandlerController;->emptyAsyncRealmObject:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/realm/HandlerController;->emptyAsyncRealmObject:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v4, Lio/realm/HandlerController;->NO_REALM_QUERY:Ljava/lang/Boolean;

    invoke-virtual {p1, v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-interface {v1}, Lio/realm/internal/RealmObjectProxy;->realmGet$proxyState()Lio/realm/ProxyState;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Lio/realm/ProxyState;->onCompleted$realm(J)V

    invoke-interface {v1}, Lio/realm/internal/RealmObjectProxy;->realmGet$proxyState()Lio/realm/ProxyState;

    move-result-object p1

    invoke-virtual {p1}, Lio/realm/ProxyState;->notifyChangeListeners$realm()V

    goto/16 :goto_2

    :cond_1
    if-lez v2, :cond_5

    invoke-static {v1}, Lio/realm/RealmObject;->isValid(Lio/realm/RealmModel;)Z

    move-result p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz p1, :cond_2

    invoke-static {v1}, Lio/realm/RealmObject;->isValid(Lio/realm/RealmModel;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "[COMPLETED_ASYNC_REALM_OBJECT %s], realm: %s. RealmObject is already loaded, just notify it"

    new-array v0, v4, [Ljava/lang/Object;

    iget-object v4, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    aput-object v4, v0, v3

    aput-object p0, v0, v2

    invoke-static {p1, v0}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v1}, Lio/realm/internal/RealmObjectProxy;->realmGet$proxyState()Lio/realm/ProxyState;

    move-result-object p1

    invoke-virtual {p1}, Lio/realm/ProxyState;->notifyChangeListeners$realm()V

    goto :goto_2

    :cond_2
    const-string p1, "[COMPLETED_ASYNC_REALM_OBJECT %s, realm: %s. RealmObject is not loaded yet. Rerun the query."

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    aput-object p0, v4, v2

    invoke-static {p1, v4}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_4

    sget-object v1, Lio/realm/HandlerController;->NO_REALM_QUERY:Ljava/lang/Boolean;

    if-ne p1, v1, :cond_3

    goto :goto_0

    :cond_3
    check-cast p1, Lio/realm/RealmQuery;

    goto :goto_1

    :cond_4
    :goto_0
    iget-object p1, p0, Lio/realm/HandlerController;->emptyAsyncRealmObject:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/realm/RealmQuery;

    :goto_1
    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask;->newBuilder()Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;

    move-result-object v1

    iget-object v2, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v2}, Lio/realm/BaseRealm;->getConfiguration()Lio/realm/RealmConfiguration;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;->realmConfiguration(Lio/realm/RealmConfiguration;)Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;

    move-result-object v1

    invoke-virtual {p1}, Lio/realm/RealmQuery;->handoverQueryPointer()J

    move-result-wide v2

    invoke-virtual {p1}, Lio/realm/RealmQuery;->getArgument()Lio/realm/internal/async/ArgumentsHolder;

    move-result-object p1

    invoke-interface {v1, v0, v2, v3, p1}, Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;->addObject(Ljava/lang/ref/WeakReference;JLio/realm/internal/async/ArgumentsHolder;)Lio/realm/internal/async/QueryUpdateTask$Builder$HandlerStep;

    move-result-object p1

    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v0, v0, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v0, v0, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    sget-object v1, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_OBJECT:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-interface {p1, v0, v1}, Lio/realm/internal/async/QueryUpdateTask$Builder$HandlerStep;->sendToNotifier(Lio/realm/internal/RealmNotifier;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;)Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;

    move-result-object p1

    invoke-interface {p1}, Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;->build()Lio/realm/internal/async/QueryUpdateTask;

    move-result-object p1

    sget-object v0, Lio/realm/Realm;->asyncTaskExecutor:Lio/realm/internal/async/RealmThreadPoolExecutor;

    invoke-virtual {v0, p1}, Lio/realm/internal/async/RealmThreadPoolExecutor;->submitQueryUpdate(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_2

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Caller thread behind the Worker thread"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_2
    return-void
.end method

.method private completedAsyncRealmResults(Lio/realm/internal/async/QueryUpdateTask$Result;)V
    .locals 7

    iget-object v0, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedTableViews:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_5

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/RealmResults;

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-nez v1, :cond_0

    iget-object p1, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "[COMPLETED_ASYNC_REALM_RESULTS %s] realm: %s RealmResults GC\'d ignore results"

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {p1, v1}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_0
    iget-object v5, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v5, v5, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    invoke-virtual {v5}, Lio/realm/internal/SharedRealm;->getVersionID()Lio/realm/internal/SharedRealm$VersionID;

    move-result-object v5

    iget-object v6, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->versionID:Lio/realm/internal/SharedRealm$VersionID;

    invoke-virtual {v5, v6}, Lio/realm/internal/SharedRealm$VersionID;->compareTo(Lio/realm/internal/SharedRealm$VersionID;)I

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v1}, Lio/realm/RealmResults;->isLoaded()Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "[COMPLETED_ASYNC_REALM_RESULTS %s] , realm: %s same versions, using results (RealmResults is not loaded)"

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object p0, v3, v2

    invoke-static {v5, v3}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedTableViews:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, v0}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lio/realm/RealmResults;->swapTableViewPointer(J)V

    invoke-virtual {v1}, Lio/realm/RealmResults;->syncIfNeeded()V

    invoke-virtual {v1, v4}, Lio/realm/RealmResults;->notifyChangeListeners(Z)V

    goto :goto_0

    :cond_1
    const-string p1, "[COMPLETED_ASYNC_REALM_RESULTS %s] , realm: %s ignoring result the RealmResults (is already loaded)"

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {p1, v1}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    if-lez v5, :cond_4

    invoke-virtual {v1}, Lio/realm/RealmResults;->isLoaded()Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "[COMPLETED_ASYNC_REALM_RESULTS %s ] , %s caller is more advanced & RealmResults is not loaded, rerunning the query against the latest version"

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {p1, v1}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/realm/RealmQuery;

    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask;->newBuilder()Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;

    move-result-object v1

    iget-object v2, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v2}, Lio/realm/BaseRealm;->getConfiguration()Lio/realm/RealmConfiguration;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;->realmConfiguration(Lio/realm/RealmConfiguration;)Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;

    move-result-object v1

    invoke-virtual {p1}, Lio/realm/RealmQuery;->handoverQueryPointer()J

    move-result-wide v2

    invoke-virtual {p1}, Lio/realm/RealmQuery;->getArgument()Lio/realm/internal/async/ArgumentsHolder;

    move-result-object p1

    invoke-interface {v1, v0, v2, v3, p1}, Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;->add(Ljava/lang/ref/WeakReference;JLio/realm/internal/async/ArgumentsHolder;)Lio/realm/internal/async/QueryUpdateTask$Builder$RealmResultsQueryStep;

    move-result-object p1

    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v0, v0, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v0, v0, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    sget-object v1, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_RESULTS:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-interface {p1, v0, v1}, Lio/realm/internal/async/QueryUpdateTask$Builder$RealmResultsQueryStep;->sendToNotifier(Lio/realm/internal/RealmNotifier;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;)Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;

    move-result-object p1

    invoke-interface {p1}, Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;->build()Lio/realm/internal/async/QueryUpdateTask;

    move-result-object p1

    sget-object v0, Lio/realm/Realm;->asyncTaskExecutor:Lio/realm/internal/async/RealmThreadPoolExecutor;

    invoke-virtual {v0, p1}, Lio/realm/internal/async/RealmThreadPoolExecutor;->submitQueryUpdate(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0

    :cond_3
    const-string p1, "[COMPLETED_ASYNC_REALM_RESULTS %s] , %s caller is more advanced & RealmResults is loaded ignore the outdated result"

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {p1, v1}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    const-string p1, "[COMPLETED_ASYNC_REALM_RESULTS %s] , %s caller thread behind worker thread, ignore results (a batch update will update everything including this query)"

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {p1, v1}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    :goto_0
    return-void
.end method

.method private deleteWeakReferences()V
    .locals 2

    :goto_0
    iget-object v0, p0, Lio/realm/HandlerController;->referenceQueueAsyncRealmResults:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v0, p0, Lio/realm/HandlerController;->referenceQueueSyncRealmResults:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lio/realm/HandlerController;->syncRealmResults:Lio/realm/internal/IdentitySet;

    invoke-virtual {v1, v0}, Lio/realm/internal/IdentitySet;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    :goto_2
    iget-object v0, p0, Lio/realm/HandlerController;->referenceQueueRealmObject:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_2
    return-void
.end method

.method private static isIntentServiceThread()Z
    .locals 2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "IntentService["

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private notifyAsyncTransactionCallbacks()V
    .locals 2

    iget-object v0, p0, Lio/realm/HandlerController;->pendingOnSuccessAsyncTransactionCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/realm/HandlerController;->pendingOnSuccessAsyncTransactionCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/realm/HandlerController;->pendingOnSuccessAsyncTransactionCallbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_1
    return-void
.end method

.method private notifyGlobalListeners()V
    .locals 4

    iget-object v0, p0, Lio/realm/HandlerController;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v1}, Lio/realm/BaseRealm;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/RealmChangeListener;

    iget-object v2, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-interface {v1, v2}, Lio/realm/RealmChangeListener;->onChange(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1
    iget-object v2, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v2}, Lio/realm/BaseRealm;->isClosed()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/realm/RealmChangeListener;

    if-nez v3, :cond_2

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    :cond_1
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-interface {v3, v2}, Lio/realm/RealmChangeListener;->onChange(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    if-eqz v1, :cond_4

    iget-object v0, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_4
    return-void
.end method

.method private notifyRealmObjectCallbacks()V
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/realm/internal/RealmObjectProxy;

    if-nez v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Lio/realm/internal/RealmObjectProxy;->realmGet$proxyState()Lio/realm/ProxyState;

    move-result-object v3

    invoke-virtual {v3}, Lio/realm/ProxyState;->getRow$realm()Lio/realm/internal/Row;

    move-result-object v3

    invoke-interface {v3}, Lio/realm/internal/Row;->isAttached()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v2}, Lio/realm/internal/RealmObjectProxy;->realmGet$proxyState()Lio/realm/ProxyState;

    move-result-object v2

    invoke-virtual {v2}, Lio/realm/ProxyState;->getRow$realm()Lio/realm/internal/Row;

    move-result-object v2

    sget-object v3, Lio/realm/internal/Row;->EMPTY_ROW:Lio/realm/internal/Row;

    if-eq v2, v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    iget-object v1, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v1}, Lio/realm/BaseRealm;->isClosed()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/internal/RealmObjectProxy;

    invoke-interface {v1}, Lio/realm/internal/RealmObjectProxy;->realmGet$proxyState()Lio/realm/ProxyState;

    move-result-object v1

    invoke-virtual {v1}, Lio/realm/ProxyState;->notifyChangeListeners$realm()V

    goto :goto_1

    :cond_4
    return-void
.end method

.method private realmChanged(Z)V
    .locals 4

    const-string v0, "%s : %s"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    if-eqz p1, :cond_0

    const-string v2, "LOCAL_COMMIT"

    goto :goto_0

    :cond_0
    const-string v2, "REALM_CHANGED"

    :goto_0
    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p0, v1, v2

    invoke-static {v0, v1}, Lio/realm/log/RealmLog;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lio/realm/HandlerController;->deleteWeakReferences()V

    invoke-direct {p0}, Lio/realm/HandlerController;->threadContainsAsyncQueries()Z

    move-result v0

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    const-string v1, "Mixing asynchronous queries with local writes should be avoided. Realm will convert any async queries to synchronous in order to remain consistent. Use asynchronous writes instead. You can read more here: https://realm.io/docs/java/latest/#asynchronous-transactions"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lio/realm/log/RealmLog;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    if-nez p1, :cond_2

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lio/realm/HandlerController;->updateAsyncQueries()V

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object p1, p1, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    invoke-virtual {p1}, Lio/realm/internal/SharedRealm;->refresh()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1}, Lio/realm/HandlerController;->collectAsyncRealmResultsCallbacks(Ljava/util/List;)V

    invoke-direct {p0, p1}, Lio/realm/HandlerController;->collectSyncRealmResultsCallbacks(Ljava/util/List;)V

    invoke-virtual {p0, p1}, Lio/realm/HandlerController;->notifyAllListeners(Ljava/util/List;)V

    :goto_1
    return-void
.end method

.method private threadContainsAsyncQueries()Z
    .locals 4

    iget-object v0, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    xor-int/lit8 v0, v2, 0x1

    return v0
.end method

.method private updateAsyncEmptyRealmObject()V
    .locals 7

    iget-object v0, p0, Lio/realm/HandlerController;->emptyAsyncRealmObject:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    sget-object v2, Lio/realm/Realm;->asyncTaskExecutor:Lio/realm/internal/async/RealmThreadPoolExecutor;

    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask;->newBuilder()Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;

    move-result-object v3

    iget-object v4, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v4}, Lio/realm/BaseRealm;->getConfiguration()Lio/realm/RealmConfiguration;

    move-result-object v4

    invoke-interface {v3, v4}, Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;->realmConfiguration(Lio/realm/RealmConfiguration;)Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/realm/RealmQuery;

    invoke-virtual {v5}, Lio/realm/RealmQuery;->handoverQueryPointer()J

    move-result-wide v5

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/RealmQuery;

    invoke-virtual {v1}, Lio/realm/RealmQuery;->getArgument()Lio/realm/internal/async/ArgumentsHolder;

    move-result-object v1

    invoke-interface {v3, v4, v5, v6, v1}, Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;->addObject(Ljava/lang/ref/WeakReference;JLio/realm/internal/async/ArgumentsHolder;)Lio/realm/internal/async/QueryUpdateTask$Builder$HandlerStep;

    move-result-object v1

    iget-object v3, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v3, v3, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v3, v3, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    sget-object v4, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_OBJECT:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-interface {v1, v3, v4}, Lio/realm/internal/async/QueryUpdateTask$Builder$HandlerStep;->sendToNotifier(Lio/realm/internal/RealmNotifier;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;)Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;

    move-result-object v1

    invoke-interface {v1}, Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;->build()Lio/realm/internal/async/QueryUpdateTask;

    move-result-object v1

    invoke-virtual {v2, v1}, Lio/realm/internal/async/RealmThreadPoolExecutor;->submitQueryUpdate(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private updateAsyncQueries()V
    .locals 7

    iget-object v0, p0, Lio/realm/HandlerController;->updateAsyncQueriesTask:Ljava/util/concurrent/Future;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/realm/HandlerController;->updateAsyncQueriesTask:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/realm/HandlerController;->updateAsyncQueriesTask:Ljava/util/concurrent/Future;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    sget-object v0, Lio/realm/Realm;->asyncTaskExecutor:Lio/realm/internal/async/RealmThreadPoolExecutor;

    invoke-virtual {v0}, Lio/realm/internal/async/RealmThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    iget-object v3, p0, Lio/realm/HandlerController;->updateAsyncQueriesTask:Ljava/util/concurrent/Future;

    invoke-interface {v0, v3}, Ljava/util/concurrent/BlockingQueue;->remove(Ljava/lang/Object;)Z

    const-string v0, "REALM_CHANGED realm: %s cancelling pending COMPLETED_UPDATE_ASYNC_QUERIES updates"

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p0, v3, v1

    invoke-static {v0, v3}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    const-string v0, "REALM_CHANGED realm: %s updating async queries, total: %d"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p0, v3, v1

    iget-object v1, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-static {v0, v3}, Lio/realm/log/RealmLog;->trace(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask;->newBuilder()Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;

    move-result-object v0

    iget-object v1, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v1}, Lio/realm/BaseRealm;->getConfiguration()Lio/realm/RealmConfiguration;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;->realmConfiguration(Lio/realm/RealmConfiguration;)Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/realm/RealmResults;

    if-nez v5, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/RealmQuery;

    invoke-virtual {v1}, Lio/realm/RealmQuery;->handoverQueryPointer()J

    move-result-wide v5

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/RealmQuery;

    invoke-virtual {v1}, Lio/realm/RealmQuery;->getArgument()Lio/realm/internal/async/ArgumentsHolder;

    move-result-object v1

    invoke-interface {v0, v4, v5, v6, v1}, Lio/realm/internal/async/QueryUpdateTask$Builder$UpdateQueryStep;->add(Ljava/lang/ref/WeakReference;JLio/realm/internal/async/ArgumentsHolder;)Lio/realm/internal/async/QueryUpdateTask$Builder$RealmResultsQueryStep;

    move-result-object v1

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v0, v0, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    iget-object v0, v0, Lio/realm/internal/SharedRealm;->realmNotifier:Lio/realm/internal/RealmNotifier;

    sget-object v2, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_UPDATE_ASYNC_QUERIES:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-interface {v1, v0, v2}, Lio/realm/internal/async/QueryUpdateTask$Builder$RealmResultsQueryStep;->sendToNotifier(Lio/realm/internal/RealmNotifier;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;)Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;

    move-result-object v0

    invoke-interface {v0}, Lio/realm/internal/async/QueryUpdateTask$Builder$BuilderStep;->build()Lio/realm/internal/async/QueryUpdateTask;

    move-result-object v0

    sget-object v1, Lio/realm/Realm;->asyncTaskExecutor:Lio/realm/internal/async/RealmThreadPoolExecutor;

    invoke-virtual {v1, v0}, Lio/realm/internal/async/RealmThreadPoolExecutor;->submitQueryUpdate(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lio/realm/HandlerController;->updateAsyncQueriesTask:Ljava/util/concurrent/Future;

    :cond_3
    return-void
.end method


# virtual methods
.method addChangeListener(Lio/realm/RealmChangeListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/realm/RealmChangeListener<",
            "+",
            "Lio/realm/BaseRealm;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method addChangeListenerAsWeakReference(Lio/realm/RealmChangeListener;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/realm/RealmChangeListener<",
            "+",
            "Lio/realm/BaseRealm;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/realm/RealmChangeListener;

    if-nez v4, :cond_2

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/ArrayList;

    iget-object v5, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(I)V

    :cond_1
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    if-ne v4, p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_3
    if-eqz v1, :cond_4

    iget-object v0, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_4
    if-eqz v2, :cond_5

    iget-object v0, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    return-void
.end method

.method addToAsyncRealmObject(Lio/realm/internal/RealmObjectProxy;Lio/realm/RealmQuery;)Ljava/lang/ref/WeakReference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lio/realm/internal/RealmObjectProxy;",
            ">(TE;",
            "Lio/realm/RealmQuery<",
            "+",
            "Lio/realm/RealmModel;",
            ">;)",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/internal/RealmObjectProxy;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lio/realm/HandlerController;->referenceQueueRealmObject:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    iget-object p1, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, v0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method addToAsyncRealmResults(Lio/realm/RealmResults;Lio/realm/RealmQuery;)Ljava/lang/ref/WeakReference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;",
            "Lio/realm/RealmQuery<",
            "+",
            "Lio/realm/RealmModel;",
            ">;)",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lio/realm/HandlerController;->referenceQueueAsyncRealmResults:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    iget-object p1, p0, Lio/realm/HandlerController;->asyncRealmResults:Ljava/util/Map;

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method addToEmptyAsyncRealmObject(Ljava/lang/ref/WeakReference;Lio/realm/RealmQuery;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/internal/RealmObjectProxy;",
            ">;",
            "Lio/realm/RealmQuery<",
            "+",
            "Lio/realm/RealmModel;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->emptyAsyncRealmObject:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method addToRealmObjects(Lio/realm/internal/RealmObjectProxy;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lio/realm/internal/RealmObjectProxy;",
            ">(TE;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_0

    return-void

    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lio/realm/HandlerController;->referenceQueueRealmObject:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    iget-object p1, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v1, Lio/realm/HandlerController;->NO_REALM_QUERY:Ljava/lang/Boolean;

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method addToRealmResults(Lio/realm/RealmResults;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lio/realm/HandlerController;->referenceQueueSyncRealmResults:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    iget-object p1, p0, Lio/realm/HandlerController;->syncRealmResults:Lio/realm/internal/IdentitySet;

    invoke-virtual {p1, v0}, Lio/realm/internal/IdentitySet;->add(Ljava/lang/Object;)V

    return-void
.end method

.method public checkCanBeAutoRefreshed()V
    .locals 2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot set auto-refresh in a Thread without a Looper"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-static {}, Lio/realm/HandlerController;->isIntentServiceThread()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot set auto-refresh in an IntentService thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method

.method public handleAsyncTransactionCompleted(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v0, v0, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lio/realm/HandlerController;->pendingOnSuccessAsyncTransactionCallbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lio/realm/HandlerController;->realmChanged(Z)V

    :cond_1
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 3

    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    iget-object v0, v0, Lio/realm/BaseRealm;->sharedRealm:Lio/realm/internal/SharedRealm;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Error;

    throw p1

    :sswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/realm/internal/async/QueryUpdateTask$Result;

    invoke-direct {p0, p1}, Lio/realm/HandlerController;->completedAsyncRealmObject(Lio/realm/internal/async/QueryUpdateTask$Result;)V

    goto :goto_1

    :sswitch_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/realm/internal/async/QueryUpdateTask$Result;

    invoke-direct {p0, p1}, Lio/realm/HandlerController;->completedAsyncRealmResults(Lio/realm/internal/async/QueryUpdateTask$Result;)V

    goto :goto_1

    :sswitch_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/realm/internal/async/QueryUpdateTask$Result;

    invoke-direct {p0, p1}, Lio/realm/HandlerController;->completedAsyncQueriesUpdate(Lio/realm/internal/async/QueryUpdateTask$Result;)V

    goto :goto_1

    :sswitch_4
    iget p1, p1, Landroid/os/Message;->what:I

    const v0, 0x9de8d6d

    if-ne p1, v0, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lio/realm/HandlerController;->realmChanged(Z)V

    :cond_1
    :goto_1
    return v1

    :sswitch_data_0
    .sparse-switch
        0xe3d1b0 -> :sswitch_4
        0x1709e79 -> :sswitch_3
        0x2547029 -> :sswitch_2
        0x3c50ea2 -> :sswitch_1
        0x6197ecb -> :sswitch_0
        0x9de8d6d -> :sswitch_4
    .end sparse-switch
.end method

.method public isAutoRefreshAvailable()Z
    .locals 1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lio/realm/HandlerController;->isIntentServiceThread()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public isAutoRefreshEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lio/realm/HandlerController;->autoRefresh:Z

    return v0
.end method

.method notifyAllListeners(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/realm/RealmResults<",
            "+",
            "Lio/realm/RealmModel;",
            ">;>;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {v0}, Lio/realm/BaseRealm;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/realm/RealmResults;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/realm/RealmResults;->notifyChangeListeners(Z)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lio/realm/HandlerController;->notifyRealmObjectCallbacks()V

    iget-object p1, p0, Lio/realm/HandlerController;->realm:Lio/realm/BaseRealm;

    invoke-virtual {p1}, Lio/realm/BaseRealm;->isClosed()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lio/realm/HandlerController;->threadContainsAsyncEmptyRealmObject()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lio/realm/HandlerController;->updateAsyncEmptyRealmObject()V

    :cond_1
    invoke-direct {p0}, Lio/realm/HandlerController;->notifyAsyncTransactionCallbacks()V

    invoke-direct {p0}, Lio/realm/HandlerController;->notifyGlobalListeners()V

    return-void
.end method

.method public refreshSynchronousTableViews()V
    .locals 2

    iget-object v0, p0, Lio/realm/HandlerController;->syncRealmResults:Lio/realm/internal/IdentitySet;

    invoke-virtual {v0}, Lio/realm/internal/IdentitySet;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/realm/RealmResults;

    if-nez v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lio/realm/RealmResults;->syncIfNeeded()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method removeAllChangeListeners()V
    .locals 1

    iget-object v0, p0, Lio/realm/HandlerController;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    return-void
.end method

.method removeChangeListener(Lio/realm/RealmChangeListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/realm/RealmChangeListener<",
            "+",
            "Lio/realm/BaseRealm;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->changeListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method removeFromAsyncRealmObject(Ljava/lang/ref/WeakReference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/internal/RealmObjectProxy;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/realm/HandlerController;->realmObjects:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method removeWeakChangeListener(Lio/realm/RealmChangeListener;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/realm/RealmChangeListener<",
            "+",
            "Lio/realm/BaseRealm;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/realm/RealmChangeListener;

    if-eqz v3, :cond_0

    if-ne v3, p1, :cond_2

    :cond_0
    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    iget-object v3, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lio/realm/HandlerController;->weakChangeListeners:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setAutoRefresh(Z)V
    .locals 0

    invoke-virtual {p0}, Lio/realm/HandlerController;->checkCanBeAutoRefreshed()V

    iput-boolean p1, p0, Lio/realm/HandlerController;->autoRefresh:Z

    return-void
.end method

.method threadContainsAsyncEmptyRealmObject()Z
    .locals 4

    iget-object v0, p0, Lio/realm/HandlerController;->emptyAsyncRealmObject:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    xor-int/lit8 v0, v2, 0x1

    return v0
.end method
