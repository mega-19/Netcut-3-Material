.class public Lio/realm/internal/TableView;
.super Ljava/lang/Object;

# interfaces
.implements Lio/realm/internal/TableOrView;
.implements Lio/realm/internal/NativeObject;


# static fields
.field private static final nativeFinalizerPtr:J


# instance fields
.field private final context:Lio/realm/internal/Context;

.field protected nativePtr:J

.field protected final parent:Lio/realm/internal/Table;

.field private final query:Lio/realm/internal/TableQuery;

.field private version:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    invoke-static {}, Lio/realm/internal/TableView;->nativeGetFinalizerPtr()J

    move-result-wide v0

    sput-wide v0, Lio/realm/internal/TableView;->nativeFinalizerPtr:J

    return-void
.end method

.method protected constructor <init>(Lio/realm/internal/Context;Lio/realm/internal/Table;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iput-object p2, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    iput-wide p3, p0, Lio/realm/internal/TableView;->nativePtr:J

    const/4 p2, 0x0

    iput-object p2, p0, Lio/realm/internal/TableView;->query:Lio/realm/internal/TableQuery;

    invoke-virtual {p1, p0}, Lio/realm/internal/Context;->addReference(Lio/realm/internal/NativeObject;)V

    return-void
.end method

.method protected constructor <init>(Lio/realm/internal/Context;Lio/realm/internal/Table;JLio/realm/internal/TableQuery;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iput-object p2, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    iput-wide p3, p0, Lio/realm/internal/TableView;->nativePtr:J

    iput-object p5, p0, Lio/realm/internal/TableView;->query:Lio/realm/internal/TableQuery;

    invoke-virtual {p1, p0}, Lio/realm/internal/Context;->addReference(Lio/realm/internal/NativeObject;)V

    return-void
.end method

.method private native createNativeTableView(Lio/realm/internal/Table;J)J
.end method

.method private native nativeAverageDouble(JJ)D
.end method

.method private native nativeAverageFloat(JJ)D
.end method

.method private native nativeAverageInt(JJ)D
.end method

.method private native nativeClear(J)V
.end method

.method private native nativeDistinct(JJ)V
.end method

.method private native nativeDistinctMulti(J[J)V
.end method

.method private native nativeFindAllBool(JJZ)J
.end method

.method private native nativeFindAllDate(JJJ)J
.end method

.method private native nativeFindAllDouble(JJD)J
.end method

.method private native nativeFindAllFloat(JJF)J
.end method

.method private native nativeFindAllInt(JJJ)J
.end method

.method private native nativeFindAllString(JJLjava/lang/String;)J
.end method

.method private native nativeFindBySourceNdx(JJ)J
.end method

.method private native nativeFindFirstBool(JJZ)J
.end method

.method private native nativeFindFirstDate(JJJ)J
.end method

.method private native nativeFindFirstDouble(JJD)J
.end method

.method private native nativeFindFirstFloat(JJF)J
.end method

.method private native nativeFindFirstInt(JJJ)J
.end method

.method private native nativeFindFirstString(JJLjava/lang/String;)J
.end method

.method private native nativeGetBoolean(JJJ)Z
.end method

.method private native nativeGetByteArray(JJJ)[B
.end method

.method private native nativeGetColumnCount(J)J
.end method

.method private native nativeGetColumnIndex(JLjava/lang/String;)J
.end method

.method private native nativeGetColumnName(JJ)Ljava/lang/String;
.end method

.method private native nativeGetColumnType(JJ)I
.end method

.method private native nativeGetDouble(JJJ)D
.end method

.method private static native nativeGetFinalizerPtr()J
.end method

.method private native nativeGetFloat(JJJ)F
.end method

.method private native nativeGetLink(JJJ)J
.end method

.method private native nativeGetLong(JJJ)J
.end method

.method private native nativeGetSourceRowIndex(JJ)J
.end method

.method private native nativeGetString(JJJ)Ljava/lang/String;
.end method

.method private native nativeGetTimestamp(JJJ)J
.end method

.method private native nativeIsNull(JJJ)Z
.end method

.method private native nativeIsNullLink(JJJ)Z
.end method

.method private native nativeMaximumDouble(JJ)Ljava/lang/Double;
.end method

.method private native nativeMaximumFloat(JJ)Ljava/lang/Float;
.end method

.method private native nativeMaximumInt(JJ)Ljava/lang/Long;
.end method

.method private native nativeMaximumTimestamp(JJ)Ljava/lang/Long;
.end method

.method private native nativeMinimumDouble(JJ)Ljava/lang/Double;
.end method

.method private native nativeMinimumFloat(JJ)Ljava/lang/Float;
.end method

.method private native nativeMinimumInt(JJ)Ljava/lang/Long;
.end method

.method private native nativeMinimumTimestamp(JJ)Ljava/lang/Long;
.end method

.method private native nativeNullifyLink(JJJ)V
.end method

.method private native nativePivot(JJJIJ)V
.end method

.method private native nativeRemoveRow(JJ)V
.end method

.method private native nativeSetBoolean(JJJZ)V
.end method

.method private native nativeSetByteArray(JJJ[B)V
.end method

.method private native nativeSetDouble(JJJD)V
.end method

.method private native nativeSetFloat(JJJF)V
.end method

.method private native nativeSetLink(JJJJ)V
.end method

.method private native nativeSetLong(JJJJ)V
.end method

.method private native nativeSetString(JJJLjava/lang/String;)V
.end method

.method private native nativeSetTimestampValue(JJJJ)V
.end method

.method private native nativeSize(J)J
.end method

.method private native nativeSort(JJZ)V
.end method

.method private native nativeSortMulti(J[J[Z)V
.end method

.method private native nativeSumDouble(JJ)D
.end method

.method private native nativeSumFloat(JJ)D
.end method

.method private native nativeSumInt(JJ)J
.end method

.method private native nativeSync(J)J
.end method

.method private native nativeSyncIfNeeded(J)J
.end method

.method private native nativeToJson(J)Ljava/lang/String;
.end method

.method private native nativeWhere(J)J
.end method

.method private throwImmutable()V
    .locals 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Realm data can only be changed inside a write transaction."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public averageDouble(J)D
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeAverageDouble(JJ)D

    move-result-wide p1

    return-wide p1
.end method

.method public averageFloat(J)D
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeAverageFloat(JJ)D

    move-result-wide p1

    return-wide p1
.end method

.method public averageLong(J)D
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeAverageInt(JJ)D

    move-result-wide p1

    return-wide p1
.end method

.method public clear()V
    .locals 2

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lio/realm/internal/TableView;->nativeClear(J)V

    return-void
.end method

.method public count(JLjava/lang/String;)J
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not implemented yet."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public distinct(J)V
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeDistinct(JJ)V

    return-void
.end method

.method public distinct(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v1, v2, v0}, Lio/realm/internal/TableView;->nativeDistinctMulti(J[J)V

    return-void
.end method

.method public findAllBoolean(JZ)Lio/realm/internal/TableView;
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeFindAllBool(JJZ)J

    move-result-wide p1

    new-instance p3, Lio/realm/internal/TableView;

    iget-object v0, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iget-object v1, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-direct {p3, v0, v1, p1, p2}, Lio/realm/internal/TableView;-><init>(Lio/realm/internal/Context;Lio/realm/internal/Table;J)V

    return-object p3
.end method

.method public findAllDouble(JD)Lio/realm/internal/TableView;
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeFindAllDouble(JJD)J

    move-result-wide p1

    new-instance p3, Lio/realm/internal/TableView;

    iget-object p4, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-direct {p3, p4, v0, p1, p2}, Lio/realm/internal/TableView;-><init>(Lio/realm/internal/Context;Lio/realm/internal/Table;J)V

    return-object p3
.end method

.method public findAllFloat(JF)Lio/realm/internal/TableView;
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeFindAllFloat(JJF)J

    move-result-wide p1

    new-instance p3, Lio/realm/internal/TableView;

    iget-object v0, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iget-object v1, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-direct {p3, v0, v1, p1, p2}, Lio/realm/internal/TableView;-><init>(Lio/realm/internal/Context;Lio/realm/internal/Table;J)V

    return-object p3
.end method

.method public findAllLong(JJ)Lio/realm/internal/TableView;
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeFindAllInt(JJJ)J

    move-result-wide p1

    new-instance p3, Lio/realm/internal/TableView;

    iget-object p4, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-direct {p3, p4, v0, p1, p2}, Lio/realm/internal/TableView;-><init>(Lio/realm/internal/Context;Lio/realm/internal/Table;J)V

    return-object p3
.end method

.method public findAllString(JLjava/lang/String;)Lio/realm/internal/TableView;
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeFindAllString(JJLjava/lang/String;)J

    move-result-wide p1

    new-instance p3, Lio/realm/internal/TableView;

    iget-object v0, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iget-object v1, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-direct {p3, v0, v1, p1, p2}, Lio/realm/internal/TableView;-><init>(Lio/realm/internal/Context;Lio/realm/internal/Table;J)V

    return-object p3
.end method

.method public findFirstBoolean(JZ)J
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeFindFirstBool(JJZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public findFirstDate(JLjava/util/Date;)J
    .locals 0

    const-wide/16 p1, -0x1

    return-wide p1
.end method

.method public findFirstDouble(JD)J
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeFindFirstDouble(JJD)J

    move-result-wide p1

    return-wide p1
.end method

.method public findFirstFloat(JF)J
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeFindFirstFloat(JJF)J

    move-result-wide p1

    return-wide p1
.end method

.method public findFirstLong(JJ)J
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeFindFirstInt(JJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public findFirstString(JLjava/lang/String;)J
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeFindFirstString(JJLjava/lang/String;)J

    move-result-wide p1

    return-wide p1
.end method

.method public getBinaryByteArray(JJ)[B
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeGetByteArray(JJJ)[B

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(JJ)Z
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeGetBoolean(JJJ)Z

    move-result p1

    return p1
.end method

.method public getColumnCount()J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lio/realm/internal/TableView;->nativeGetColumnCount(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getColumnIndex(Ljava/lang/String;)J
    .locals 2

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Column name can not be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1}, Lio/realm/internal/TableView;->nativeGetColumnIndex(JLjava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getColumnName(J)Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeGetColumnName(JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getColumnType(J)Lio/realm/RealmFieldType;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeGetColumnType(JJ)I

    move-result p1

    invoke-static {p1}, Lio/realm/RealmFieldType;->fromNativeValue(I)Lio/realm/RealmFieldType;

    move-result-object p1

    return-object p1
.end method

.method public getDate(JJ)Ljava/util/Date;
    .locals 8

    new-instance v0, Ljava/util/Date;

    iget-wide v2, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v1, p0

    move-wide v4, p1

    move-wide v6, p3

    invoke-direct/range {v1 .. v7}, Lio/realm/internal/TableView;->nativeGetTimestamp(JJJ)J

    move-result-wide p1

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getDouble(JJ)D
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeGetDouble(JJJ)D

    move-result-wide p1

    return-wide p1
.end method

.method public getFloat(JJ)F
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeGetFloat(JJJ)F

    move-result p1

    return p1
.end method

.method public getLink(JJ)J
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeGetLink(JJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public getLong(JJ)J
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeGetLong(JJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public getNativeFinalizerPtr()J
    .locals 2

    sget-wide v0, Lio/realm/internal/TableView;->nativeFinalizerPtr:J

    return-wide v0
.end method

.method public getNativePtr()J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    return-wide v0
.end method

.method public getSourceRowIndex(J)J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeGetSourceRowIndex(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public getString(JJ)Ljava/lang/String;
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeGetString(JJJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTable()Lio/realm/internal/Table;
    .locals 1

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    return-object v0
.end method

.method public getVersion()J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->version:J

    return-wide v0
.end method

.method public isEmpty()Z
    .locals 5

    invoke-virtual {p0}, Lio/realm/internal/TableView;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isNull(JJ)Z
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeIsNull(JJJ)Z

    move-result p1

    return p1
.end method

.method public isNullLink(JJ)Z
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeIsNullLink(JJJ)Z

    move-result p1

    return p1
.end method

.method public lowerBoundLong(JJ)J
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not implemented yet"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public maximumDate(J)Ljava/util/Date;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMaximumTimestamp(JJ)Ljava/lang/Long;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance p2, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p2, v0, v1}, Ljava/util/Date;-><init>(J)V

    return-object p2
.end method

.method public maximumDouble(J)Ljava/lang/Double;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMaximumDouble(JJ)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public maximumFloat(J)Ljava/lang/Float;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMaximumFloat(JJ)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public maximumLong(J)Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMaximumInt(JJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public minimumDate(J)Ljava/util/Date;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMinimumTimestamp(JJ)Ljava/lang/Long;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance p2, Ljava/util/Date;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p2, v0, v1}, Ljava/util/Date;-><init>(J)V

    return-object p2
.end method

.method public minimumDouble(J)Ljava/lang/Double;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMinimumDouble(JJ)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public minimumFloat(J)Ljava/lang/Float;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMinimumFloat(JJ)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public minimumLong(J)Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeMinimumInt(JJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public nullifyLink(JJ)V
    .locals 7

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v6}, Lio/realm/internal/TableView;->nativeNullifyLink(JJJ)V

    return-void
.end method

.method public pivot(JJLio/realm/internal/TableOrView$PivotType;)Lio/realm/internal/Table;
    .locals 12

    move-object v10, p0

    invoke-virtual {v10, p1, p2}, Lio/realm/internal/TableView;->getColumnType(J)Lio/realm/RealmFieldType;

    move-result-object v0

    sget-object v1, Lio/realm/RealmFieldType;->STRING:Lio/realm/RealmFieldType;

    invoke-virtual {v0, v1}, Lio/realm/RealmFieldType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Group by column must be of type String"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    move-wide v5, p3

    invoke-virtual {v10, v5, v6}, Lio/realm/internal/TableView;->getColumnType(J)Lio/realm/RealmFieldType;

    move-result-object v0

    sget-object v1, Lio/realm/RealmFieldType;->INTEGER:Lio/realm/RealmFieldType;

    invoke-virtual {v0, v1}, Lio/realm/RealmFieldType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Aggregation column must be of type Int"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v11, Lio/realm/internal/Table;

    invoke-direct {v11}, Lio/realm/internal/Table;-><init>()V

    iget-wide v1, v10, Lio/realm/internal/TableView;->nativePtr:J

    move-object/from16 v0, p5

    iget v7, v0, Lio/realm/internal/TableOrView$PivotType;->value:I

    iget-wide v8, v11, Lio/realm/internal/Table;->nativePtr:J

    move-object v0, v10

    move-wide v3, p1

    invoke-direct/range {v0 .. v9}, Lio/realm/internal/TableView;->nativePivot(JJJIJ)V

    return-object v11
.end method

.method public remove(J)V
    .locals 2

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeRemoveRow(JJ)V

    return-void
.end method

.method public removeFirst()V
    .locals 4

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    invoke-virtual {p0}, Lio/realm/internal/TableView;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    const-wide/16 v2, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lio/realm/internal/TableView;->nativeRemoveRow(JJ)V

    :cond_1
    return-void
.end method

.method public removeLast()V
    .locals 8

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    invoke-virtual {p0}, Lio/realm/internal/TableView;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-virtual {p0}, Lio/realm/internal/TableView;->size()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    sub-long v6, v2, v4

    invoke-direct {p0, v0, v1, v6, v7}, Lio/realm/internal/TableView;->nativeRemoveRow(JJ)V

    :cond_1
    return-void
.end method

.method public setBinaryByteArray(JJ[BZ)V
    .locals 8

    iget-object p6, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {p6}, Lio/realm/internal/Table;->isImmutable()Z

    move-result p6

    if-eqz p6, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lio/realm/internal/TableView;->nativeSetByteArray(JJJ[B)V

    return-void
.end method

.method public setBoolean(JJZZ)V
    .locals 8

    iget-object p6, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {p6}, Lio/realm/internal/Table;->isImmutable()Z

    move-result p6

    if-eqz p6, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    move v7, p5

    invoke-direct/range {v0 .. v7}, Lio/realm/internal/TableView;->nativeSetBoolean(JJJZ)V

    return-void
.end method

.method public setDate(JJLjava/util/Date;Z)V
    .locals 9

    iget-object p6, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {p6}, Lio/realm/internal/Table;->isImmutable()Z

    move-result p6

    if-eqz p6, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-virtual {p5}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v0 .. v8}, Lio/realm/internal/TableView;->nativeSetTimestampValue(JJJJ)V

    return-void
.end method

.method public setDouble(JJDZ)V
    .locals 10

    move-object v9, p0

    iget-object v0, v9, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {v9}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, v9, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, v9

    move-wide v3, p1

    move-wide v5, p3

    move-wide v7, p5

    invoke-direct/range {v0 .. v8}, Lio/realm/internal/TableView;->nativeSetDouble(JJJD)V

    return-void
.end method

.method public setFloat(JJFZ)V
    .locals 8

    iget-object p6, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {p6}, Lio/realm/internal/Table;->isImmutable()Z

    move-result p6

    if-eqz p6, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    move v7, p5

    invoke-direct/range {v0 .. v7}, Lio/realm/internal/TableView;->nativeSetFloat(JJJF)V

    return-void
.end method

.method public setLink(JJJZ)V
    .locals 10

    move-object v9, p0

    iget-object v0, v9, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {v9}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, v9, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, v9

    move-wide v3, p1

    move-wide v5, p3

    move-wide v7, p5

    invoke-direct/range {v0 .. v8}, Lio/realm/internal/TableView;->nativeSetLink(JJJJ)V

    return-void
.end method

.method public setLong(JJJZ)V
    .locals 10

    move-object v9, p0

    iget-object v0, v9, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {v9}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, v9, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, v9

    move-wide v3, p1

    move-wide v5, p3

    move-wide v7, p5

    invoke-direct/range {v0 .. v8}, Lio/realm/internal/TableView;->nativeSetLong(JJJJ)V

    return-void
.end method

.method public setNull(JJZ)V
    .locals 7

    iget-object v0, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {v0}, Lio/realm/internal/Table;->isImmutable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    invoke-virtual {p0}, Lio/realm/internal/TableView;->getTable()Lio/realm/internal/Table;

    move-result-object v1

    invoke-virtual {p0, p3, p4}, Lio/realm/internal/TableView;->getSourceRowIndex(J)J

    move-result-wide v4

    move-wide v2, p1

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lio/realm/internal/Table;->setNull(JJZ)V

    return-void
.end method

.method public setString(JJLjava/lang/String;Z)V
    .locals 8

    iget-object p6, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    invoke-virtual {p6}, Lio/realm/internal/Table;->isImmutable()Z

    move-result p6

    if-eqz p6, :cond_0

    invoke-direct {p0}, Lio/realm/internal/TableView;->throwImmutable()V

    :cond_0
    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    move-object v0, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lio/realm/internal/TableView;->nativeSetString(JJJLjava/lang/String;)V

    return-void
.end method

.method public size()J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lio/realm/internal/TableView;->nativeSize(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public sort(J)V
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    const/4 v5, 0x1

    move-object v0, p0

    move-wide v3, p1

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeSort(JJZ)V

    return-void
.end method

.method public sort(JLio/realm/Sort;)V
    .locals 6

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-virtual {p3}, Lio/realm/Sort;->getValue()Z

    move-result v5

    move-object v0, p0

    move-wide v3, p1

    invoke-direct/range {v0 .. v5}, Lio/realm/internal/TableView;->nativeSort(JJZ)V

    return-void
.end method

.method public sort(Ljava/util/List;[Lio/realm/Sort;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;[",
            "Lio/realm/Sort;",
            ")V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [J

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lio/realm/internal/TableQuery;->getNativeSortOrderValues([Lio/realm/Sort;)[Z

    move-result-object p1

    iget-wide v1, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v1, v2, v0, p1}, Lio/realm/internal/TableView;->nativeSortMulti(J[J[Z)V

    return-void
.end method

.method public sourceRowIndex(J)J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeFindBySourceNdx(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public sumDouble(J)D
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeSumDouble(JJ)D

    move-result-wide p1

    return-wide p1
.end method

.method public sumFloat(J)D
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeSumFloat(JJ)D

    move-result-wide p1

    return-wide p1
.end method

.method public sumLong(J)J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1, p1, p2}, Lio/realm/internal/TableView;->nativeSumInt(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public syncIfNeeded()J
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lio/realm/internal/TableView;->nativeSyncIfNeeded(J)J

    move-result-wide v0

    iput-wide v0, p0, Lio/realm/internal/TableView;->version:J

    iget-wide v0, p0, Lio/realm/internal/TableView;->version:J

    return-wide v0
.end method

.method public toJson()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lio/realm/internal/TableView;->nativeToJson(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    invoke-virtual {p0}, Lio/realm/internal/TableView;->getColumnCount()J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The TableView contains "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " columns: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    :goto_0
    int-to-long v4, v3

    cmp-long v6, v4, v0

    if-gez v6, :cond_1

    if-eqz v3, :cond_0

    const-string v6, ", "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {p0, v4, v5}, Lio/realm/internal/TableView;->getColumnName(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const-string v0, "."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " And "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/realm/internal/TableView;->size()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " rows."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public upperBoundLong(JJ)J
    .locals 0

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not implemented yet"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public where()Lio/realm/internal/TableQuery;
    .locals 8

    iget-wide v0, p0, Lio/realm/internal/TableView;->nativePtr:J

    invoke-direct {p0, v0, v1}, Lio/realm/internal/TableView;->nativeWhere(J)J

    move-result-wide v5

    new-instance v0, Lio/realm/internal/TableQuery;

    iget-object v3, p0, Lio/realm/internal/TableView;->context:Lio/realm/internal/Context;

    iget-object v4, p0, Lio/realm/internal/TableView;->parent:Lio/realm/internal/Table;

    move-object v2, v0

    move-object v7, p0

    invoke-direct/range {v2 .. v7}, Lio/realm/internal/TableQuery;-><init>(Lio/realm/internal/Context;Lio/realm/internal/Table;JLio/realm/internal/TableOrView;)V

    return-object v0
.end method
