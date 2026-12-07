.class public final enum Lio/realm/internal/TableOrView$PivotType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/realm/internal/TableOrView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PivotType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/realm/internal/TableOrView$PivotType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/realm/internal/TableOrView$PivotType;

.field public static final enum AVG:Lio/realm/internal/TableOrView$PivotType;

.field public static final enum COUNT:Lio/realm/internal/TableOrView$PivotType;

.field public static final enum MAX:Lio/realm/internal/TableOrView$PivotType;

.field public static final enum MIN:Lio/realm/internal/TableOrView$PivotType;

.field public static final enum SUM:Lio/realm/internal/TableOrView$PivotType;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lio/realm/internal/TableOrView$PivotType;

    const-string v1, "COUNT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lio/realm/internal/TableOrView$PivotType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/realm/internal/TableOrView$PivotType;->COUNT:Lio/realm/internal/TableOrView$PivotType;

    new-instance v0, Lio/realm/internal/TableOrView$PivotType;

    const-string v1, "SUM"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lio/realm/internal/TableOrView$PivotType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/realm/internal/TableOrView$PivotType;->SUM:Lio/realm/internal/TableOrView$PivotType;

    new-instance v0, Lio/realm/internal/TableOrView$PivotType;

    const-string v1, "AVG"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v4}, Lio/realm/internal/TableOrView$PivotType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/realm/internal/TableOrView$PivotType;->AVG:Lio/realm/internal/TableOrView$PivotType;

    new-instance v0, Lio/realm/internal/TableOrView$PivotType;

    const-string v1, "MIN"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v5}, Lio/realm/internal/TableOrView$PivotType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/realm/internal/TableOrView$PivotType;->MIN:Lio/realm/internal/TableOrView$PivotType;

    new-instance v0, Lio/realm/internal/TableOrView$PivotType;

    const-string v1, "MAX"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6, v6}, Lio/realm/internal/TableOrView$PivotType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/realm/internal/TableOrView$PivotType;->MAX:Lio/realm/internal/TableOrView$PivotType;

    const/4 v0, 0x5

    new-array v0, v0, [Lio/realm/internal/TableOrView$PivotType;

    sget-object v1, Lio/realm/internal/TableOrView$PivotType;->COUNT:Lio/realm/internal/TableOrView$PivotType;

    aput-object v1, v0, v2

    sget-object v1, Lio/realm/internal/TableOrView$PivotType;->SUM:Lio/realm/internal/TableOrView$PivotType;

    aput-object v1, v0, v3

    sget-object v1, Lio/realm/internal/TableOrView$PivotType;->AVG:Lio/realm/internal/TableOrView$PivotType;

    aput-object v1, v0, v4

    sget-object v1, Lio/realm/internal/TableOrView$PivotType;->MIN:Lio/realm/internal/TableOrView$PivotType;

    aput-object v1, v0, v5

    sget-object v1, Lio/realm/internal/TableOrView$PivotType;->MAX:Lio/realm/internal/TableOrView$PivotType;

    aput-object v1, v0, v6

    sput-object v0, Lio/realm/internal/TableOrView$PivotType;->$VALUES:[Lio/realm/internal/TableOrView$PivotType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lio/realm/internal/TableOrView$PivotType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/realm/internal/TableOrView$PivotType;
    .locals 1

    const-class v0, Lio/realm/internal/TableOrView$PivotType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/realm/internal/TableOrView$PivotType;

    return-object p0
.end method

.method public static values()[Lio/realm/internal/TableOrView$PivotType;
    .locals 1

    sget-object v0, Lio/realm/internal/TableOrView$PivotType;->$VALUES:[Lio/realm/internal/TableOrView$PivotType;

    invoke-virtual {v0}, [Lio/realm/internal/TableOrView$PivotType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/realm/internal/TableOrView$PivotType;

    return-object v0
.end method
