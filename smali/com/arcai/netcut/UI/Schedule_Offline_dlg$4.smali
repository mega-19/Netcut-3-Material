.class Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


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

.field final synthetic val$endTime:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;Landroid/widget/Button;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x3

    iput-object p2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;->val$endTime:Landroid/widget/Button;

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x7
.end method


# virtual methods
.method public onTimeSet(Landroid/widget/TimePicker;II)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x6

    invoke-static {p1, p2}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$202(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I

    const/4 v0, 0x7

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    invoke-static {p1, p3}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$302(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I

    const/4 v0, 0x5

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;->val$endTime:Landroid/widget/Button;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x7

    invoke-static {p3}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$200(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result p3

    const/4 v0, 0x1

    invoke-static {p3}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    const-string p3, ":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$4;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    invoke-static {p3}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$300(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result p3

    const/4 v0, 0x3

    invoke-static {p3}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x6

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    nop

    return-void

    const/4 v0, 0x6
.end method
