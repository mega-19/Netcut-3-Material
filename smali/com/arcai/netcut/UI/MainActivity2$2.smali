.class Lcom/arcai/netcut/UI/MainActivity2$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$2;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string p1, "NOT checked"

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$2;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x5

    iget-object p2, p2, Lcom/arcai/netcut/UI/MainActivity2;->dontShowAgain:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    const/4 v2, 0x3

    if-eqz p2, :cond_0

    const/4 v2, 0x7

    const-string p1, "checked"

    :cond_0
    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$2;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v0, "MyPrefsFile1"

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const/4 v2, 0x3

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "skipMessage"

    const/4 v2, 0x0

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    nop

    return-void

    const/4 v1, 0x0
.end method
