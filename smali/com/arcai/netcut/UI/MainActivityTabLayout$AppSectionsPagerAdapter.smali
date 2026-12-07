.class public Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;
.super Lcom/arcai/netcut/SmartFragmentStatePagerAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppSectionsPagerAdapter"
.end annotation


# instance fields
.field final PAGE_COUNT:I

.field private m_context:Landroid/app/Activity;

.field private tabTitles:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentManager;Landroid/app/Activity;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/arcai/netcut/SmartFragmentStatePagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    const/4 v1, 0x1

    const/4 p1, 0x5

    iput p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->PAGE_COUNT:I

    const/4 v1, 0x1

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    new-array p1, p1, [Ljava/lang/String;

    const/4 v1, 0x5

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const v0, 0x7f0d00a3

    invoke-static {p2, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x2

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const/4 v1, 0x5

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const v0, 0x7f0d00a4

    const/4 v1, 0x2

    invoke-static {p2, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    aput-object p2, p1, v0

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const/4 v1, 0x4

    const v0, 0x7f0d00a7

    const/4 v1, 0x7

    invoke-static {p2, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x7

    const/4 v0, 0x2

    aput-object p2, p1, v0

    const/4 v1, 0x1

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const/4 v1, 0x5

    const v0, 0x7f0d00a5

    invoke-static {p2, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x4

    const/4 v0, 0x3

    aput-object p2, p1, v0

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const v0, 0x7f0d00a6

    const/4 v1, 0x1

    invoke-static {p2, v0}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x3

    const/4 v0, 0x4

    aput-object p2, p1, v0

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->tabTitles:[Ljava/lang/String;

    const/4 v1, 0x6

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public getCount()I
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x4

    const/4 v1, 0x3

    return v0

    const/4 v1, 0x7
.end method

.method public bridge synthetic getItem(I)Landroid/support/v4/app/Fragment;
    .locals 1

    const/4 v0, 0x5

    invoke-virtual {p0, p1}, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->getItem(I)Lcom/arcai/netcut/JFragmentBase;

    move-result-object p1

    const/4 v0, 0x4

    return-object p1

    const/4 v0, 0x5
.end method

.method public getItem(I)Lcom/arcai/netcut/JFragmentBase;
    .locals 2

    const/4 v1, 0x2

    packed-switch p1, :pswitch_data_0

    const/4 v1, 0x2

    const/4 p1, 0x0

    const/4 v1, 0x7

    return-object p1

    const/4 v0, 0x6

    :pswitch_0
    new-instance p1, Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    invoke-direct {p1}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;-><init>()V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const/4 v1, 0x6

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->SetParent(Landroid/app/Activity;)V

    const/4 v1, 0x7

    return-object p1

    const/4 v1, 0x1

    :pswitch_1
    new-instance p1, Lcom/arcai/netcut/UI/JNetCutOptionFragment;

    invoke-direct {p1}, Lcom/arcai/netcut/UI/JNetCutOptionFragment;-><init>()V

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/JNetCutOptionFragment;->SetParent(Landroid/app/Activity;)V

    return-object p1

    const/4 v0, 0x4

    :pswitch_2
    const/4 v1, 0x5

    new-instance p1, Lcom/arcai/netcut/UI/JNetCutReportFragment;

    const/4 v1, 0x5

    invoke-direct {p1}, Lcom/arcai/netcut/UI/JNetCutReportFragment;-><init>()V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/JNetCutReportFragment;->SetParent(Landroid/app/Activity;)V

    return-object p1

    const/4 v1, 0x0

    :pswitch_3
    new-instance p1, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;

    invoke-direct {p1}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;-><init>()V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/JNetCutBlackListFragment;->SetParent(Landroid/app/Activity;)V

    return-object p1

    const/4 v1, 0x5

    :pswitch_4
    new-instance p1, Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    invoke-direct {p1}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;-><init>()V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->m_context:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->SetParent(Landroid/app/Activity;)V

    const/4 v1, 0x1

    return-object p1

    const/4 v1, 0x1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$AppSectionsPagerAdapter;->tabTitles:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1

    const/4 v1, 0x3
.end method
