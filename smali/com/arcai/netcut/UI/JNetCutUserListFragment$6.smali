.class Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutUserListFragment;->DlgSetSpeed(Lcom/arcai/netcut/JNetWorkNode2;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

.field final synthetic val$alert:Landroid/support/v7/app/AlertDialog;

.field final synthetic val$speedLimitImg:Landroid/widget/ImageView;

.field final synthetic val$tvBetVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutUserListFragment;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/support/v7/app/AlertDialog;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    iput-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->val$tvBetVal:Landroid/widget/TextView;

    const/4 v0, 0x1

    iput-object p3, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->val$speedLimitImg:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->val$alert:Landroid/support/v7/app/AlertDialog;

    const/4 v0, 0x7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->val$tvBetVal:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    const/4 v1, 0x6

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x2

    mul-int/lit8 p2, p2, 0x19

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x6

    const-string v0, "%"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x2

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x7

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const-string p3, "online"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-instance p2, Ljava/lang/StringBuilder;

    const/4 v1, 0x7

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "android.resource://com.arcai.netcut/drawable/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v1, 0x2

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->val$speedLimitImg:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    const/4 v1, 0x7

    iget-object p2, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->this$0:Lcom/arcai/netcut/UI/JNetCutUserListFragment;

    invoke-virtual {p2}, Lcom/arcai/netcut/UI/JNetCutUserListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const/4 v1, 0x4

    new-instance p3, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v1, 0x6

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    invoke-direct {p3, p2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutUserListFragment$6;->val$alert:Landroid/support/v7/app/AlertDialog;

    invoke-virtual {p1, p3}, Landroid/support/v7/app/AlertDialog;->setIcon(Landroid/graphics/drawable/Drawable;)V

    return-void

    const/4 v1, 0x7
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    return-void

    const/4 v0, 0x3
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    nop

    return-void

    const/4 v0, 0x6
.end method
