.class public Lcom/arcai/netcut/Tools/SimpleLocation$Point;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/Tools/SimpleLocation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Point"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/arcai/netcut/Tools/SimpleLocation$Point;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final latitude:D

.field public final longitude:D


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x2

    new-instance v0, Lcom/arcai/netcut/Tools/SimpleLocation$Point$1;

    const/4 v1, 0x5

    invoke-direct {v0}, Lcom/arcai/netcut/Tools/SimpleLocation$Point$1;-><init>()V

    const/4 v1, 0x0

    sput-object v0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->CREATOR:Landroid/os/Parcelable$Creator;

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public constructor <init>(DD)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->latitude:D

    const/4 v0, 0x2

    iput-wide p3, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->longitude:D

    return-void

    const/4 v0, 0x3
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    const/4 v2, 0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x4

    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->latitude:D

    const/4 v2, 0x7

    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    const/4 v2, 0x1

    iput-wide v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->longitude:D

    nop

    return-void

    const/4 v1, 0x4
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/arcai/netcut/Tools/SimpleLocation$1;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1}, Lcom/arcai/netcut/Tools/SimpleLocation$Point;-><init>(Landroid/os/Parcel;)V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public describeContents()I
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    return v0

    const/4 v0, 0x1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const/4 v3, 0x6

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const-string v1, "("

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->latitude:D

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", "

    const/4 v3, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->longitude:D

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x5

    return-object v0

    const/4 v2, 0x4
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/4 v2, 0x5

    iget-wide v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->latitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    iget-wide v0, p0, Lcom/arcai/netcut/Tools/SimpleLocation$Point;->longitude:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    nop

    return-void

    const/4 v1, 0x7
.end method
