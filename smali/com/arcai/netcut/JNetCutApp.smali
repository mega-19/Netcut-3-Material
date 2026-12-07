.class public Lcom/arcai/netcut/JNetCutApp;
.super Landroid/app/Application;


# instance fields
.field private netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

.field private netCutDriver2:Lcom/arcai/netcut/JNetCutDriver2;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    const/4 v1, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver2:Lcom/arcai/netcut/JNetCutDriver2;

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    invoke-static {p0}, Lcom/arcai/netcut/MdSettings;->applyNightMode(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/arcai/netcut/MdStaleCleanup;->run(Landroid/content/Context;)V

    return-void
.end method


.method public getDriver()Lcom/arcai/netcut/JNetCutDriver;
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x6

    return-object v0

    const/4 v1, 0x5
.end method

.method public getDriver2()Lcom/arcai/netcut/JNetCutDriver2;
    .locals 2

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver2:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v1, 0x1

    return-object v0

    const/4 v0, 0x5
.end method

.method public initDriver(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 3

    :try_start_0
    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x2

    invoke-direct {v0}, Lcom/arcai/netcut/JNetCutDriver;-><init>()V

    const/4 v2, 0x7

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x4

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver;->init(Lcom/arcai/netcut/UI/MainActivity2;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x6

    goto :goto_0

    const/4 v1, 0x1

    :catch_0
    move-exception p1

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v2, 0x0

    const-string v1, "NetCutPhone"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver;->errorLogging(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_0
    nop

    return-void

    const/4 v0, 0x0
.end method

.method public initDriver2(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver2:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x7

    if-nez v0, :cond_0

    const/4 v2, 0x7

    new-instance v0, Lcom/arcai/netcut/JNetCutDriver2;

    invoke-direct {v0}, Lcom/arcai/netcut/JNetCutDriver2;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver2:Lcom/arcai/netcut/JNetCutDriver2;

    :cond_0
    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver2:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x4

    invoke-virtual {v0, p1}, Lcom/arcai/netcut/JNetCutDriver2;->init(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    const/4 v2, 0x5

    :catch_0
    move-exception p1

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutApp;->netCutDriver2:Lcom/arcai/netcut/JNetCutDriver2;

    const-string v1, "NetCutPhone"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, p1}, Lcom/arcai/netcut/JNetCutDriver2;->errorLogging(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_0
    nop

    return-void

    const/4 v1, 0x6
.end method
