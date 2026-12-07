.class Lcom/arcai/netcut/UI/MainActivityTabLayout$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->OnStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

.field final synthetic val$p_sStatusTxt:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$13;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v0, 0x6

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$13;->val$p_sStatusTxt:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$13;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->isFinishing()Z

    move-result v0

    const/4 v3, 0x7

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v0, 0x7

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$13;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->m_TextStatus:Landroid/widget/TextView;

    const/4 v3, 0x5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    const-string v2, "Status: "

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-static {}, Lcom/arcai/netcut/tools;->getCurrentTimeStamp()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    const-string v2, " "

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    iget-object v2, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$13;->val$p_sStatusTxt:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    nop

    return-void

    const/4 v3, 0x3
.end method
