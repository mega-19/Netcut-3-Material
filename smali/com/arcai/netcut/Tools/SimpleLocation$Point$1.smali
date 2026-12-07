.class final Lcom/arcai/netcut/Tools/SimpleLocation$Point$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/Tools/SimpleLocation$Point;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/arcai/netcut/Tools/SimpleLocation$Point;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/arcai/netcut/Tools/SimpleLocation$Point;
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;

    const/4 v1, 0x5

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/arcai/netcut/Tools/SimpleLocation$Point;-><init>(Landroid/os/Parcel;Lcom/arcai/netcut/Tools/SimpleLocation$1;)V

    const/4 v2, 0x2

    return-object v0

    const/4 v2, 0x2
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation$Point$1;->createFromParcel(Landroid/os/Parcel;)Lcom/arcai/netcut/Tools/SimpleLocation$Point;

    move-result-object p1

    const/4 v0, 0x2

    return-object p1

    const/4 v0, 0x7
.end method

.method public newArray(I)[Lcom/arcai/netcut/Tools/SimpleLocation$Point;
    .locals 1

    const/4 v0, 0x7

    new-array p1, p1, [Lcom/arcai/netcut/Tools/SimpleLocation$Point;

    return-object p1

    const/4 v0, 0x2
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation$Point$1;->newArray(I)[Lcom/arcai/netcut/Tools/SimpleLocation$Point;

    move-result-object p1

    const/4 v0, 0x7

    return-object p1

    const/4 v0, 0x5
.end method
