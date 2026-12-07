.class Lcom/arcai/netcut/UI/MainActivity2$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;

.field final synthetic val$p_nFinishPercent:I

.field final synthetic val$p_sMessage:Ljava/lang/String;

.field final synthetic val$p_sTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x5

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->val$p_sTitle:Ljava/lang/String;

    iput-object p3, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->val$p_sMessage:Ljava/lang/String;

    iput p4, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->val$p_nFinishPercent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x7

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->isFinishing()Z

    move-result v0

    const/4 v2, 0x7

    if-eqz v0, :cond_0

    return-void

    const/4 v0, 0x3

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->val$p_sTitle:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->val$p_sMessage:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x6

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v1, v1, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v2, 0x4

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    iget v1, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->val$p_nFinishPercent:I

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    iget v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->val$p_nFinishPercent:I

    if-lt v0, v1, :cond_1

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x4

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->hide()V

    goto :goto_0

    const/4 v2, 0x7

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$5;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_ProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    :goto_0
    nop

    return-void

    const/4 v1, 0x1
.end method
