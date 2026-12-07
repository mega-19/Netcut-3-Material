.class Lio/realm/log/RealmLog$LoggerAdapter;
.super Ljava/lang/Object;

# interfaces
.implements Lio/realm/log/RealmLogger;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/realm/log/RealmLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LoggerAdapter"
.end annotation


# static fields
.field private static final loggerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/realm/log/Logger;",
            "Lio/realm/log/RealmLog$LoggerAdapter;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private logger:Lio/realm/log/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    sput-object v0, Lio/realm/log/RealmLog$LoggerAdapter;->loggerMap:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Lio/realm/log/Logger;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/realm/log/RealmLog$LoggerAdapter;->logger:Lio/realm/log/Logger;

    sget-object v0, Lio/realm/log/RealmLog$LoggerAdapter;->loggerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Logger %s exists in the map!"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    sget-object v0, Lio/realm/log/RealmLog$LoggerAdapter;->loggerMap:Ljava/util/Map;

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static clear()V
    .locals 1

    sget-object v0, Lio/realm/log/RealmLog$LoggerAdapter;->loggerMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method static removeLogger(Lio/realm/log/Logger;)Lio/realm/log/RealmLogger;
    .locals 1

    sget-object v0, Lio/realm/log/RealmLog$LoggerAdapter;->loggerMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lio/realm/log/RealmLogger;

    return-object p0
.end method


# virtual methods
.method public log(ILjava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    const/4 p2, 0x0

    packed-switch p1, :pswitch_data_0

    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Level: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " cannot be logged."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :pswitch_0
    iget-object p1, p0, Lio/realm/log/RealmLog$LoggerAdapter;->logger:Lio/realm/log/Logger;

    new-array p2, p2, [Ljava/lang/Object;

    invoke-interface {p1, p3, p4, p2}, Lio/realm/log/Logger;->fatal(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_1
    iget-object p1, p0, Lio/realm/log/RealmLog$LoggerAdapter;->logger:Lio/realm/log/Logger;

    new-array p2, p2, [Ljava/lang/Object;

    invoke-interface {p1, p3, p4, p2}, Lio/realm/log/Logger;->error(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_2
    iget-object p1, p0, Lio/realm/log/RealmLog$LoggerAdapter;->logger:Lio/realm/log/Logger;

    new-array p2, p2, [Ljava/lang/Object;

    invoke-interface {p1, p3, p4, p2}, Lio/realm/log/Logger;->warn(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_3
    iget-object p1, p0, Lio/realm/log/RealmLog$LoggerAdapter;->logger:Lio/realm/log/Logger;

    new-array p2, p2, [Ljava/lang/Object;

    invoke-interface {p1, p3, p4, p2}, Lio/realm/log/Logger;->info(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_4
    iget-object p1, p0, Lio/realm/log/RealmLog$LoggerAdapter;->logger:Lio/realm/log/Logger;

    new-array p2, p2, [Ljava/lang/Object;

    invoke-interface {p1, p3, p4, p2}, Lio/realm/log/Logger;->debug(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_5
    iget-object p1, p0, Lio/realm/log/RealmLog$LoggerAdapter;->logger:Lio/realm/log/Logger;

    new-array p2, p2, [Ljava/lang/Object;

    invoke-interface {p1, p3, p4, p2}, Lio/realm/log/Logger;->trace(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
