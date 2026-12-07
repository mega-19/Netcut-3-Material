.class Lcom/arcai/netcut/Tools/SimpleLocation$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/Tools/SimpleLocation;->createLocationListener()Landroid/location/LocationListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/Tools/SimpleLocation;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/Tools/SimpleLocation;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation$1;->this$0:Lcom/arcai/netcut/Tools/SimpleLocation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$1;->this$0:Lcom/arcai/netcut/Tools/SimpleLocation;

    invoke-static {v0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation;->access$102(Lcom/arcai/netcut/Tools/SimpleLocation;Landroid/location/Location;)Landroid/location/Location;

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$1;->this$0:Lcom/arcai/netcut/Tools/SimpleLocation;

    invoke-static {v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->access$200(Lcom/arcai/netcut/Tools/SimpleLocation;)V

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$1;->this$0:Lcom/arcai/netcut/Tools/SimpleLocation;

    invoke-static {v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->access$300(Lcom/arcai/netcut/Tools/SimpleLocation;)Lcom/arcai/netcut/Tools/SimpleLocation$Listener;

    move-result-object v0

    const/4 v1, 0x5

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$1;->this$0:Lcom/arcai/netcut/Tools/SimpleLocation;

    invoke-static {v0}, Lcom/arcai/netcut/Tools/SimpleLocation;->access$300(Lcom/arcai/netcut/Tools/SimpleLocation;)Lcom/arcai/netcut/Tools/SimpleLocation$Listener;

    move-result-object v0

    const/4 v1, 0x5

    invoke-interface {v0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation$Listener;->onPositionChanged(Landroid/location/Location;)V

    :cond_0
    nop

    return-void

    const/4 v0, 0x4
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    return-void

    const/4 v0, 0x0
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x5
.end method
