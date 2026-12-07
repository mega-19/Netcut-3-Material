.class Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;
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

    iput-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Landroid/app/TimePickerDialog;

    const/4 v6, 0x0

    iget-object v1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v6, 0x7

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v6, 0x1

    iget-object v2, v0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->t_end:Landroid/app/TimePickerDialog$OnTimeSetListener;

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v6, 0x1

    invoke-static {v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$200(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result v3

    const/4 v6, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$5;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v6, 0x5

    invoke-static {v0}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$300(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result v4

    const/4 v6, 0x4

    const/4 v5, 0x1

    move-object v0, p1

    move-object v0, p1

    const/4 v6, 0x4

    invoke-direct/range {v0 .. v5}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    invoke-virtual {p1}, Landroid/app/TimePickerDialog;->show()V

    nop

    return-void

    const/4 v2, 0x6
.end method
