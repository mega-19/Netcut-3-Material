.class Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)V
    .locals 1

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Landroid/app/TimePickerDialog;

    iget-object v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    iget-object v2, v0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->t:Landroid/app/TimePickerDialog$OnTimeSetListener;

    const/4 v6, 0x1

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v6, 0x3

    invoke-static {v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$000(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result v3

    const/4 v6, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$3;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v6, 0x5

    invoke-static {v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$100(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result v4

    const/4 v6, 0x4

    const/4 v5, 0x1

    move-object v0, p1

    move-object v0, p1

    const/4 v6, 0x2

    invoke-direct/range {v0 .. v5}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    invoke-virtual {p1}, Landroid/app/TimePickerDialog;->show()V

    const/4 v6, 0x2

    return-void

    const/4 v4, 0x3
.end method
