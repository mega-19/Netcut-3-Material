.class Lcom/arcai/netcut/UI/JNetCutMemberFragment$9;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutMemberFragment;->ShowLoginDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

.field final synthetic val$login:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;Landroid/app/Dialog;)V
    .locals 1

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$9;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    const/4 v0, 0x2

    iput-object p2, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$9;->val$login:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$9;->val$login:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    nop

    return-void

    const/4 v0, 0x6
.end method
