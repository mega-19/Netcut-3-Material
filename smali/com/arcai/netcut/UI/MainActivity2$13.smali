.class Lcom/arcai/netcut/UI/MainActivity2$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->OnStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;

.field final synthetic val$p_sStatusTxt:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$13;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$13;->val$p_sStatusTxt:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$13;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v3, 0x1

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->isFinishing()Z

    move-result v0

    const/4 v3, 0x4

    if-eqz v0, :cond_0

    nop

    return-void

    const/4 v0, 0x5

    :cond_0
    const/4 v3, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$13;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivity2;->m_TextStatus:Landroid/widget/TextView;

    const/4 v3, 0x7

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const-string v2, "Status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/arcai/netcut/tools;->getCurrentTimeStamp()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    const-string v2, " "

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/arcai/netcut/UI/MainActivity2$13;->val$p_sStatusTxt:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    nop

    return-void

    const/4 v3, 0x2
.end method
