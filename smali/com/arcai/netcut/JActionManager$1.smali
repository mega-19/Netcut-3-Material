.class Lcom/arcai/netcut/JActionManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JActionManager;->ShowMessage(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JActionManager;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JActionManager;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/JActionManager$1;->this$0:Lcom/arcai/netcut/JActionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JActionManager$1;->this$0:Lcom/arcai/netcut/JActionManager;

    invoke-static {v0}, Lcom/arcai/netcut/JActionManager;->access$000(Lcom/arcai/netcut/JActionManager;)Lcom/arcai/netcut/UI/MainActivity2;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->Dlg_Show_ADMessage()V

    const/4 v1, 0x2

    return-void

    const/4 v0, 0x1
.end method
