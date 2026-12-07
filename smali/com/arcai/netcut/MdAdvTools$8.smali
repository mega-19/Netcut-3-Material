.class Lcom/arcai/netcut/MdAdvTools$8;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Lcom/arcai/netcut/MdAdvTools$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/MdAdvTools;->toggleCapture(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$8;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(Ljava/lang/String;Z)V
    .locals 2

    if-eqz p2, :cond_0

    const-string p2, "STARTED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Lcom/arcai/netcut/MdAdvTools;->access$2202(Z)Z

    iget-object p1, p0, Lcom/arcai/netcut/MdAdvTools$8;->val$ctx:Landroid/content/Context;

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$2200()Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$8;->val$ctx:Landroid/content/Context;

    const-string v1, "md_adv_sniff_saved"

    invoke-static {v0, v1}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {}, Lcom/arcai/netcut/MdAdvTools;->access$2300()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lcom/arcai/netcut/MdAdvTools$8;->val$ctx:Landroid/content/Context;

    const-string v0, "md_adv_error"

    invoke-static {p2, v0}, Lcom/arcai/netcut/MdAdvTools;->access$200(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-static {p1, p2}, Lcom/arcai/netcut/MdAdvTools;->access$1300(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
