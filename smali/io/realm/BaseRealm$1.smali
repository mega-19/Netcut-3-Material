.class Lio/realm/BaseRealm$1;
.super Ljava/lang/Object;

# interfaces
.implements Lio/realm/internal/SharedRealm$SchemaVersionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/realm/BaseRealm;-><init>(Lio/realm/RealmConfiguration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/realm/BaseRealm;


# direct methods
.method constructor <init>(Lio/realm/BaseRealm;)V
    .locals 0

    iput-object p1, p0, Lio/realm/BaseRealm$1;->this$0:Lio/realm/BaseRealm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSchemaVersionChanged(J)V
    .locals 0

    iget-object p1, p0, Lio/realm/BaseRealm$1;->this$0:Lio/realm/BaseRealm;

    check-cast p1, Lio/realm/Realm;

    invoke-static {p1}, Lio/realm/RealmCache;->updateSchemaCache(Lio/realm/Realm;)V

    return-void
.end method
