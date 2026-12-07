.class Lcom/arcai/netcut/JGoProDlg$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JGoProDlg;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JGoProDlg;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JGoProDlg;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JGoProDlg$1;->this$0:Lcom/arcai/netcut/JGoProDlg;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x3
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 1

    const/4 v0, 0x0

    if-nez p2, :cond_0

    const/4 v0, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg$1;->this$0:Lcom/arcai/netcut/JGoProDlg;

    const/4 v0, 0x2

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/arcai/netcut/JGoProDlg;->m_isScrolling:Z

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg$1;->this$0:Lcom/arcai/netcut/JGoProDlg;

    iget-object p1, p1, Lcom/arcai/netcut/JGoProDlg;->m_JMessageAdapters:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x4

    goto :goto_0

    const/4 v0, 0x3

    :cond_0
    const/4 v0, 0x1

    iget-object p1, p0, Lcom/arcai/netcut/JGoProDlg$1;->this$0:Lcom/arcai/netcut/JGoProDlg;

    const/4 v0, 0x2

    const/4 p2, 0x1

    const/4 v0, 0x5

    iput-boolean p2, p1, Lcom/arcai/netcut/JGoProDlg;->m_isScrolling:Z

    :goto_0
    nop

    return-void

    const/4 v0, 0x4
.end method
