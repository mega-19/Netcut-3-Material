.class Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/JNetCutDriver;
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
            "Lcom/arcai/netcut/JNetWorkNode;",
            ">;"
        }
    .end annotation
.end field

.field public m_sBrand:Ljava/lang/String;

.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/JNetCutDriver;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-object p2, p0, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;->m_sBrand:Ljava/lang/String;

    const/4 v0, 0x7

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;->m_NetworkNodes:Ljava/util/HashMap;

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public AddNodes(Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JNetCutDriver$BrandCollectionUser;->m_NetworkNodes:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getMac()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    return-void

    const/4 v1, 0x7
.end method
