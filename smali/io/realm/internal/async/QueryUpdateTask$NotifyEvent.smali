.class public final enum Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/realm/internal/async/QueryUpdateTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NotifyEvent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

.field public static final enum COMPLETE_ASYNC_OBJECT:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

.field public static final enum COMPLETE_ASYNC_RESULTS:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

.field public static final enum COMPLETE_UPDATE_ASYNC_QUERIES:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

.field public static final enum THROW_BACKGROUND_EXCEPTION:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    const-string v1, "COMPLETE_ASYNC_RESULTS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_RESULTS:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    new-instance v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    const-string v1, "COMPLETE_ASYNC_OBJECT"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_OBJECT:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    new-instance v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    const-string v1, "COMPLETE_UPDATE_ASYNC_QUERIES"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_UPDATE_ASYNC_QUERIES:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    new-instance v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    const-string v1, "THROW_BACKGROUND_EXCEPTION"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->THROW_BACKGROUND_EXCEPTION:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    const/4 v0, 0x4

    new-array v0, v0, [Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    sget-object v1, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_RESULTS:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    aput-object v1, v0, v2

    sget-object v1, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_ASYNC_OBJECT:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    aput-object v1, v0, v3

    sget-object v1, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->COMPLETE_UPDATE_ASYNC_QUERIES:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    aput-object v1, v0, v4

    sget-object v1, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->THROW_BACKGROUND_EXCEPTION:Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    aput-object v1, v0, v5

    sput-object v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->$VALUES:[Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;
    .locals 1

    const-class v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    return-object p0
.end method

.method public static values()[Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;
    .locals 1

    sget-object v0, Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->$VALUES:[Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    invoke-virtual {v0}, [Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/realm/internal/async/QueryUpdateTask$NotifyEvent;

    return-object v0
.end method
