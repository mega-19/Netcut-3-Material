.class Lcom/arcai/netcut/UI/MainActivityTabLayout$18;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcai/netcut/UI/MainActivityTabLayout;->Quit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;


# direct methods
.method constructor <init>(Lcom/arcai/netcut/UI/MainActivityTabLayout;)V
    .locals 1

    iput-object p1, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$18;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    const/4 v0, 0x3
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$18;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$18;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    iget-object v0, v0, Lcom/arcai/netcut/UI/MainActivityTabLayout;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver2;

    invoke-virtual {v0}, Lcom/arcai/netcut/JNetCutDriver2;->Finish()V

    :cond_0
    iget-object v0, p0, Lcom/arcai/netcut/UI/MainActivityTabLayout$18;->this$0:Lcom/arcai/netcut/UI/MainActivityTabLayout;

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivityTabLayout;->finish()V

    const-string v0, "netcut"

    const/4 v2, 0x7

    const-string v1, "quit"

    const/4 v2, 0x0

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x6

    const/4 v0, 0x0

    const/4 v2, 0x6

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    nop

    return-void

    const/4 v1, 0x1
.end method
