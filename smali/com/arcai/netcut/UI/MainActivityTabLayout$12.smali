.class Lcom/arcai/netcut/UI/MainActivityTabLayout$12;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->SetProgressDialog(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic val$p_nFinishPercent:I

.field final synthetic val$p_sMessage:Ljava/lang/String;

.field final synthetic val$p_sTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->val$p_sTitle:Ljava/lang/String;

    const/4 v0, 0x1

    iput-object p3, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->val$p_sMessage:Ljava/lang/String;

    const/4 v0, 0x1

    iput p4, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->val$p_nFinishPercent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->isFinishing()Z

    move-result v0

    const/4 v2, 0x6

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v1, 0x1

    :cond_0
    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v2, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->val$p_sTitle:Ljava/lang/String;

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x1

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v2, 0x6

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->val$p_sMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x6

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v1, v1, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v2, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x1

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v2, 0x7

    iget v1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->val$p_nFinishPercent:I

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x1

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    const/4 v2, 0x4

    const/16 v1, 0x64

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMax(I)V

    iget v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->val$p_nFinishPercent:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->hide()V

    const/4 v2, 0x7

    goto :goto_0

    const/4 v0, 0x6

    :cond_1
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$12;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x2

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_ProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    :goto_0
    const/4 v2, 0x0

    return-void

    const/4 v2, 0x5
.end method
