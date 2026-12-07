.class final Lio/realm/internal/Row$1;
.super Ljava/lang/Object;

# interfaces
.implements Lio/realm/internal/Row;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/realm/internal/Row;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# static fields
.field private static final UNLOADED_ROW_MESSAGE:Ljava/lang/String; = "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBinaryByteArray(J)[B
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getBoolean(J)Z
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getColumnCount()J
    .locals 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getColumnIndex(Ljava/lang/String;)J
    .locals 1

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getColumnName(J)Ljava/lang/String;
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getColumnType(J)Lio/realm/RealmFieldType;
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getDate(J)Ljava/util/Date;
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getDouble(J)D
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getFloat(J)F
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getIndex()J
    .locals 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLink(J)J
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getLinkList(J)Lio/realm/internal/LinkView;
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getLong(J)J
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getString(J)Ljava/lang/String;
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getTable()Lio/realm/internal/Table;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public hasColumn(Ljava/lang/String;)Z
    .locals 1

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isAttached()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isNull(J)Z
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isNullLink(J)Z
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public nullifyLink(J)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setBinaryByteArray(J[B)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setBoolean(JZ)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDate(JLjava/util/Date;)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDouble(JD)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setFloat(JF)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setLink(JJ)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setLong(JJ)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setNull(J)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setString(JLjava/lang/String;)V
    .locals 0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can\'t access a row that hasn\'t been loaded or represents \'null\', make sure the instance is loaded and is valid by calling \'RealmObject.isLoaded() && RealmObject.isValid()\'."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
