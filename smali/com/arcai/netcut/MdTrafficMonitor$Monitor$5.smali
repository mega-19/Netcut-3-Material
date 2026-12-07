.class Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

.field final synthetic val$fPing:I

.field final synthetic val$sDown:Ljava/lang/String;

.field final synthetic val$sTotal:Ljava/lang/String;

.field final synthetic val$sUp:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iput-object p2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$sDown:Ljava/lang/String;

    iput-object p3, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$sUp:Ljava/lang/String;

    iput-object p4, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$sTotal:Ljava/lang/String;

    iput p5, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$fPing:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 533
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    iget-boolean v0, v0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->running:Z

    if-nez v0, :cond_7

    .line 534
    return-void

    .line 536
    :cond_7
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvDown:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$2900(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$sDown:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvUp:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$3000(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$sUp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 538
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvTotal:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$3100(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$sTotal:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 539
    iget v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$fPing:I

    if-ltz v0, :cond_4b

    .line 540
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvPing:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$3200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->val$fPing:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_59

    .line 541
    :cond_4b
    const/4 v1, -0x1

    if-ne v0, v1, :cond_59

    .line 542
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$Monitor$5;->this$0:Lcom/arcai/netcut/MdTrafficMonitor$Monitor;

    # getter for: Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->tvPing:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/arcai/netcut/MdTrafficMonitor$Monitor;->access$3200(Lcom/arcai/netcut/MdTrafficMonitor$Monitor;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u2014"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 544
    :cond_59
    :goto_59
    return-void
.end method
