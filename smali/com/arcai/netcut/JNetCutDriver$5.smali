.class Lcom/arcai/netcut/JNetCutDriver$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JNetCutDriver;->LoadMap2List()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/arcai/netcut/JNetWorkNode;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JNetCutDriver;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JNetCutDriver;)V
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JNetCutDriver$5;->this$0:Lcom/arcai/netcut/JNetCutDriver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public compare(Lcom/arcai/netcut/JNetWorkNode;Lcom/arcai/netcut/JNetWorkNode;)I
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/arcai/netcut/JNetWorkNode;->getBrand()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p2}, Lcom/arcai/netcut/JNetWorkNode;->getBrand()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x5

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    return p1

    const/4 v0, 0x4
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    check-cast p1, Lcom/arcai/netcut/JNetWorkNode;

    const/4 v0, 0x2

    check-cast p2, Lcom/arcai/netcut/JNetWorkNode;

    invoke-virtual {p0, p1, p2}, Lcom/arcai/netcut/JNetCutDriver$5;->compare(Lcom/arcai/netcut/JNetWorkNode;Lcom/arcai/netcut/JNetWorkNode;)I

    move-result p1

    const/4 v0, 0x5

    return p1

    const/4 v0, 0x2
.end method
