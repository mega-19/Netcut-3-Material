.class Lcom/arcai/netcut/MdOptionsPanel$4;
.super Ljava/lang/Object;
.source "MdOptionsPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdOptionsPanel;->chooseTheme(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$langValue:Landroid/widget/TextView;

.field final synthetic val$themeValue:Landroid/widget/TextView;

.field final synthetic val$values:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$values:[Ljava/lang/String;

    iput-object p2, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$langValue:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$themeValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$values:[Ljava/lang/String;

    aget-object p1, p1, p2

    iget-object v0, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcai/netcut/MdSettings;->theme(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$values:[Ljava/lang/String;

    aget-object p2, v0, p2

    invoke-static {p1, p2}, Lcom/arcai/netcut/MdSettings;->setTheme(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/arcai/netcut/MdSettings;->applyNightMode(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$activity:Landroid/app/Activity;

    iget-object p2, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$langValue:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$themeValue:Landroid/widget/TextView;

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/MdOptionsPanel;->access$200(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    iget-object p1, p0, Lcom/arcai/netcut/MdOptionsPanel$4;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/arcai/netcut/MdSettings;->applyAndRestart(Landroid/content/Context;)V

    :cond_0
    return-void
.end method
