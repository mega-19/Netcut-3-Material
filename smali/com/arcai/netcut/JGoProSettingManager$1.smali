.class Lcom/arcai/netcut/JGoProSettingManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/JGoProSettingManager;->ReloadMap2Array()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/JGoProSettingManager;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/JGoProSettingManager;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/JGoProSettingManager$1;->this$0:Lcom/arcai/netcut/JGoProSettingManager;

    const/4 v0, 0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager$1;->this$0:Lcom/arcai/netcut/JGoProSettingManager;

    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/arcai/netcut/JGoProSettingManager;->ReloadMap2ArrayUI()V

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/arcai/netcut/JGoProSettingManager$1;->this$0:Lcom/arcai/netcut/JGoProSettingManager;

    const/4 v1, 0x4

    invoke-static {v0}, Lcom/arcai/netcut/JGoProSettingManager;->access$000(Lcom/arcai/netcut/JGoProSettingManager;)Lcom/arcai/netcut/JGoProDlg;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0}, Lcom/arcai/netcut/JGoProDlg;->OnDataChanged()V

    nop

    return-void

    const/4 v0, 0x1
.end method
