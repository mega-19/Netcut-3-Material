.class Lcom/arcai/netcut/JNetCutDriver2$BrandCollectionUser;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JNetCutDriver2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BrandCollectionUser"
.end annotation


# instance fields
.field public m_NetworkNodes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/arcai/netcut/JNetWorkNode2;",
            ">;"
        }
    .end annotation
.end field

.field public m_sBrand:Ljava/lang/String;

.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver2;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JNetCutDriver2;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$BrandCollectionUser;->this$0:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver2$BrandCollectionUser;->m_sBrand:Ljava/lang/String;

    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver2$BrandCollectionUser;->m_NetworkNodes:Ljava/util/HashMap;

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public AddNodes(Lcom/arcai/netcut/JNetWorkNode2;)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver2$BrandCollectionUser;->m_NetworkNodes:Ljava/util/HashMap;

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode2;->getMac()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x5

    return-void

    const/4 v0, 0x6
.end method
