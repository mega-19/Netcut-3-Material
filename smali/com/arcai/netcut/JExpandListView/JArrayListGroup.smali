.class public Lcom/arcai/netcut/JExpandListView/JArrayListGroup;
.super Ljava/util/ArrayList;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
        ">;"
    }
.end annotation


# instance fields
.field public m_nPosition:I

.field public m_sGroupName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x4

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_sGroupName:Ljava/lang/String;

    const/4 v0, 0x3

    const/4 v0, 0x0

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup;->m_nPosition:I

    nop

    return-void

    const/4 v1, 0x3
.end method

.method public static getCompByName()Ljava/util/Comparator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lcom/arcai/netcut/JExpandListView/JArrayListGroup;",
            ">;"
        }
    .end annotation

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JArrayListGroup$1;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JArrayListGroup$1;-><init>()V

    return-object v0

    const/4 v0, 0x6
.end method
