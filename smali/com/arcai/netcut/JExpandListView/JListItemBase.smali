.class public Lcom/arcai/netcut/JExpandListView/JListItemBase;
.super Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;

# interfaces
.implements Lcom/arcai/netcut/JExpandListView/JListItemBaseInterFace;


# static fields
.field public static final JLIST_ITEM_TYPE_STRING:I = 0x2

.field public static final JLIST_ITEM_TYPE_USER:I = 0x1


# instance fields
.field public m_bExpanded:Z

.field public m_bHasGroup:Z

.field public m_bHasHashCode:Z

.field public m_bHide:Z

.field public m_bNeedSort:Z

.field public m_nGroupCount:I

.field public m_sGroupName:Ljava/lang/String;

.field public m_sHashCode:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/arcai/netcut/JIPCMessage/JIPCMessageBase;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHide:Z

    const/4 v2, 0x5

    iput-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bExpanded:Z

    const/4 v2, 0x3

    iput-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHasGroup:Z

    const-string v1, ""

    const/4 v2, 0x7

    iput-object v1, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sGroupName:Ljava/lang/String;

    const/4 v2, 0x2

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_nGroupCount:I

    iput-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHasHashCode:Z

    const/4 v2, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bNeedSort:Z

    const/4 v2, 0x5

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public CompareBy()Ljava/util/Comparator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
            ">;"
        }
    .end annotation

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListItemBase$1;

    const/4 v1, 0x1

    invoke-direct {v0, p0}, Lcom/arcai/netcut/JExpandListView/JListItemBase$1;-><init>(Lcom/arcai/netcut/JExpandListView/JListItemBase;)V

    return-object v0

    const/4 v0, 0x6
.end method

.method public CompareValue()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x0

    const-string v0, ""

    const/4 v1, 0x7

    return-object v0

    const/4 v1, 0x6
.end method

.method public GetViewHolder()Lcom/arcai/netcut/JExpandListView/JListItemViewBase;
    .locals 2

    const/4 v1, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x4

    return-object v0

    const/4 v0, 0x2
.end method

.method public SetCompareValue()V
    .locals 2

    const/4 v1, 0x3

    const/4 v0, 0x1

    const/4 v1, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bNeedSort:Z

    nop

    return-void

    const/4 v1, 0x6
.end method

.method public SetGroup(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sGroupName:Ljava/lang/String;

    const/4 p1, 0x1

    const/4 v0, 0x6

    iput-boolean p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHasGroup:Z

    nop

    return-void

    const/4 v0, 0x5
.end method

.method public SetHashCode(Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_sHashCode:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHasHashCode:Z

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public bHasHashCode()Z
    .locals 2

    const/4 v1, 0x3

    iget-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JListItemBase;->m_bHasHashCode:Z

    return v0

    const/4 v1, 0x2
.end method
