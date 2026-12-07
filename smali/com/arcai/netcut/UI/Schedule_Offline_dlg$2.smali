.class Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;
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

.field final synthetic val$startTime:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;Landroid/widget/Button;)V
    .locals 1

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x6

    iput-object p2, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;->val$startTime:Landroid/widget/Button;

    const/4 v0, 0x4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public onTimeSet(Landroid/widget/TimePicker;II)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    invoke-static {p1, p2}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$002(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x6

    invoke-static {p1, p3}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$102(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;I)I

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;->val$startTime:Landroid/widget/Button;

    const/4 v0, 0x5

    new-instance p2, Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x6

    invoke-static {p3}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$000(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result p3

    const/4 v0, 0x3

    invoke-static {p3}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    const/4 v0, 0x6

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    iget-object p3, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$2;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    invoke-static {p3}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->access$100(Lcom/arcai/netcut/UI/Schedule_Offline_dlg;)I

    move-result p3

    const/4 v0, 0x2

    invoke-static {p3}, Lcom/arcai/netcut/tools;->TimeStr(I)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x7

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    const/4 v0, 0x6
.end method
