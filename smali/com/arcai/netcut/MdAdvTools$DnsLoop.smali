.class final Lcom/arcai/netcut/MdAdvTools$DnsLoop;
.super Ljava/lang/Object;
.source "MdAdvTools.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdAdvTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DnsLoop"
.end annotation


# instance fields
.field private final proxy:Lcom/arcai/netcut/MdAdvTools$DnsProxy;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/MdAdvTools$DnsProxy;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/arcai/netcut/MdAdvTools$DnsLoop;->proxy:Lcom/arcai/netcut/MdAdvTools$DnsProxy;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/arcai/netcut/MdAdvTools$DnsLoop;->proxy:Lcom/arcai/netcut/MdAdvTools$DnsProxy;

    invoke-static {v0}, Lcom/arcai/netcut/MdAdvTools$DnsProxy;->access$2100(Lcom/arcai/netcut/MdAdvTools$DnsProxy;)V

    return-void
.end method
