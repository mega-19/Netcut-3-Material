.class Lcom/arcai/netcut/MdTrafficMonitor$1;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdTrafficMonitor;->show(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$mon:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$1;->val$mon:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 114
    iget-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$1;->val$mon:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iget-boolean p1, p1, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->guard:Z

    if-eqz p1, :cond_7

    .line 115
    return-void

    .line 117
    :cond_7
    if-eqz p2, :cond_f

    .line 118
    iget-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$1;->val$mon:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-virtual {p1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->start()V

    goto :goto_14

    .line 120
    :cond_f
    iget-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$1;->val$mon:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-virtual {p1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->stop()V

    .line 122
    :goto_14
    return-void
.end method
