.class Lcom/arcai/netcut/UI/JNetCutUserListFragment$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutUserListFragment;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;)V
    .locals 1

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$2;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v0, 0x3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    return-void

    const/4 v0, 0x4
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string p1, "NOT checked"

    const/4 v2, 0x0

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$2;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    iget-object p2, p2, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->dontShowAgain:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    const/4 v2, 0x4

    if-eqz p2, :cond_0

    const/4 v2, 0x3

    const-string p1, "checked"

    :cond_0
    const/4 v2, 0x2

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$2;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    const/4 v2, 0x1

    invoke-virtual {p2}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const/4 v2, 0x0

    const-string v0, "MyPrefsFile1"

    const/4 v1, 0x5

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/support/v4/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const/4 v2, 0x1

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "skipMessage"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/4 v2, 0x4

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    nop

    return-void

    const/4 v1, 0x6
.end method
