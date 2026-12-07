.class public final Lcom/google/android/gms/internal/zzdzp;
.super Ljava/lang/Object;


# static fields
.field public static final zzmjc:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjd:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmje:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjf:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjg:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjh:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmji:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjj:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjk:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjl:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjm:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjn:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjo:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static zzmjp:Lcom/google/android/gms/internal/zzcaq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/zzcaq<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const-string v0, "crash:enabled"

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;Ljava/lang/Boolean;)Lcom/google/android/gms/internal/zzcas;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjc:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:gateway_url"

    const-string v1, "https://mobilecrashreporting.googleapis.com/v1/crashes:batchCreate?key="

    new-instance v3, Lcom/google/android/gms/internal/zzcav;

    invoke-direct {v3, v2, v0, v1}, Lcom/google/android/gms/internal/zzcav;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcom/google/android/gms/internal/zzdzp;->zzmjd:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:log_buffer_capacity"

    const/16 v1, 0x64

    invoke-static {v2, v0, v1}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmje:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:log_buffer_max_total_size"

    const v3, 0x8000

    invoke-static {v2, v0, v3}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjf:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:crash_backlog_capacity"

    const/4 v3, 0x5

    invoke-static {v2, v0, v3}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjg:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:crash_backlog_max_age"

    const-wide/32 v4, 0x240c8400

    invoke-static {v2, v0, v4, v5}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;J)Lcom/google/android/gms/internal/zzcau;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjh:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:starting_backoff"

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x1

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    invoke-static {v2, v0, v4, v5}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;J)Lcom/google/android/gms/internal/zzcau;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmji:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:backoff_limit"

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x3c

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    invoke-static {v2, v0, v4, v5}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;J)Lcom/google/android/gms/internal/zzcau;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjj:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:retry_num_attempts"

    const/16 v4, 0xc

    invoke-static {v2, v0, v4}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjk:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:batch_size"

    invoke-static {v2, v0, v3}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjl:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:batch_throttle"

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x5

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    invoke-static {v2, v0, v3, v4}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;J)Lcom/google/android/gms/internal/zzcau;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjm:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:frame_depth"

    const/16 v3, 0x3c

    invoke-static {v2, v0, v3}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjn:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:receiver_delay"

    invoke-static {v2, v0, v1}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjo:Lcom/google/android/gms/internal/zzcaq;

    const-string v0, "crash:thread_idle_timeout"

    const/16 v1, 0xa

    invoke-static {v2, v0, v1}, Lcom/google/android/gms/internal/zzcaq;->zzb(ILjava/lang/String;I)Lcom/google/android/gms/internal/zzcat;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/zzdzp;->zzmjp:Lcom/google/android/gms/internal/zzcaq;

    return-void
.end method

.method public static final initialize(Landroid/content/Context;)V
    .locals 1

    invoke-static {}, Lcom/google/android/gms/internal/zzcbb;->zzarb()Lcom/google/android/gms/internal/zzcaw;

    invoke-static {}, Lcom/google/android/gms/internal/zzcbb;->zzarc()Lcom/google/android/gms/internal/zzcax;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/zzcax;->initialize(Landroid/content/Context;)V

    return-void
.end method
