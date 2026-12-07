.class public Lcom/github/mikephil/charting/utils/SelectionDetail;
.super Ljava/lang/Object;


# instance fields
.field public dataIndex:I

.field public dataSet:Lcom/github/mikephil/charting/interfaces/datasets/IDataSet;

.field public dataSetIndex:I

.field public value:F

.field public y:F


# direct methods
.method public constructor <init>(FFIILcom/github/mikephil/charting/interfaces/datasets/IDataSet;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/github/mikephil/charting/utils/SelectionDetail;->y:F

    iput p2, p0, Lcom/github/mikephil/charting/utils/SelectionDetail;->value:F

    iput p3, p0, Lcom/github/mikephil/charting/utils/SelectionDetail;->dataIndex:I

    iput p4, p0, Lcom/github/mikephil/charting/utils/SelectionDetail;->dataSetIndex:I

    iput-object p5, p0, Lcom/github/mikephil/charting/utils/SelectionDetail;->dataSet:Lcom/github/mikephil/charting/interfaces/datasets/IDataSet;

    return-void
.end method

.method public constructor <init>(FFILcom/github/mikephil/charting/interfaces/datasets/IDataSet;)V
    .locals 6

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/github/mikephil/charting/utils/SelectionDetail;-><init>(FFIILcom/github/mikephil/charting/interfaces/datasets/IDataSet;)V

    return-void
.end method

.method public constructor <init>(FILcom/github/mikephil/charting/interfaces/datasets/IDataSet;)V
    .locals 6

    const/high16 v1, 0x7fc00000    # Float.NaN

    const/4 v3, 0x0

    move-object v0, p0

    move v2, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/github/mikephil/charting/utils/SelectionDetail;-><init>(FFIILcom/github/mikephil/charting/interfaces/datasets/IDataSet;)V

    return-void
.end method
