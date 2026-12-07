.class Lcom/arcai/netcut/MdOptionsPanel$1;
.super Ljava/lang/Object;
.source "MdOptionsPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdOptionsPanel;->attach(Landroid/app/Activity;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$langValue:Landroid/widget/TextView;

.field final synthetic val$themeValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/arcai/netcut/MdOptionsPanel$1;->val$langValue:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/arcai/netcut/MdOptionsPanel$1;->val$themeValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/arcai/netcut/MdOptionsPanel$1;->val$langValue:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/arcai/netcut/MdOptionsPanel$1;->val$themeValue:Landroid/widget/TextView;

    invoke-static {p1, v0, v1}, Lcom/arcai/netcut/MdOptionsPanel;->access$000(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method
