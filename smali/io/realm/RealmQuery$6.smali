.class synthetic Lio/realm/RealmQuery$6;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/realm/RealmQuery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$realm$RealmFieldType:[I

.field static final synthetic $SwitchMap$io$realm$internal$async$QueryUpdateTask$NotifyEvent:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    invoke-static {}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->values()[Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$internal$async$QueryUpdateTask$NotifyEvent:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$internal$async$QueryUpdateTask$NotifyEvent:[I

    sget-object v2, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_RESULTS:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-virtual {v2}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$internal$async$QueryUpdateTask$NotifyEvent:[I

    sget-object v3, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_OBJECT:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-virtual {v3}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$internal$async$QueryUpdateTask$NotifyEvent:[I

    sget-object v4, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->THROW_BACKGROUND_EXCEPTION:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-virtual {v4}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    invoke-static {}, Lio/realm/RealmFieldType;->values()[Lio/realm/RealmFieldType;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$RealmFieldType:[I

    :try_start_3
    sget-object v3, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$RealmFieldType:[I

    sget-object v4, Lio/realm/RealmFieldType;->INTEGER:Lio/realm/RealmFieldType;

    invoke-virtual {v4}, Lio/realm/RealmFieldType;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$RealmFieldType:[I

    sget-object v3, Lio/realm/RealmFieldType;->FLOAT:Lio/realm/RealmFieldType;

    invoke-virtual {v3}, Lio/realm/RealmFieldType;->ordinal()I

    move-result v3

    aput v1, v0, v3
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lio/realm/RealmQuery$6;->$SwitchMap$io$realm$RealmFieldType:[I

    sget-object v1, Lio/realm/RealmFieldType;->DOUBLE:Lio/realm/RealmFieldType;

    invoke-virtual {v1}, Lio/realm/RealmFieldType;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method
