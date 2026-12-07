.class public Lcom/arcai/netcut/Tools/SimpleLocation;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/Tools/SimpleLocation$Listener;,
        Lcom/arcai/netcut/Tools/SimpleLocation$Point;
    }
.end annotation


# static fields
.field public static final INTERVAL_DEFAULT:J = 0x927c0L

.field private static final KILOMETER_TO_METER:F = 1000.0f

.field private static final LATITUDE_TO_KILOMETER:F = 111.133f

.field private static final LONGITUDE_TO_KILOMETER_AT_ZERO_LATITUDE:F = 111.32f

.field private static final PROVIDER_COARSE:Ljava/lang/String; = "network"

.field private static final PROVIDER_FINE:Ljava/lang/String; = "gps"

.field private static final PROVIDER_FINE_PASSIVE:Ljava/lang/String; = "passive"

.field private static final SQUARE_ROOT_TWO:D

.field private static mCachedPosition:Landroid/location/Location;

.field private static final mRandom:Ljava/util/Random;


# instance fields
.field private mBlurRadius:I

.field private final mInterval:J

.field private mListener:Lcom/arcai/netcut/Tools/SimpleLocation$Listener;

.field private mLocationListener:Landroid/location/LocationListener;

.field private final mLocationManager:Landroid/location/LocationManager;

.field private final mPassive:Z

.field private mPosition:Landroid/location/Location;

.field private final mRequireFine:Z

.field private final mRequireNewLocation:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x7

    new-instance v0, Ljava/util/Random;

    const/4 v2, 0x1

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/4 v2, 0x6

    sput-object v0, Lcom/arcai/netcut/Tools/SimpleLocation;->mRandom:Ljava/util/Random;

    const/4 v2, 0x6

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    const/4 v2, 0x6

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const/4 v2, 0x2

    sput-wide v0, Lcom/arcai/netcut/Tools/SimpleLocation;->SQUARE_ROOT_TWO:D

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;-><init>(Landroid/content/Context;Z)V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;-><init>(Landroid/content/Context;ZZ)V

    return-void

    const/4 v1, 0x7
.end method

.method public constructor <init>(Landroid/content/Context;ZZ)V
    .locals 7

    const/4 v6, 0x5

    const-wide/32 v4, 0x927c0

    move-object v0, p0

    move-object v1, p1

    move-object v1, p1

    const/4 v6, 0x5

    move v2, p2

    move v3, p3

    move v3, p3

    const/4 v6, 0x3

    invoke-direct/range {v0 .. v5}, Lcom/arcai/netcut/Tools/SimpleLocation;-><init>(Landroid/content/Context;ZZJ)V

    nop

    return-void

    const/4 v3, 0x5
.end method

.method public constructor <init>(Landroid/content/Context;ZZJ)V
    .locals 8

    const/4 v7, 0x7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v1, p1

    const/4 v7, 0x3

    move v2, p2

    move v2, p2

    move v3, p3

    move v3, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/arcai/netcut/Tools/SimpleLocation;-><init>(Landroid/content/Context;ZZJZ)V

    nop

    return-void

    const/4 v0, 0x7
.end method

.method public constructor <init>(Landroid/content/Context;ZZJZ)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v1, 0x7

    const-string v0, "location"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationManager:Landroid/location/LocationManager;

    const/4 v1, 0x5

    iput-boolean p2, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mRequireFine:Z

    const/4 v1, 0x2

    iput-boolean p3, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPassive:Z

    iput-wide p4, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mInterval:J

    iput-boolean p6, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mRequireNewLocation:Z

    const/4 v1, 0x1

    iget-boolean p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mRequireNewLocation:Z

    const/4 v1, 0x2

    if-nez p1, :cond_0

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->getCachedPosition()Landroid/location/Location;

    move-result-object p1

    const/4 v1, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v1, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->cachePosition()V

    :cond_0
    nop

    return-void

    const/4 v0, 0x4
.end method

.method static synthetic access$102(Lcom/arcai/netcut/Tools/SimpleLocation;Landroid/location/Location;)Landroid/location/Location;
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iput-object p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    return-object p1

    const/4 v0, 0x6
