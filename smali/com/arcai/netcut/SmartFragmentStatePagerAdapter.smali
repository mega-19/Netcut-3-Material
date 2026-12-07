.class public abstract Lcom/arcai/netcut/SmartFragmentStatePagerAdapter;
.super Landroid/support/v4/app/FragmentStatePagerAdapter;


# instance fields
.field private registeredFragments:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/support/v4/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentManager;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/support/v4/app/FragmentStatePagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    const/4 v0, 0x7

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/SmartFragmentStatePagerAdapter;->registeredFragments:Landroid/util/SparseArray;

    nop

    return-void

    const/4 v0, 0x5
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/SmartFragmentStatePagerAdapter;->registeredFragments:Landroid/util/SparseArray;

    const/4 v1, 0x4

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->remove(I)V

    const/4 v1, 0x1

    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/FragmentStatePagerAdapter;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    nop

    return-void

    const/4 v1, 0x2
.end method

.method public getRegisteredFragment(I)Landroid/support/v4/app/Fragment;
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/SmartFragmentStatePagerAdapter;->registeredFragments:Landroid/util/SparseArray;

    const/4 v1, 0x1

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    check-cast p1, Landroid/support/v4/app/Fragment;

    return-object p1

    const/4 v1, 0x0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 2

    const/4 v1, 0x6

    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentStatePagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x3

    check-cast p1, Landroid/support/v4/app/Fragment;

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/arcai/netcut/SmartFragmentStatePagerAdapter;->registeredFragments:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object p1

    const/4 v0, 0x2
.end method
