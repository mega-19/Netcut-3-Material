.class Lcom/arcai/netcut/Tools/LocationManager$LocationListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/Tools/LocationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocationListener"
.end annotation


# instance fields
.field mLastLocation:Landroid/location/Location;

.field mProvider:Ljava/lang/String;

.field mValid:Z

.field final synthetic this$0:Lcom/arcai/netcut/Tools/LocationManager;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/Tools/LocationManager;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    const/4 p1, 0x0

    const/4 v0, 0x4

    iput-boolean p1, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mValid:Z

    const/4 v0, 0x6

    iput-object p2, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mProvider:Ljava/lang/String;

    new-instance p1, Landroid/location/Location;

    iget-object p2, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mProvider:Ljava/lang/String;

    const/4 v0, 0x6

    invoke-direct {p1, p2}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mLastLocation:Landroid/location/Location;

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public current()Landroid/location/Location;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mValid:Z

    const/4 v1, 0x5

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mLastLocation:Landroid/location/Location;

    goto :goto_0

    const/4 v0, 0x6

    :cond_0
    const/4 v0, 0x5

    const/4 v0, 0x0

    :goto_0
    return-object v0

    const/4 v0, 0x4
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 6

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    const-wide/16 v2, 0x0

    const/4 v5, 0x1

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    const/4 v5, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    const/4 v5, 0x6

    return-void

    const/4 v1, 0x2

    :cond_0
    const/4 v5, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    invoke-static {v0}, Lcom/arcai/netcut/Tools/LocationManager;->access$000(Lcom/arcai/netcut/Tools/LocationManager;)Lcom/arcai/netcut/Tools/LocationManager$Listener;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v1, 0x1

    const/4 v5, 0x4

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    invoke-static {v0}, Lcom/arcai/netcut/Tools/LocationManager;->access$100(Lcom/arcai/netcut/Tools/LocationManager;)Z

    move-result v0

    const/4 v5, 0x5

    if-eqz v0, :cond_1

    const-string v0, "gps"

    const/4 v5, 0x4

    iget-object v2, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mProvider:Ljava/lang/String;

    const/4 v5, 0x2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x7

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    invoke-static {v0}, Lcom/arcai/netcut/Tools/LocationManager;->access$000(Lcom/arcai/netcut/Tools/LocationManager;)Lcom/arcai/netcut/Tools/LocationManager$Listener;

    move-result-object v0

    const/4 v5, 0x1

    invoke-interface {v0, v1}, Lcom/arcai/netcut/Tools/LocationManager$Listener;->showGpsOnScreenIndicator(Z)V

    :cond_1
    const/4 v5, 0x3

    iget-boolean v0, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mValid:Z

    const/4 v5, 0x5

    if-nez v0, :cond_2

    const/4 v5, 0x0

    const-string v0, "LocationManager"

    const/4 v5, 0x4

    const-string v2, "Got first location."

    const/4 v5, 0x5

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 v5, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mLastLocation:Landroid/location/Location;

    invoke-virtual {v0, p1}, Landroid/location/Location;->set(Landroid/location/Location;)V

    const/4 v5, 0x6

    iput-boolean v1, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mValid:Z

    const/4 v5, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    invoke-virtual {p1}, Lcom/arcai/netcut/Tools/LocationManager;->OnLocationChanged()V

    nop

    return-void

    const/4 v1, 0x6
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    const/4 p1, 0x0

    const/4 v0, 0x3

    iput-boolean p1, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mValid:Z

    nop

    return-void

    const/4 v0, 0x1
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 1

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    const/4 v0, 0x0

    :pswitch_0
    const/4 v0, 0x7

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->mValid:Z

    iget-object p3, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    invoke-static {p3}, Lcom/arcai/netcut/Tools/LocationManager;->access$000(Lcom/arcai/netcut/Tools/LocationManager;)Lcom/arcai/netcut/Tools/LocationManager$Listener;

    move-result-object p3

    const/4 v0, 0x7

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    const/4 v0, 0x4

    invoke-static {p3}, Lcom/arcai/netcut/Tools/LocationManager;->access$100(Lcom/arcai/netcut/Tools/LocationManager;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 v0, 0x3

    const-string p3, "gps"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x6

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/Tools/LocationManager$LocationListener;->this$0:Lcom/arcai/netcut/Tools/LocationManager;

    const/4 v0, 0x7

    invoke-static {p1}, Lcom/arcai/netcut/Tools/LocationManager;->access$000(Lcom/arcai/netcut/Tools/LocationManager;)Lcom/arcai/netcut/Tools/LocationManager$Listener;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, p2}, Lcom/arcai/netcut/Tools/LocationManager$Listener;->showGpsOnScreenIndicator(Z)V

    :cond_0
    :goto_0
    const/4 v0, 0x5

    return-void

    const/4 v0, 0x0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
