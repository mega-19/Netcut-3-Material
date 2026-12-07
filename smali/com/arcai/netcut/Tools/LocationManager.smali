.class public Lcom/arcai/netcut/Tools/LocationManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/Tools/LocationManager$LocationListener;,
        Lcom/arcai/netcut/Tools/LocationManager$Listener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "LocationManager"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mListener:Lcom/arcai/netcut/Tools/LocationManager$Listener;

.field mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

.field private mLocationManager:Landroid/location/LocationManager;

.field private mRecordLocation:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/Tools/LocationManager$Listener;)V
    .locals 4

    const/4 v3, 0x6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v3, 0x0

    const/4 v0, 0x2

    const/4 v3, 0x0

    new-array v0, v0, [Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    new-instance v1, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    const/4 v3, 0x3

    const-string v2, "gps"

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2}, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;-><init>(Lcom/arcai/netcut/Tools/LocationManager;Ljava/lang/String;)V

    const/4 v2, 0x4

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    const-string v2, "network"

    invoke-direct {v1, p0, v2}, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;-><init>(Lcom/arcai/netcut/Tools/LocationManager;Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    const/4 v3, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/Tools/LocationManager;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/Tools/LocationManager;->mListener:Lcom/arcai/netcut/Tools/LocationManager$Listener;

    const/4 v3, 0x3

    return-void

    const/4 v0, 0x6
.end method

.method static synthetic access$000(Lcom/arcai/netcut/Tools/LocationManager;)Lcom/arcai/netcut/Tools/LocationManager$Listener;
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mListener:Lcom/arcai/netcut/Tools/LocationManager$Listener;

    return-object p0

    const/4 v0, 0x5
.end method

.method static synthetic access$100(Lcom/arcai/netcut/Tools/LocationManager;)Z
    .locals 1

    iget-boolean p0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mRecordLocation:Z

    return p0

    const/4 v0, 0x0
.end method

.method private startReceivingLocationUpdates()V
    .locals 10

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationManager:Landroid/location/LocationManager;

    const/4 v9, 0x3

    if-nez v0, :cond_0

    const/4 v9, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mContext:Landroid/content/Context;

    const/4 v9, 0x3

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v9, 0x2

    check-cast v0, Landroid/location/LocationManager;

    const/4 v9, 0x3

    iput-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationManager:Landroid/location/LocationManager;

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationManager:Landroid/location/LocationManager;

    const/4 v9, 0x2

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v1, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationManager:Landroid/location/LocationManager;

    const/4 v9, 0x4

    const-string v2, "network"

    const/4 v9, 0x1

    const-wide/16 v3, 0x3e8

    const/4 v9, 0x4

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    const/4 v6, 0x1

    const/4 v9, 0x5

    aget-object v6, v0, v6

    const/4 v9, 0x6

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v9, 0x1

    goto :goto_0

    const/4 v8, 0x7

    :catch_0
    move-exception v0

    const/4 v9, 0x2

    const-string v1, "LocationManager"

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v9, 0x2

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "provider does not exist "

    const/4 v9, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x6

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x3

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    const/4 v5, 0x5

    :catch_1
    move-exception v0

    const/4 v9, 0x6

    const-string v1, "LocationManager"

    const-string v2, "fail to request location update, ignore"

    const/4 v9, 0x3

    invoke-static {v1, v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    :try_start_1
    const/4 v9, 0x6

    iget-object v3, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationManager:Landroid/location/LocationManager;

    const-string v4, "gps"

    const-wide/16 v5, 0x3e8

    const-wide/16 v5, 0x3e8

    const/4 v7, 0x1

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    const/4 v9, 0x0

    const/4 v1, 0x0

    const/4 v9, 0x7

    aget-object v8, v0, v1

    invoke-virtual/range {v3 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    const/4 v9, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mListener:Lcom/arcai/netcut/Tools/LocationManager$Listener;

    if-eqz v0, :cond_1

    const/4 v9, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mListener:Lcom/arcai/netcut/Tools/LocationManager$Listener;

    const/4 v9, 0x7

    invoke-interface {v0, v1}, Lcom/arcai/netcut/Tools/LocationManager$Listener;->showGpsOnScreenIndicator(Z)V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    const/4 v5, 0x7

    :catch_2
    move-exception v0

    const/4 v9, 0x5

    const-string v1, "LocationManager"

    const/4 v9, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v9, 0x6

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "provider does not exist "

    const/4 v9, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x4

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x7

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x1

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    const/4 v9, 0x5

    :catch_3
    move-exception v0

    const/4 v9, 0x5

    const-string v1, "LocationManager"

    const/4 v9, 0x5

    const-string v2, "fail to request location update, ignore"

    const/4 v9, 0x4

    invoke-static {v1, v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    const/4 v9, 0x5

    const-string v0, "LocationManager"

    const/4 v9, 0x5

    const-string v1, "startReceivingLocationUpdates"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    nop

    return-void

    const/4 v8, 0x0
.end method

.method private stopReceivingLocationUpdates()V
    .locals 5

    const/4 v4, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationManager:Landroid/location/LocationManager;

    if-eqz v0, :cond_1

    const/4 v4, 0x1

    const/4 v0, 0x0

    :goto_0
    const/4 v4, 0x7

    iget-object v1, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    const/4 v4, 0x7

    array-length v1, v1

    if-ge v0, v1, :cond_0

    :try_start_0
    const/4 v4, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationManager:Landroid/location/LocationManager;

    iget-object v2, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    const/4 v1, 0x3

    :catch_0
    move-exception v1

    const/4 v4, 0x6

    const-string v2, "LocationManager"

    const/4 v4, 0x1

    const-string v3, "fail to remove location listners, ignore"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    const/4 v4, 0x5

    add-int/lit8 v0, v0, 0x1

    const/4 v4, 0x0

    goto :goto_0

    const/4 v3, 0x2

    :cond_0
    const/4 v4, 0x2

    const-string v0, "LocationManager"

    const/4 v4, 0x5

    const-string v1, "stopReceivingLocationUpdates"

    const/4 v4, 0x5

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mListener:Lcom/arcai/netcut/Tools/LocationManager$Listener;

    if-eqz v0, :cond_2

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mListener:Lcom/arcai/netcut/Tools/LocationManager$Listener;

    const/4 v4, 0x4

    invoke-interface {v0}, Lcom/arcai/netcut/Tools/LocationManager$Listener;->hideGpsOnScreenIndicator()V

    :cond_2
    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public OnLocationChanged()V
    .locals 1

    nop

    return-void

    const/4 v0, 0x2
.end method

.method public getCurrentLocation()Landroid/location/Location;
    .locals 4

    const/4 v3, 0x5

    iget-boolean v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mRecordLocation:Z

    const/4 v1, 0x0

    const/4 v3, 0x6

    if-nez v0, :cond_0

    return-object v1

    const/4 v2, 0x1

    :cond_0
    const/4 v3, 0x0

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    array-length v2, v2

    const/4 v3, 0x3

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/arcai/netcut/Tools/LocationManager;->mLocationListeners:[Lcom/arcai/netcut/Tools/LocationManager$LocationListener;

    const/4 v3, 0x3

    aget-object v2, v2, v0

    const/4 v3, 0x2

    invoke-virtual {v2}, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->current()Landroid/location/Location;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    return-object v2

    const/4 v2, 0x4

    :cond_1
    const/4 v3, 0x3

    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x1

    goto :goto_0

    const/4 v1, 0x1

    :cond_2
    const-string v0, "LocationManager"

    const/4 v3, 0x7

    const-string v2, "No location received yet."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    return-object v1

    const/4 v0, 0x3
.end method

.method public recordLocation(Z)V
    .locals 2

    const/4 v1, 0x2

    iget-boolean v0, p0, Lcom/arcai/netcut/Tools/LocationManager;->mRecordLocation:Z

    if-eq v0, p1, :cond_1

    iput-boolean p1, p0, Lcom/arcai/netcut/Tools/LocationManager;->mRecordLocation:Z

    const/4 v1, 0x5

    if-eqz p1, :cond_0

    const/4 v1, 0x3

    invoke-direct {p0}, Lcom/arcai/netcut/Tools/LocationManager;->startReceivingLocationUpdates()V

    const/4 v1, 0x0

    goto :goto_0

    const/4 v1, 0x3

    :cond_0
    invoke-direct {p0}, Lcom/arcai/netcut/Tools/LocationManager;->stopReceivingLocationUpdates()V

    :cond_1
    :goto_0
    nop

    return-void

    const/4 v1, 0x6
.end method
