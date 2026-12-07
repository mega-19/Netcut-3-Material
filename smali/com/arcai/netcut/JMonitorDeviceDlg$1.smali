.class Lcom/arcai/netcut/JMonitorDeviceDlg$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JMonitorDeviceDlg;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JMonitorDeviceDlg;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JMonitorDeviceDlg;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg$1;->this$0:Lcom/arcai/netcut/JMonitorDeviceDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x4
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 1

    if-nez p2, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg$1;->this$0:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 p2, 0x3

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_isScrolling:Z

    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg$1;->this$0:Lcom/arcai/netcut/JMonitorDeviceDlg;

    iget-object p1, p1, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_JDeviceAdapters:Landroid/widget/ArrayAdapter;

    const/4 v0, 0x7

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x0

    goto :goto_0

    const/4 v0, 0x0

    :cond_0
    iget-object p1, p0, Lcom/arcai/netcut/JMonitorDeviceDlg$1;->this$0:Lcom/arcai/netcut/JMonitorDeviceDlg;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/arcai/netcut/JMonitorDeviceDlg;->m_isScrolling:Z

    :goto_0
    return-void

    const/4 v0, 0x7
.end method
