.class public Lcom/arcai/netcut/UI/JNetCutReportFragment;
.super Lcom/arcai/netcut/JFragmentBase;


# instance fields
.field private mChart:Lcom/github/mikephil/charting/charts/PieChart;

.field public m_TxtGatewayInfo:Landroid/widget/TextView;

.field public m_TxtMyInfo:Landroid/widget/TextView;

.field public m_TxtNetworkInfo:Landroid/widget/TextView;

.field public m_TxtTopBrand:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0}, Lcom/arcai/netcut/JFragmentBase;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public OnNetworkUserDataChanged()V
    .locals 10

    const-string v9, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutReportFragment;->GetNetCardDriver()Lcom/arcai/netcut/JNetCutDriver2;

    move-result-object v0

    if-nez v0, :cond_0

    nop

    return-void

    const/4 v5, 0x1

    :cond_0
    const/4 v9, 0x1

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutReportFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v9, 0x0

    if-nez v1, :cond_1

    nop

    return-void

    const/4 v8, 0x0

    :cond_1
    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_TxtGatewayInfo:Landroid/widget/TextView;

    const/4 v9, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->GetGateWayInfo()Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v9, 0x3

    iget-object v1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_TxtTopBrand:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->GetBrandInfo()Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v0, Lcom/arcai/netcut/JNetCutDriver2;->m_Items_NetworksUsers:Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;

    invoke-virtual {v0}, Lcom/arcai/netcut/JExpandListView/JNetworkUserManagerAD;->GetBrandData()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/4 v9, 0x1

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v9, 0x2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v9, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v9, 0x5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/arcai/netcut/JExpandListView/JUserPieChartData;

    const/4 v9, 0x5

    new-instance v6, Lcom/github/mikephil/charting/data/Entry;

    const/4 v9, 0x4

    iget v7, v5, Lcom/arcai/netcut/JExpandListView/JUserPieChartData;->m_fPrecent:F

    const/4 v9, 0x0

    add-int/lit8 v8, v4, 0x1

    const/4 v9, 0x3

    invoke-direct {v6, v7, v4}, Lcom/github/mikephil/charting/data/Entry;-><init>(FI)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v5, Lcom/arcai/netcut/JExpandListView/JUserPieChartData;->m_sBrandName:Ljava/lang/String;

    const/4 v9, 0x3

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x6

    move v4, v8

    move v4, v8

    goto :goto_0

    const/4 v1, 0x3

    :cond_2
    new-instance v0, Lcom/github/mikephil/charting/data/PieDataSet;

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutReportFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v9, 0x4

    const v5, 0x7f0d0077

    invoke-static {v4, v5}, Lcom/arcai/netcut/tools2;->GetResrouceString(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x1

    invoke-direct {v0, v1, v4}, Lcom/github/mikephil/charting/data/PieDataSet;-><init>(Ljava/util/List;Ljava/lang/String;)V

    const/4 v9, 0x0

    const/high16 v1, 0x40400000    # 3.0f

    const/4 v9, 0x1

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/data/PieDataSet;->setSliceSpace(F)V

    const/4 v9, 0x5

    const/high16 v1, 0x40a00000    # 5.0f

    const/4 v9, 0x7

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/data/PieDataSet;->setSelectionShift(F)V

    new-instance v1, Ljava/util/ArrayList;

    const/4 v9, 0x6

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Lcom/github/mikephil/charting/utils/ColorTemplate;->MATERIAL_COLORS:[I

    const/4 v9, 0x0

    array-length v5, v4

    :goto_1
    if-ge v3, v5, :cond_3

    const/4 v9, 0x1

    aget v6, v4, v3

    const/4 v9, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v9, 0x0

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    const/4 v4, 0x2

    :cond_3
    const/4 v9, 0x1

    invoke-static {}, Lcom/github/mikephil/charting/utils/ColorTemplate;->getHoloBlue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v9, 0x2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x2

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/data/PieDataSet;->setColors(Ljava/util/List;)V

    new-instance v1, Lcom/github/mikephil/charting/data/PieData;

    const/4 v9, 0x7

    invoke-direct {v1, v2, v0}, Lcom/github/mikephil/charting/data/PieData;-><init>(Ljava/util/List;Lcom/github/mikephil/charting/interfaces/datasets/IPieDataSet;)V

    const/4 v9, 0x5

    new-instance v0, Lcom/github/mikephil/charting/formatter/PercentFormatter;

    invoke-direct {v0}, Lcom/github/mikephil/charting/formatter/PercentFormatter;-><init>()V

    invoke-virtual {v1, v0}, Lcom/github/mikephil/charting/data/PieData;->setValueFormatter(Lcom/github/mikephil/charting/formatter/ValueFormatter;)V

    const/4 v9, 0x2

    const/high16 v0, 0x41300000    # 11.0f

    invoke-virtual {v1, v0}, Lcom/github/mikephil/charting/data/PieData;->setValueTextSize(F)V

    const/4 v0, 0x0

    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Lcom/github/mikephil/charting/data/PieData;->setValueTextColor(I)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v9, 0x1

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/PieChart;->setData(Lcom/github/mikephil/charting/data/ChartData;)V

    const/4 v9, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v1, 0x0

    const/4 v9, 0x4

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/PieChart;->highlightValues([Lcom/github/mikephil/charting/highlight/Highlight;)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/PieChart;->invalidate()V

    nop

    return-void

    const/4 v1, 0x5
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    const/4 p3, 0x0

    const/4 v2, 0x7

    const v0, 0x7f090035

    const/4 v2, 0x3

    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x3

    const p2, 0x7f070047

    const/4 v2, 0x3

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x1

    check-cast p1, Lcom/github/mikephil/charting/charts/PieChart;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x4

    const/4 p2, 0x1

    const/4 v2, 0x1

    invoke-virtual {p1, p2}, Lcom/github/mikephil/charting/charts/PieChart;->setUsePercentValues(Z)V

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setDescription(Ljava/lang/String;)V

    const/4 v2, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x7

    const/high16 v0, 0x40a00000    # 5.0f

    const/4 v2, 0x3

    const/high16 v1, 0x41200000    # 10.0f

    const/4 v2, 0x6

    invoke-virtual {p1, v0, v1, v0, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setExtraOffsets(FFFF)V

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const v0, 0x3f733333

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setDragDecelerationFrictionCoef(F)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x4

    invoke-virtual {p1, p2}, Lcom/github/mikephil/charting/charts/PieChart;->setDrawHoleEnabled(Z)V

    const/4 v2, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x6

    const v0, -0xe0dfdb

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setHoleColor(I)V

    const/4 v2, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setTransparentCircleColor(I)V

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/16 v0, 0x6e

    const/4 v2, 0x0

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setTransparentCircleAlpha(I)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x4

    const/high16 v0, 0x42680000    # 58.0f

    const/4 v2, 0x6

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setHoleRadius(F)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/high16 v0, 0x42740000    # 61.0f

    const/4 v2, 0x3

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setTransparentCircleRadius(F)V

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x6

    invoke-virtual {p1, p2}, Lcom/github/mikephil/charting/charts/PieChart;->setDrawCenterText(Z)V

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v0, 0x7

    const/4 v0, 0x0

    const/4 v2, 0x6

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/PieChart;->setRotationAngle(F)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x2

    invoke-virtual {p1, p2}, Lcom/github/mikephil/charting/charts/PieChart;->setRotationEnabled(Z)V

    const/4 v2, 0x0

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    sget-object p2, Lcom/github/mikephil/charting/animation/Easing$EasingOption;->EaseInOutQuad:Lcom/github/mikephil/charting/animation/Easing$EasingOption;

    const/16 v0, 0x578

    const/4 v2, 0x5

    invoke-virtual {p1, v0, p2}, Lcom/github/mikephil/charting/charts/PieChart;->animateY(ILcom/github/mikephil/charting/animation/Easing$EasingOption;)V

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->mChart:Lcom/github/mikephil/charting/charts/PieChart;

    const/4 v2, 0x6

    invoke-virtual {p1}, Lcom/github/mikephil/charting/charts/PieChart;->getLegend()Lcom/github/mikephil/charting/components/Legend;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, p3}, Lcom/github/mikephil/charting/components/Legend;->setEnabled(Z)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x5

    const p2, 0x7f070073

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x1

    check-cast p1, Landroid/widget/TextView;

    const/4 v2, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_TxtGatewayInfo:Landroid/widget/TextView;

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_ViewRoot:Landroid/view/View;

    const/4 v2, 0x2

    const p2, 0x7f070032

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x2

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_TxtTopBrand:Landroid/widget/TextView;

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/arcai/netcut/UI/JNetCutReportFragment;->OnNetworkUserDataChanged()V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutReportFragment;->m_ViewRoot:Landroid/view/View;

    return-object p1

    const/4 v0, 0x5
.end method
