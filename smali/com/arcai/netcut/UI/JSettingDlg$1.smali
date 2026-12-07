.class Lcom/arcai/netcut/UI/JSettingDlg$1;
.super Lcom/google/android/gms/ads/AdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JSettingDlg;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JSettingDlg;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JSettingDlg;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/JSettingDlg$1;->this$0:Lcom/arcai/netcut/UI/JSettingDlg;

    const/4 v0, 0x4

    invoke-direct {p0}, Lcom/google/android/gms/ads/AdListener;-><init>()V

    const/4 v0, 0x7

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public onAdClosed()V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/JSettingDlg$1;->this$0:Lcom/arcai/netcut/UI/JSettingDlg;

    invoke-static {v0}, Lcom/arcai/netcut/UI/JSettingDlg;->access$000(Lcom/arcai/netcut/UI/JSettingDlg;)V

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/JSettingDlg$1;->this$0:Lcom/arcai/netcut/UI/JSettingDlg;

    const/4 v1, 0x7

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/JSettingDlg;->StartURL()V

    nop

    return-void

    const/4 v1, 0x3
.end method
