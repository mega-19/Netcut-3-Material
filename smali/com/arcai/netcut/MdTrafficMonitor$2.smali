.class Lcom/arcai/netcut/MdTrafficMonitor$2;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    .line 130
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$2;->val$mon:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 133
    iget-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$2;->val$mon:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    invoke-virtual {p1}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->stop()V

    .line 134
    return-void
.end method
