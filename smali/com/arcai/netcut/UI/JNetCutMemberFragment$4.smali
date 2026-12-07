.class Lcom/arcai/netcut/UI/JNetCutMemberFragment$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/JNetCutMemberFragment;->RemindBuyorExtend()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/JNetCutMemberFragment;)V
    .locals 1

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$4;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x1
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/JNetCutMemberFragment$4;->this$0:Lcom/arcai/netcut/UI/JNetCutMemberFragment;

    iget-object p1, p1, Lcom/arcai/netcut/UI/JNetCutMemberFragment;->m_ParentActivity:Landroid/app/Activity;

    const/4 v0, 0x6

    check-cast p1, Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const-string p2, "netcut_one_time_1year_membership"

    invoke-virtual {p1, p2}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->Buy(Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x5
.end method
