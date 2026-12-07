.class public Lcom/github/mikephil/charting/highlight/Highlight;
.super Ljava/lang/Object;


# instance fields
.field private mDataIndex:I

.field private mDataSetIndex:I

.field private mRange:Lcom/github/mikephil/charting/highlight/Range;

.field private mStackIndex:I

.field private mValue:F

.field private mXIndex:I


# direct methods
.method public constructor <init>(IFII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mValue:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mStackIndex:I

    iput p1, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mXIndex:I

    iput p2, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mValue:F

    iput p3, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mDataIndex:I

    iput p4, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mDataSetIndex:I

    return-void
.end method

.method public constructor <init>(IFIII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/github/mikephil/charting/highlight/Highlight;-><init>(IFII)V

    iput p5, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mStackIndex:I

    return-void
.end method

.method public constructor <init>(IFIIILcom/github/mikephil/charting/highlight/Range;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/github/mikephil/charting/highlight/Highlight;-><init>(IFIII)V

    iput-object p6, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mRange:Lcom/github/mikephil/charting/highlight/Range;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 6

    const/high16 v2, 0x7fc00000    # Float.NaN

    const/4 v3, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move v1, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/github/mikephil/charting/highlight/Highlight;-><init>(IFIII)V

    return-void
.end method


# virtual methods
.method public equalTo(Lcom/github/mikephil/charting/highlight/Highlight;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget v1, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mDataSetIndex:I

    iget v2, p1, Lcom/github/mikephil/charting/highlight/Highlight;->mDataSetIndex:I

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mXIndex:I

    iget v2, p1, Lcom/github/mikephil/charting/highlight/Highlight;->mXIndex:I

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mStackIndex:I

    iget p1, p1, Lcom/github/mikephil/charting/highlight/Highlight;->mStackIndex:I

    if-ne v1, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method

.method public getDataIndex()I
    .locals 1

    iget v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mDataIndex:I

    return v0
.end method

.method public getDataSetIndex()I
    .locals 1

    iget v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mDataSetIndex:I

    return v0
.end method

.method public getRange()Lcom/github/mikephil/charting/highlight/Range;
    .locals 1

    iget-object v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mRange:Lcom/github/mikephil/charting/highlight/Range;

    return-object v0
.end method

.method public getStackIndex()I
    .locals 1

    iget v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mStackIndex:I

    return v0
.end method

.method public getValue()F
    .locals 1

    iget v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mValue:F

    return v0
.end method

.method public getXIndex()I
    .locals 1

    iget v0, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mXIndex:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Highlight, xIndex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mXIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", dataSetIndex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mDataSetIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", stackIndex (only stacked barentry): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/github/mikephil/charting/highlight/Highlight;->mStackIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
