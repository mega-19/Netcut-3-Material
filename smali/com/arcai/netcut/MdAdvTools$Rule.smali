.class final Lcom/arcai/netcut/MdAdvTools$Rule;
.super Ljava/lang/Object;
.source "MdAdvTools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdAdvTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Rule"
.end annotation


# instance fields
.field final ctx:Landroid/content/Context;

.field dayz:Z

.field dns:Z

.field final drv:Lcom/arcai/netcut/JNetCutDriver2;

.field gate:Z

.field inMs:I

.field final ip:Ljava/lang/String;

.field kbps:I

.field final mac:Ljava/lang/String;

.field final node:Lcom/arcai/netcut/JNetWorkNode2;

.field outMs:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/arcai/netcut/JNetCutDriver2;Lcom/arcai/netcut/JNetWorkNode2;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->drv:Lcom/arcai/netcut/JNetCutDriver2;

    iput-object p3, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->node:Lcom/arcai/netcut/JNetWorkNode2;

    iput-object p4, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->mac:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/arcai/netcut/JNetWorkNode2;->getIP()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/arcai/netcut/MdAdvTools;->access$2600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "\\d{1,3}(\\.\\d{1,3}){3}"

    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "0.0.0.0"

    :goto_0
    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$Rule;->ip:Ljava/lang/String;

    return-void
.end method
