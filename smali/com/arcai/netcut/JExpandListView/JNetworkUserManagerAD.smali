.class public Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;
.super Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;


# instance fields
.field AD:Lcom/arcai/netcut/JExpandListView/JListItemAD;

.field AD1:Lcom/arcai/netcut/JExpandListView/JListItemAD;

.field AD2:Lcom/arcai/netcut/JExpandListView/JListItemAD;

.field AD3:Lcom/arcai/netcut/JExpandListView/JListItemAD;

.field public m_ADItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JExpandListView/JListItemBase;",
            ">;"
        }
    .end annotation
.end field

.field private m_bShowAD:Z

.field m_nLastShowADIndex:I

.field private m_nShowADPerUnits:I


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;-><init>()V

    const/4 v0, 0x3

    const/4 v2, 0x5

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nShowADPerUnits:I

    const/4 v0, 0x0

    const/4 v0, 0x0

    const/4 v2, 0x1

    iput v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nLastShowADIndex:I

    const/4 v0, 0x2

    const/4 v0, 0x1

    const/4 v2, 0x7

    iput-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_bShowAD:Z

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v2, 0x3

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD1:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD2:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    new-instance v0, Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-direct {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;-><init>()V

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD3:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v2, 0x0

    new-instance v0, Ljava/util/ArrayList;

    const/4 v2, 0x2

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x6

    iput-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v2, 0x6

    const v1, 0x7f09003d

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->SetAdID(I)V

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD1:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v2, 0x6

    const v1, 0x7f09003c

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->SetAdID(I)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD2:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const v1, 0x7f09003e

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->SetAdID(I)V

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD3:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v2, 0x0

    const v1, 0x7f09003f

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->SetAdID(I)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD1:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD2:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD3:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->clear()V

    return-void

    const/4 v1, 0x0
.end method


# virtual methods
.method public AddType(I)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-super {p0, p1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->AddType(I)V

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;
    .locals 5

    iget-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_bShowAD:Z

    if-eqz v0, :cond_5

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_Items:Ljava/util/ArrayList;

    const/4 v4, 0x7

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x3

    if-nez v0, :cond_0

    const/4 v4, 0x2

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    const/4 v0, 0x0

    const/4 v4, 0x3

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x0

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    return-object p1

    const/4 v2, 0x3

    :cond_0
    const/4 v4, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x3

    if-lez v0, :cond_1

    const/4 v4, 0x1

    if-nez p1, :cond_1

    const/4 v4, 0x6

    invoke-super {p0, p1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    const/4 v4, 0x3

    return-object p1

    const/4 v2, 0x1

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_Items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x4

    const/4 v1, 0x1

    if-lez v0, :cond_2

    const/4 v4, 0x3

    if-ne p1, v1, :cond_2

    const/4 v4, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    iget v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nLastShowADIndex:I

    const/4 v4, 0x2

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x7

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    const/4 v4, 0x2

    return-object p1

    const/4 v0, 0x0

    :cond_2
    add-int/lit8 v0, p1, 0x1

    sub-int/2addr v0, v1

    const/4 v4, 0x6

    iget v2, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nShowADPerUnits:I

    const/4 v4, 0x7

    add-int/2addr v2, v1

    const/4 v4, 0x2

    div-int v2, v0, v2

    add-int/2addr v2, v1

    const/4 v4, 0x1

    iget v3, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nShowADPerUnits:I

    const/4 v4, 0x1

    add-int/2addr v3, v1

    rem-int/2addr v0, v3

    const/4 v4, 0x2

    if-nez v0, :cond_4

    iput v2, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nLastShowADIndex:I

    const/4 v4, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v4, 0x1

    sub-int/2addr p1, v1

    if-le v2, p1, :cond_3

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v4, 0x4

    rem-int/2addr v2, p1

    iput v2, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nLastShowADIndex:I

    :cond_3
    const/4 v4, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_ADItems:Ljava/util/ArrayList;

    const/4 v4, 0x6

    iget v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nLastShowADIndex:I

    const/4 v4, 0x5

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x4

    check-cast p1, Lcom/arcai/netcut/JExpandListView/JListItemBase;

    return-object p1

    const/4 v3, 0x1

    :cond_4
    const/4 v4, 0x6

    sub-int/2addr p1, v2

    invoke-super {p0, p1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    const/4 v4, 0x6

    return-object p1

    const/4 v0, 0x5

    :cond_5
    invoke-super {p0, p1}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->GetAt(I)Lcom/arcai/netcut/JExpandListView/JListItemBase;

    move-result-object p1

    return-object p1

    const/4 v1, 0x2
.end method

.method public GetCount()I
    .locals 4

    iget-boolean v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_bShowAD:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_Items:Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x6

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_Items:Ljava/util/ArrayList;

    const/4 v3, 0x3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    iget v2, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_nShowADPerUnits:I

    const/4 v3, 0x1

    div-int/2addr v1, v2

    add-int/2addr v0, v1

    const/4 v3, 0x3

    return v0

    const/4 v1, 0x0

    :cond_0
    invoke-super {p0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->GetCount()I

    move-result v0

    const/4 v3, 0x1

    return v0

    const/4 v1, 0x3
.end method

.method public GetUserCount()I
    .locals 2

    const/4 v1, 0x6

    invoke-super {p0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->GetCount()I

    move-result v0

    const/4 v1, 0x7

    return v0

    const/4 v1, 0x5
.end method

.method public ShowAD(Z)V
    .locals 1

    const/4 v0, 0x6

    iput-boolean p1, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->m_bShowAD:Z

    nop

    return-void

    const/4 v0, 0x6
.end method

.method public clear()V
    .locals 2

    invoke-super {p0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->clear()V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->TypeID()I

    move-result v0

    const/4 v1, 0x5

    invoke-super {p0, v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->AddType(I)V

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD1:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v1, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->TypeID()I

    move-result v0

    const/4 v1, 0x0

    invoke-super {p0, v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->AddType(I)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD2:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->TypeID()I

    move-result v0

    const/4 v1, 0x3

    invoke-super {p0, v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->AddType(I)V

    iget-object v0, p0, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->AD3:Lcom/arcai/netcut/JExpandListView/JListItemAD;

    const/4 v1, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JListItemAD;->TypeID()I

    move-result v0

    const/4 v1, 0x2

    invoke-super {p0, v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManager;->AddType(I)V

    nop

    return-void

    const/4 v0, 0x0
.end method