.end method

.method static synthetic access$200(Lcom/arcai/netcut/Tools/SimpleLocation;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->cachePosition()V

    nop

    return-void

    const/4 v0, 0x6
.end method

.method static synthetic access$300(Lcom/arcai/netcut/Tools/SimpleLocation;)Lcom/arcai/netcut/Tools/SimpleLocation$Listener;
    .locals 1

    const/4 v0, 0x1

    iget-object p0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mListener:Lcom/arcai/netcut/Tools/SimpleLocation$Listener;

    const/4 v0, 0x5

    return-object p0

    const/4 v0, 0x7
.end method

.method private blurWithRadius(Landroid/location/Location;)Landroid/location/Location;
    .locals 10

    iget v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mBlurRadius:I

    if-gtz v0, :cond_0

    return-object p1

    const/4 v4, 0x4

    :cond_0
    const/4 v9, 0x2

    new-instance v0, Landroid/location/Location;

    invoke-direct {v0, p1}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    iget p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mBlurRadius:I

    invoke-static {p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->calculateRandomOffset(I)I

    move-result p1

    const/4 v9, 0x3

    int-to-double v1, p1

    const/4 v9, 0x6

    sget-wide v3, Lcom/arcai/netcut/Tools/SimpleLocation;->SQUARE_ROOT_TWO:D

    const/4 v9, 0x1

    div-double/2addr v1, v3

    const/4 v9, 0x3

    iget p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mBlurRadius:I

    invoke-static {p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->calculateRandomOffset(I)I

    move-result p1

    const/4 v9, 0x2

    int-to-double v3, p1

    sget-wide v5, Lcom/arcai/netcut/Tools/SimpleLocation;->SQUARE_ROOT_TWO:D

    div-double/2addr v3, v5

    const/4 v9, 0x1

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v7

    const/4 v9, 0x7

    invoke-static {v1, v2, v7, v8}, Lcom/arcai/netcut/Tools/SimpleLocation;->meterToLongitude(DD)D

    move-result-wide v1

    const/4 v9, 0x1

    add-double/2addr v5, v1

    const/4 v9, 0x1

    invoke-virtual {v0, v5, v6}, Landroid/location/Location;->setLongitude(D)V

    const/4 v9, 0x6

    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v3, v4}, Lcom/arcai/netcut/Tools/SimpleLocation;->meterToLatitude(D)D

    move-result-wide v3

    const/4 v9, 0x5

    add-double/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Landroid/location/Location;->setLatitude(D)V

    return-object v0

    const/4 v0, 0x5
.end method

.method private cachePosition()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    sput-object v0, Lcom/arcai/netcut/Tools/SimpleLocation;->mCachedPosition:Landroid/location/Location;

    :cond_0
    nop

    return-void

    const/4 v0, 0x7
.end method

.method public static calculateDistance(DDDD)D
    .locals 10

    const/4 v0, 0x5

    const/4 v0, 0x3

    new-array v0, v0, [F

    move-wide v1, p0

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object v9, v0

    invoke-static/range {v1 .. v9}, Landroid/location/Location;->distanceBetween(DDDD[F)V

    const/4 v1, 0x0

    const/4 v1, 0x0

    aget v0, v0, v1

    float-to-double v0, v0

    return-wide v0

    const/4 v5, 0x0
.end method

.method public static calculateDistance(Lcom/arcai/netcut/Tools/SimpleLocation$Point;Lcom/arcai/netcut/Tools/SimpleLocation$Point;)D
    .locals 9

    iget-wide v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->latitude:D

    const/4 v8, 0x4

    iget-wide v2, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->longitude:D

    const/4 v8, 0x2

    iget-wide v4, p1, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->latitude:D

    const/4 v8, 0x6

    iget-wide v6, p1, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->longitude:D

    const/4 v8, 0x4

    invoke-static/range {v0 .. v7}, Lcom/arcai/netcut/Tools/SimpleLocation;->calculateDistance(DDDD)D

    move-result-wide p0

    return-wide p0

    const/4 v1, 0x6
.end method

.method private static calculateRandomOffset(I)I
    .locals 3

    sget-object v0, Lcom/arcai/netcut/Tools/SimpleLocation;->mRandom:Ljava/util/Random;

    add-int/lit8 v1, p0, 0x1

    const/4 v2, 0x7

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    const/4 v2, 0x7

    sub-int/2addr v0, p0

    const/4 v2, 0x6

    return v0

    const/4 v2, 0x4
.end method

.method private createLocationListener()Landroid/location/LocationListener;
    .locals 2

    const/4 v1, 0x6

    new-instance v0, Lcom/arcai/netcut/Tools/SimpleLocation$1;

    invoke-direct {v0, p0}, Lcom/arcai/netcut/Tools/SimpleLocation$1;-><init>(Lcom/arcai/netcut/Tools/SimpleLocation;)V

    const/4 v1, 0x4

    return-object v0

    const/4 v0, 0x0
.end method

.method private getCachedPosition()Landroid/location/Location;
    .locals 3

    const/4 v2, 0x0

    sget-object v0, Lcom/arcai/netcut/Tools/SimpleLocation;->mCachedPosition:Landroid/location/Location;

    const/4 v2, 0x3

    if-eqz v0, :cond_0

    const/4 v2, 0x2

    sget-object v0, Lcom/arcai/netcut/Tools/SimpleLocation;->mCachedPosition:Landroid/location/Location;

    return-object v0

    const/4 v1, 0x4

    :cond_0
    :try_start_0
    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationManager:Landroid/location/LocationManager;

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->getProviderName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x7

    return-object v0

    const/4 v2, 0x4

    :catch_0
    const/4 v2, 0x1

    const/4 v0, 0x0

    return-object v0

    const/4 v2, 0x6
.end method

.method private getProviderName()Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mRequireFine:Z

    invoke-direct {p0, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->getProviderName(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    const/4 v0, 0x2
.end method

.method private getProviderName(Z)Ljava/lang/String;
    .locals 2

    const/4 v1, 0x7

    if-eqz p1, :cond_1

    const/4 v1, 0x6

    iget-boolean p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPassive:Z

    const/4 v1, 0x5

    if-eqz p1, :cond_0

    const-string p1, "passive"

    const/4 v1, 0x1

    return-object p1

    const/4 v0, 0x5

    :cond_0
    const-string p1, "gps"

    return-object p1

    const/4 v0, 0x3

    :cond_1
    const-string p1, "network"

    invoke-direct {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->hasLocationEnabled(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x3

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPassive:Z

    if-eqz p1, :cond_2

    const/4 v1, 0x7

    new-instance p1, Ljava/lang/RuntimeException;

    const/4 v1, 0x2

    const-string v0, "There is no passive provider for the coarse location"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw p1

    :cond_2
    const-string p1, "network"

    return-object p1

    const/4 v1, 0x7

    :cond_3
    const/4 v1, 0x6

    const-string p1, "gps"

    const/4 v1, 0x3

    invoke-direct {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->hasLocationEnabled(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x4

    if-nez p1, :cond_5

    const-string p1, "passive"

    invoke-direct {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->hasLocationEnabled(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x5

    if-eqz p1, :cond_4

    goto :goto_0

    const/4 v1, 0x7

    :cond_4
    const/4 v1, 0x5

    const-string p1, "network"

    const/4 v1, 0x2

    return-object p1

    const/4 v1, 0x2

    :cond_5
    :goto_0
    const/4 v1, 0x7

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->getProviderName(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    const/4 v0, 0x3
.end method

.method private hasLocationEnabled(Ljava/lang/String;)Z
    .locals 2

    :try_start_0
    const/4 v1, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationManager:Landroid/location/LocationManager;

    const/4 v1, 0x6

    invoke-virtual {v0, p1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    const/4 v1, 0x0

    :catch_0
    const/4 p1, 0x0

    const/4 v1, 0x7

    return p1

    const/4 v1, 0x2
.end method

.method public static kilometerToLatitude(D)D
    .locals 3

    const/4 v2, 0x1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1}, Lcom/arcai/netcut/Tools/SimpleLocation;->latitudeToKilometer(D)D

    move-result-wide v0

    const/4 v2, 0x1

    div-double/2addr p0, v0

    const/4 v2, 0x0

    return-wide p0

    const/4 v1, 0x0
.end method

.method public static kilometerToLongitude(DD)D
    .locals 3

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x1

    invoke-static {v0, v1, p2, p3}, Lcom/arcai/netcut/Tools/SimpleLocation;->longitudeToKilometer(DD)D

    move-result-wide p2

    const/4 v2, 0x2

    div-double/2addr p0, p2

    return-wide p0

    const/4 v0, 0x1
.end method

.method public static latitudeToKilometer(D)D
    .locals 3

    const/4 v2, 0x2

    const-wide v0, 0x405bc88320000000L    # 111.13300323486328

    const-wide v0, 0x405bc88320000000L    # 111.13300323486328

    mul-double/2addr p0, v0

    return-wide p0

    const/4 v1, 0x5
.end method

.method public static latitudeToMeter(D)D
    .locals 3

    invoke-static {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->latitudeToKilometer(D)D

    move-result-wide p0

    const/4 v2, 0x4

    const-wide v0, 0x408f400000000000L    # 1000.0

    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr p0, v0

    return-wide p0

    const/4 v1, 0x3
.end method

.method public static longitudeToKilometer(DD)D
    .locals 3

    const-wide v0, 0x405bd47ae0000000L    # 111.31999969482422

    const/4 v2, 0x3

    mul-double/2addr p0, v0

    const/4 v2, 0x3

    invoke-static {p2, p3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p2

    const/4 v2, 0x4

    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide p2

    const/4 v2, 0x4

    mul-double/2addr p0, p2

    return-wide p0

    const/4 v1, 0x1
.end method

.method public static longitudeToMeter(DD)D
    .locals 1

    invoke-static {p0, p1, p2, p3}, Lcom/arcai/netcut/Tools/SimpleLocation;->longitudeToKilometer(DD)D

    move-result-wide p0

    const-wide p2, 0x408f400000000000L    # 1000.0

    const/4 v0, 0x7

    mul-double/2addr p0, p2

    const/4 v0, 0x0

    return-wide p0

    const/4 v0, 0x3
.end method

.method public static meterToLatitude(D)D
    .locals 3

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x0

    invoke-static {v0, v1}, Lcom/arcai/netcut/Tools/SimpleLocation;->latitudeToMeter(D)D

    move-result-wide v0

    const/4 v2, 0x4

    div-double/2addr p0, v0

    return-wide p0

    const/4 v0, 0x2
.end method

.method public static meterToLongitude(DD)D
    .locals 3

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x7

    invoke-static {v0, v1, p2, p3}, Lcom/arcai/netcut/Tools/SimpleLocation;->longitudeToMeter(DD)D

    move-result-wide p2

    const/4 v2, 0x7

    div-double/2addr p0, p2

    return-wide p0

    const/4 v0, 0x7
.end method

.method public static openSettings(Landroid/content/Context;)V
    .locals 3

    const/4 v2, 0x4

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.LOCATION_SOURCE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    const/4 v2, 0x2
.end method


# virtual methods
.method public beginUpdates()V
    .locals 8

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationListener:Landroid/location/LocationListener;

    const/4 v7, 0x3

    if-eqz v0, :cond_0

    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->endUpdates()V

    :cond_0
    iget-boolean v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mRequireNewLocation:Z

    const/4 v7, 0x0

    if-nez v0, :cond_1

    const/4 v7, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->getCachedPosition()Landroid/location/Location;

    move-result-object v0

    const/4 v7, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mListener:Lcom/arcai/netcut/Tools/SimpleLocation$Listener;

    const/4 v7, 0x4

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v7, 0x7

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mListener:Lcom/arcai/netcut/Tools/SimpleLocation$Listener;

    const/4 v7, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v7, 0x0

    invoke-interface {v0, v1}, Lcom/arcai/netcut/Tools/SimpleLocation$Listener;->onPositionChanged(Landroid/location/Location;)V

    :cond_1
    const/4 v7, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->createLocationListener()Landroid/location/LocationListener;

    move-result-object v0

    iput-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationListener:Landroid/location/LocationListener;

    iget-object v1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationManager:Landroid/location/LocationManager;

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->getProviderName()Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mInterval:J

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationListener:Landroid/location/LocationListener;

    const/4 v7, 0x7

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    return-void

    const/4 v2, 0x3
.end method

.method public endUpdates()V
    .locals 3

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationListener:Landroid/location/LocationListener;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationManager:Landroid/location/LocationManager;

    const/4 v2, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationListener:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    const/4 v0, 0x2

    const/4 v0, 0x0

    const/4 v2, 0x2

    iput-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mLocationListener:Landroid/location/LocationListener;

    :cond_0
    return-void

    const/4 v0, 0x1
.end method

.method public getAltitude()D
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    if-nez v0, :cond_0

    const/4 v2, 0x0

    const-wide/16 v0, 0x0

    return-wide v0

    const/4 v1, 0x1

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v2, 0x7

    invoke-virtual {v0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v0

    const/4 v2, 0x1

    return-wide v0

    const/4 v1, 0x1
.end method

.method public getLatitude()D
    .locals 3

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v2, 0x6

    if-nez v0, :cond_0

    const/4 v2, 0x3

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    return-wide v0

    const/4 v2, 0x4

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v2, 0x1

    invoke-direct {p0, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->blurWithRadius(Landroid/location/Location;)Landroid/location/Location;

    move-result-object v0

    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    const/4 v2, 0x1

    return-wide v0

    const/4 v0, 0x1
.end method

.method public getLocation()Landroid/location/Location;
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    return-object v0

    const/4 v0, 0x2
.end method

.method public getLongitude()D
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    if-nez v0, :cond_0

    const/4 v2, 0x5

    const-wide/16 v0, 0x0

    const/4 v2, 0x5

    return-wide v0

    const/4 v1, 0x7

    :cond_0
    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v2, 0x1

    invoke-direct {p0, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->blurWithRadius(Landroid/location/Location;)Landroid/location/Location;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    const/4 v2, 0x0

    return-wide v0

    const/4 v2, 0x4
.end method

.method public getPosition()Lcom/arcai/netcut/Tools/SimpleLocation$Point;
    .locals 7

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v6, 0x6

    if-nez v0, :cond_0

    const/4 v6, 0x0

    const/4 v0, 0x0

    const/4 v6, 0x4

    return-object v0

    const/4 v1, 0x1

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    invoke-direct {p0, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->blurWithRadius(Landroid/location/Location;)Landroid/location/Location;

    move-result-object v0

    new-instance v1, Lcom/arcai/netcut/Tools/SimpleLocation$Point;

    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    const/4 v6, 0x7

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/arcai/netcut/Tools/SimpleLocation$Point;-><init>(DD)V

    const/4 v6, 0x1

    return-object v1

    const/4 v4, 0x2
.end method

.method public getSpeed()F
    .locals 2

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    const/4 v1, 0x6

    if-nez v0, :cond_0

    const/4 v0, 0x1

    const/4 v0, 0x0

    return v0

    const/4 v0, 0x0

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mPosition:Landroid/location/Location;

    invoke-virtual {v0}, Landroid/location/Location;->getSpeed()F

    move-result v0

    const/4 v1, 0x2

    return v0

    const/4 v0, 0x1
.end method

.method public hasLocationEnabled()Z
    .locals 2

    const/4 v1, 0x5

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/SimpleLocation;->getProviderName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->hasLocationEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0

    const/4 v1, 0x4
.end method

.method public setBlurRadius(I)V
    .locals 1

    iput p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mBlurRadius:I

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x0
.end method

.method public setListener(Lcom/arcai/netcut/Tools/SimpleLocation$Listener;)V
    .locals 1

    const/4 v0, 0x3

    iput-object p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation;->mListener:Lcom/arcai/netcut/Tools/SimpleLocation$Listener;

    nop

    return-void

    const/4 v0, 0x1
.end method
