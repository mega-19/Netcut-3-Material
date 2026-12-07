.class final Lcom/arcai/netcut/JExpandListView/JArrayListGroup$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->getCompByName()Ljava/util/Comparator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/arcai/netcut/JExpandListView/JArrayListGroup;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public compare(Lcom/arcai/netcut/JExpandListView/JArrayListGroup;Lcom/arcai/netcut/JExpandListView/JArrayListGroup;)I
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget p1, p1, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_nPosition:I

    iget p2, p2, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_nPosition:I

    sub-int/2addr p1, p2

    const/4 v0, 0x6

    return p1

    const/4 v0, 0x0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    const/4 v0, 0x2

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    check-cast p2, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;

    invoke-virtual {p0, p1, p2}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup$1;->compare(Lcom/arcai/netcut/JExpandListView/JArrayListGroup;Lcom/arcai/netcut/JExpandListView/JArrayListGroup;)I

    move-result p1

    return p1

    const/4 v0, 0x3
.end method
