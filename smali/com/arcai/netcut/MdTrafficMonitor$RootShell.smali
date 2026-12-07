.class final Lcom/arcai/netcut/MdTrafficMonitor$RootShell;
.super Ljava/lang/Object;
.source "MdTrafficMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcai/netcut/MdTrafficMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RootShell"
.end annotation


# instance fields
.field private closed:Z

.field private final marker:Ljava/lang/String;

.field private final p:Ljava/lang/Process;

.field private final r:Ljava/io/BufferedReader;

.field private final w:Ljava/io/BufferedWriter;


# direct methods
.method constructor <init>()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v1, "su"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->p:Ljava/lang/Process;

    .line 153
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->w:Ljava/io/BufferedWriter;

    .line 154
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->r:Ljava/io/BufferedReader;

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "__NC_MON_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "__"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->marker:Ljava/lang/String;

    .line 156
    const-string v0, "id"

    invoke-virtual {p0, v0}, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->exec(Ljava/lang/String;)Ljava/lang/String;

    .line 157
    return-void
.end method


# virtual methods
.method close()V
    .registers 3

    .line 180
    monitor-enter p0

    .line 181
    :try_start_1
    iget-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->closed:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_28

    if-eqz v0, :cond_e

    .line 183
    :try_start_5
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    .line 185
    goto :goto_c

    .line 184
    :catchall_b
    move-exception v0

    .line 186
    :goto_c
    :try_start_c
    monitor-exit p0

    return-void

    .line 188
    :cond_e
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->closed:Z
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_28

    .line 190
    :try_start_11
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->w:Ljava/io/BufferedWriter;

    const-string v1, "exit\n"

    invoke-virtual {v0, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->w:Ljava/io/BufferedWriter;

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->flush()V
    :try_end_1d
    .catchall {:try_start_11 .. :try_end_1d} :catchall_1e

    .line 193
    goto :goto_1f

    .line 192
    :catchall_1e
    move-exception v0

    .line 194
    :goto_1f
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_28

    .line 196
    :try_start_20
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_26

    .line 198
    goto :goto_27

    .line 197
    :catchall_26
    move-exception v0

    .line 199
    :goto_27
    return-void

    .line 194
    :catchall_28
    move-exception v0

    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    throw v0
.end method

.method declared-synchronized exec(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 160
    :try_start_1
    iget-boolean v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->closed:Z

    if-nez v0, :cond_66

    .line 163
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->w:Ljava/io/BufferedWriter;

    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 164
    iget-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->w:Ljava/io/BufferedWriter;

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 165
    iget-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->w:Ljava/io/BufferedWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "echo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->marker:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 166
    iget-object p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->w:Ljava/io/BufferedWriter;

    invoke-virtual {p1}, Ljava/io/BufferedWriter;->flush()V

    .line 167
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 169
    :goto_3b
    iget-object v0, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->r:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5b

    .line 170
    iget-object v1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->marker:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_51

    .line 171
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4f
    .catchall {:try_start_1 .. :try_end_4f} :catchall_6e

    monitor-exit p0

    return-object p1

    .line 173
    :cond_51
    :try_start_51
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3b

    .line 175
    :cond_5b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/arcai/netcut/MdTrafficMonitor$RootShell;->closed:Z

    .line 176
    new-instance p1, Ljava/io/IOException;

    const-string v0, "root shell terminated"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 161
    :cond_66
    new-instance p1, Ljava/io/IOException;

    const-string v0, "root shell closed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6e
    .catchall {:try_start_51 .. :try_end_6e} :catchall_6e

    .line 159
    :catchall_6e
    move-exception p1

    monitor-exit p0

    throw p1
.end method
