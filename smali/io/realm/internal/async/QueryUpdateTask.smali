.class public Lio/realm/internal/async/QueryUpdateTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/realm/internal/async/QueryUpdateTask$Builder;,
        Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;,
        Lio/realm/internal/async/QueryUpdateTask$Result;,
        Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;
    }
.end annotation


# static fields
.field private static final MODE_UPDATE_REALM_OBJECT:I = 0x1

.field private static final MODE_UPDATE_REALM_RESULTS:I


# instance fields
.field private callerNotifier:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/internal/RealmNotifier;",
            ">;"
        }
    .end annotation
.end field

.field private event:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

.field private realmConfiguration:Lio/realm/RealmConfiguration;

.field private realmObjectEntry:Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

.field private realmResultsEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final updateMode:I


# direct methods
.method private constructor <init>(ILio/realm/RealmConfiguration;Ljava/util/List;Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;Ljava/lang/ref/WeakReference;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lio/realm/RealmConfiguration;",
            "Ljava/util/List<",
            "Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;",
            ">;",
            "Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;",
            "Ljava/lang/ref/WeakReference<",
            "Lio/realm/internal/RealmNotifier;",
            ">;",
            "Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lio/realm/internal/async/QueryUpdateTask;->updateMode:I

    iput-object p2, p0, Lio/realm/internal/async/QueryUpdateTask;->realmConfiguration:Lio/realm/RealmConfiguration;

    iput-object p3, p0, Lio/realm/internal/async/QueryUpdateTask;->realmResultsEntries:Ljava/util/List;

    iput-object p4, p0, Lio/realm/internal/async/QueryUpdateTask;->realmObjectEntry:Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iput-object p5, p0, Lio/realm/internal/async/QueryUpdateTask;->callerNotifier:Ljava/lang/ref/WeakReference;

    iput-object p6, p0, Lio/realm/internal/async/QueryUpdateTask;->event:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    return-void
.end method

.method synthetic constructor <init>(ILio/realm/RealmConfiguration;Ljava/util/List;Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;Ljava/lang/ref/WeakReference;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;Lio/realm/internal/async/QueryUpdateTask$1;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lio/realm/internal/async/QueryUpdateTask;-><init>(ILio/realm/RealmConfiguration;Ljava/util/List;Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;Ljava/lang/ref/WeakReference;Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;)V

    return-void
.end method

.method private isTaskCancelled()Z
    .locals 1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    return v0
.end method

.method public static newBuilder()Lio/realm/internal/async/QueryUpdateTask$Builder$RealmConfigurationStep;
    .locals 2

    new-instance v0, Lio/realm/internal/async/QueryUpdateTask$Builder$Steps;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/realm/internal/async/QueryUpdateTask$Builder$Steps;-><init>(Lio/realm/internal/async/QueryUpdateTask$1;)V

    return-object v0
.end method

.method private prepareQueriesParameters()Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lio/realm/internal/async/QueryUpdateTask;->realmResultsEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [J

    iget-object v2, v0, Lio/realm/internal/async/QueryUpdateTask;->realmResultsEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x6

    filled-new-array {v2, v3}, [I

    move-result-object v2

    const-class v3, J

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[J

    iget-object v3, v0, Lio/realm/internal/async/QueryUpdateTask;->realmResultsEntries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [[J

    iget-object v4, v0, Lio/realm/internal/async/QueryUpdateTask;->realmResultsEntries:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [[Z

    iget-object v5, v0, Lio/realm/internal/async/QueryUpdateTask;->realmResultsEntries:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iget-object v9, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget v9, v9, Lio/realm/internal/async/ArgumentsHolder;->type:I

    const/4 v10, 0x4

    const/4 v11, 0x1

    if-eq v9, v10, :cond_1

    const/4 v12, 0x3

    const/4 v13, 0x2

    const-wide/16 v14, 0x0

    const-wide/16 v16, -0x1

    packed-switch v9, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Query mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget v3, v3, Lio/realm/internal/async/ArgumentsHolder;->type:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " not supported"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    iget-wide v9, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->handoverQueryPointer:J

    aput-wide v9, v1, v7

    aget-object v9, v2, v7

    const-wide/16 v18, 0x2

    aput-wide v18, v9, v6

    aget-object v9, v2, v7

    aput-wide v14, v9, v11

    aget-object v9, v2, v7

    aput-wide v16, v9, v13

    aget-object v9, v2, v7

    aput-wide v16, v9, v12

    iget-object v9, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget-object v9, v9, Lio/realm/internal/async/ArgumentsHolder;->columnIndices:[J

    aput-object v9, v3, v7

    iget-object v8, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget-object v8, v8, Lio/realm/internal/async/ArgumentsHolder;->sortOrders:[Lio/realm/Sort;

    invoke-static {v8}, Lio/realm/internal/TableQuery;->getNativeSortOrderValues([Lio/realm/Sort;)[Z

    move-result-object v8

    aput-object v8, v4, v7

    goto :goto_1

    :pswitch_1
    iget-wide v12, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->handoverQueryPointer:J

    aput-wide v12, v1, v7

    aget-object v9, v2, v7

    const-wide/16 v12, 0x1

    aput-wide v12, v9, v6

    aget-object v9, v2, v7

    aput-wide v14, v9, v11

    aget-object v9, v2, v7

    const/4 v11, 0x2

    aput-wide v16, v9, v11

    aget-object v9, v2, v7

    const/4 v11, 0x3

    aput-wide v16, v9, v11

    aget-object v9, v2, v7

    iget-object v11, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget-wide v12, v11, Lio/realm/internal/async/ArgumentsHolder;->columnIndex:J

    aput-wide v12, v9, v10

    aget-object v9, v2, v7

    const/4 v10, 0x5

    iget-object v8, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget-object v8, v8, Lio/realm/internal/async/ArgumentsHolder;->sortOrder:Lio/realm/Sort;

    invoke-virtual {v8}, Lio/realm/Sort;->getValue()Z

    move-result v8

    if-eqz v8, :cond_0

    const-wide/16 v14, 0x1

    :cond_0
    aput-wide v14, v9, v10

    goto :goto_1

    :pswitch_2
    iget-wide v8, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->handoverQueryPointer:J

    aput-wide v8, v1, v7

    aget-object v8, v2, v7

    aput-wide v14, v8, v6

    aget-object v8, v2, v7

    aput-wide v14, v8, v11

    aget-object v8, v2, v7

    const/4 v9, 0x2

    aput-wide v16, v8, v9

    aget-object v8, v2, v7

    const/4 v9, 0x3

    aput-wide v16, v8, v9

    goto :goto_1

    :cond_1
    iget-wide v9, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->handoverQueryPointer:J

    aput-wide v9, v1, v7

    aget-object v9, v2, v7

    const-wide/16 v12, 0x4

    aput-wide v12, v9, v6

    aget-object v9, v2, v7

    iget-object v8, v8, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget-wide v12, v8, Lio/realm/internal/async/ArgumentsHolder;->columnIndex:J

    aput-wide v12, v9, v11

    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_2
    new-instance v5, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;-><init>(Lio/realm/internal/async/QueryUpdateTask$1;)V

    iput-object v1, v5, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->handoverQueries:[J

    iput-object v3, v5, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->multiSortColumnIndices:[[J

    iput-object v4, v5, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->multiSortOrder:[[Z

    iput-object v2, v5, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->queriesParameters:[[J

    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private swapPointers(Lio/realm/internal/async/QueryUpdateTask$Result;[J)V
    .locals 7

    iget-object v0, p0, Lio/realm/internal/async/QueryUpdateTask;->realmResultsEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iget-object v3, p1, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedTableViews:Ljava/util/IdentityHashMap;

    iget-object v2, v2, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->element:Ljava/lang/ref/WeakReference;

    add-int/lit8 v4, v1, 0x1

    aget-wide v5, p2, v1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v1, v4

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateRealmObjectQuery(Lio/realm/internal/SharedRealm;Lio/realm/internal/async/QueryUpdateTask$Result;)Z
    .locals 2

    invoke-direct {p0}, Lio/realm/internal/async/QueryUpdateTask;->isTaskCancelled()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/realm/internal/async/QueryUpdateTask;->realmObjectEntry:Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iget-object v0, v0, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget v0, v0, Lio/realm/internal/async/ArgumentsHolder;->type:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Query mode "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lio/realm/internal/async/QueryUpdateTask;->realmObjectEntry:Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iget-object v0, v0, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->queryArguments:Lio/realm/internal/async/ArgumentsHolder;

    iget v0, v0, Lio/realm/internal/async/ArgumentsHolder;->type:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " not supported"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    iget-object v0, p0, Lio/realm/internal/async/QueryUpdateTask;->realmObjectEntry:Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iget-wide v0, v0, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->handoverQueryPointer:J

    invoke-static {p1, v0, v1}, Lio/realm/internal/TableQuery;->findWithHandover(Lio/realm/internal/SharedRealm;J)J

    move-result-wide v0

    iget-object p1, p2, Lio/realm/internal/async/QueryUpdateTask$Result;->updatedRow:Ljava/util/IdentityHashMap;

    iget-object p2, p0, Lio/realm/internal/async/QueryUpdateTask;->realmObjectEntry:Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iget-object p2, p2, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->element:Ljava/lang/ref/WeakReference;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_1
    iget-object p1, p0, Lio/realm/internal/async/QueryUpdateTask;->realmObjectEntry:Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;

    iget-wide p1, p1, Lio/realm/internal/async/QueryUpdateTask$Builder$QueryEntry;->handoverQueryPointer:J

    invoke-static {p1, p2}, Lio/realm/internal/TableQuery;->nativeCloseQueryHandover(J)V

    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lio/realm/internal/async/QueryUpdateTask;->realmConfiguration:Lio/realm/RealmConfiguration;

    invoke-static {v2}, Lio/realm/internal/SharedRealm;->getInstance(Lio/realm/RealmConfiguration;)Lio/realm/internal/SharedRealm;

    move-result-object v2
    :try_end_0
    .catch Lio/realm/internal/async/BadVersionException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget v1, p0, Lio/realm/internal/async/QueryUpdateTask;->updateMode:I

    const/4 v3, 0x1

    if-nez v1, :cond_0

    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask$Result;->newRealmResultsResponse()Lio/realm/internal/async/QueryUpdateTask$Result;

    move-result-object v1

    invoke-direct {p0}, Lio/realm/internal/async/QueryUpdateTask;->prepareQueriesParameters()Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;

    move-result-object v4

    iget-object v5, v4, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->handoverQueries:[J

    iget-object v6, v4, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->queriesParameters:[[J

    iget-object v7, v4, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->multiSortColumnIndices:[[J

    iget-object v4, v4, Lio/realm/internal/async/QueryUpdateTask$AlignedQueriesParameters;->multiSortOrder:[[Z

    invoke-static {v2, v5, v6, v7, v4}, Lio/realm/internal/TableQuery;->batchUpdateQueries(Lio/realm/internal/SharedRealm;[J[[J[[J[[Z)[J

    move-result-object v4

    invoke-direct {p0, v1, v4}, Lio/realm/internal/async/QueryUpdateTask;->swapPointers(Lio/realm/internal/async/QueryUpdateTask$Result;[J)V

    invoke-virtual {v2}, Lio/realm/internal/SharedRealm;->getVersionID()Lio/realm/internal/SharedRealm$VersionID;

    move-result-object v4

    iput-object v4, v1, Lio/realm/internal/async/QueryUpdateTask$Result;->versionID:Lio/realm/internal/SharedRealm$VersionID;

    move v4, v3

    goto :goto_0

    :cond_0
    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask$Result;->newRealmObjectResponse()Lio/realm/internal/async/QueryUpdateTask$Result;

    move-result-object v1

    invoke-direct {p0, v2, v1}, Lio/realm/internal/async/QueryUpdateTask;->updateRealmObjectQuery(Lio/realm/internal/SharedRealm;Lio/realm/internal/async/QueryUpdateTask$Result;)Z

    move-result v4

    invoke-virtual {v2}, Lio/realm/internal/SharedRealm;->getVersionID()Lio/realm/internal/SharedRealm$VersionID;

    move-result-object v5

    iput-object v5, v1, Lio/realm/internal/async/QueryUpdateTask$Result;->versionID:Lio/realm/internal/SharedRealm$VersionID;

    :goto_0
    iget-object v5, p0, Lio/realm/internal/async/QueryUpdateTask;->callerNotifier:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/realm/internal/RealmNotifier;

    if-eqz v4, :cond_1

    invoke-direct {p0}, Lio/realm/internal/async/QueryUpdateTask;->isTaskCancelled()Z

    move-result v4

    if-nez v4, :cond_1

    if-eqz v5, :cond_1

    sget-object v4, Lio/realm/internal/async/QueryUpdateTask$1;->$SwitchMap$io$realm$internal$async$QueryUpdateTask$NotifyEvent:[I

    iget-object v6, p0, Lio/realm/internal/async/QueryUpdateTask;->event:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-virtual {v6}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->ordinal()I

    move-result v6

    aget v4, v4, v6

    packed-switch v4, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    goto :goto_1

    :pswitch_0
    invoke-interface {v5, v1}, Lio/realm/internal/RealmNotifier;->completeUpdateAsyncQueries(Lio/realm/internal/async/QueryUpdateTask$Result;)V

    goto :goto_2

    :pswitch_1
    invoke-interface {v5, v1}, Lio/realm/internal/RealmNotifier;->completeAsyncObject(Lio/realm/internal/async/QueryUpdateTask$Result;)V

    goto :goto_2

    :pswitch_2
    invoke-interface {v5, v1}, Lio/realm/internal/RealmNotifier;->completeAsyncResults(Lio/realm/internal/async/QueryUpdateTask$Result;)V

    goto :goto_2

    :goto_1
    const-string v4, "%s is not handled here."

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lio/realm/internal/async/QueryUpdateTask;->event:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    aput-object v5, v3, v0

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Lio/realm/internal/async/BadVersionException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :goto_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lio/realm/internal/SharedRealm;->close()V

    goto :goto_6

    :catchall_0
    move-exception v0

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v1, v2

    goto :goto_3

    :catch_1
    move-object v1, v2

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v2, v1

    goto :goto_7

    :catch_2
    move-exception v0

    :goto_3
    :try_start_2
    invoke-static {v0}, Lio/realm/log/RealmLog;->error(Ljava/lang/Throwable;)V

    iget-object v2, p0, Lio/realm/internal/async/QueryUpdateTask;->callerNotifier:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/realm/internal/RealmNotifier;

    if-eqz v2, :cond_2

    invoke-interface {v2, v0}, Lio/realm/internal/RealmNotifier;->throwBackgroundException(Ljava/lang/Throwable;)V

    :cond_2
    if-eqz v1, :cond_3

    goto :goto_5

    :catch_3
    :goto_4
    const-string v2, "Query update task could not complete due to a BadVersionException. Retry is scheduled by a REALM_CHANGED event."

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v0}, Lio/realm/log/RealmLog;->debug(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_3

    :goto_5
    invoke-virtual {v1}, Lio/realm/internal/SharedRealm;->close()V

    :cond_3
    :goto_6
    return-void

    :goto_7
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lio/realm/internal/SharedRealm;->close()V

    :cond_4
    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
