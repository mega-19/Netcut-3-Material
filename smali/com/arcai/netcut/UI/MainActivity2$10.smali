.class Lcom/arcai/netcut/UI/MainActivity2$10;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivity2;->DlgSetNodeName(Lcom/arcai/netcut/JNetWorkNode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivity2;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$p_Node:Lcom/arcai/netcut/JNetWorkNode;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;Landroid/widget/EditText;Lcom/arcai/netcut/JNetWorkNode;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$10;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    iput-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$10;->val$input:Landroid/widget/EditText;

    const/4 v0, 0x1

    iput-object p3, p0, Lcom/arcai/netcut/UI/MainActivity2$10;->val$p_Node:Lcom/arcai/netcut/JNetWorkNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/arcai/netcut/UI/MainActivity2$10;->val$input:Landroid/widget/EditText;

    const/4 v1, 0x7

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/4 v1, 0x6

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    iget-object p2, p0, Lcom/arcai/netcut/UI/MainActivity2$10;->this$0:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v1, 0x7

    iget-object p2, p2, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivity2$10;->val$p_Node:Lcom/arcai/netcut/JNetWorkNode;

    const/4 v1, 0x5

    invoke-virtual {p2, v0, p1}, Lcom/arcai/netcut/JNetCutDriver;->NodeName(Lcom/arcai/netcut/JNetWorkNode;Ljava/lang/String;)V

    nop

    return-void

    const/4 v0, 0x2
.end method
