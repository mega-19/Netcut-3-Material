.class public Lcom/arcai/netcut/ProcessWithTimeout;
.super Ljava/lang/Thread;


# instance fields
.field private m_exitCode:I

.field private m_process:Ljava/lang/Process;


# direct methods
.method public constructor <init>(Ljava/lang/Process;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v1, 0x3

    const/high16 v0, -0x80000000

    const/4 v1, 0x2

    iput v0, p0, Lcom/arcai/netcut/ProcessWithTimeout;->m_exitCode:I

    const/4 v1, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/ProcessWithTimeout;->m_process:Ljava/lang/Process;

    nop

    return-void

    const/4 v1, 0x6
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/ProcessWithTimeout;->m_process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    move-result v0

    iput v0, p0, Lcom/arcai/netcut/ProcessWithTimeout;->m_exitCode:I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    nop

    return-void

    const/4 v1, 0x2
.end method

.method public waitForProcess(I)I
    .locals 3

    invoke-virtual {p0}, Lcom/arcai/netcut/ProcessWithTimeout;->start()V

    int-to-long v0, p1

    :try_start_0
    const/4 v2, 0x6

    invoke-virtual {p0, v0, v1}, Lcom/arcai/netcut/ProcessWithTimeout;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x2

    goto :goto_0

    const/4 v1, 0x0

    :catch_0
    invoke-virtual {p0}, Lcom/arcai/netcut/ProcessWithTimeout;->interrupt()V

    :goto_0
    iget p1, p0, Lcom/arcai/netcut/ProcessWithTimeout;->m_exitCode:I

    const/4 v2, 0x0

    return p1

    const/4 v0, 0x2
.end method
