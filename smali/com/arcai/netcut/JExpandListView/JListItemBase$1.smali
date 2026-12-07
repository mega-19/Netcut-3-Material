.class Lcom/arcai/netcut/JExpandListView/JListItemBase$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JExpandListView/JListItemBase;->CompareBy()Ljava/util/Comparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JExpandListView/JListItemBase;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase$1;->this$0:Lcom/arcai/netcut/JExpandListView/JListItemBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x6
.end method


# virtual methods
.method public compare(Lcom/arcai/netcut/JExpandListView/JListItemBase;Lcom/arcai/netcut/JExpandListView/JListItemBase;)I
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->CompareValue()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x6

    invoke-virtual {p2}, Lcom/arcai/netcut/JExpandListView/JListItemBase;->CompareValue()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x6

    return p1

    const/4 v0, 0x4
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x7

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v0, 0x3

    check-cast p2, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v0, 0x2

    invoke-virtual {p0, p1, p2}, Lcom/arcai/netcut/JExpandListView/JListItemBase$1;->compare(Lcom/arcai/netcut/JExpandListView/JListItemBase;Lcom/arcai/netcut/JExpandListView/JListItemBase;)I

    move-result p1

    return p1

    const/4 v0, 0x7
.end method
