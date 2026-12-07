.class Lcom/arcai/netcut/UI/Schedule_Offline_dlg$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

    iput-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$1;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    return-void

    const/4 v0, 0x2
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/Schedule_Offline_dlg$1;->this$0:Lcom/arcai/netcut/UI/Schedule_Offline_dlg;

    const/4 v0, 0x3

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/Schedule_Offline_dlg;->finish()V

    nop

    return-void

    const/4 v0, 0x5
.end method
