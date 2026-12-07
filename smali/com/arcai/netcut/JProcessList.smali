.class public Lcom/arcai/netcut/JProcessList;
.super Ljava/lang/Object;


# instance fields
.field public m_nPid:I

.field public m_sUsername:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    nop

    return-void

    const/4 v0, 0x0
.end method

.method private static GetDetails(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/proc/"

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    const/4 v2, 0x5

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcai/netcut/tools;->ReadFile2String(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x5

    return-object p0

    const/4 v1, 0x7
.end method

.method private static GetExePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v2, 0x5

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/proc/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    const-string p0, "/exe"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x3

    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x5

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    goto :goto_0

    const/4 v1, 0x5

    :catch_0
    move-object p0, v0

    :goto_0
    const/4 v2, 0x6

    return-object p0

    const/4 v0, 0x4
.end method

.method public static GetFileLastChangedTime(Ljava/lang/String;)J
    .locals 3

    const/4 v2, 0x2

    new-instance v0, Ljava/io/File;

    const/4 v2, 0x5

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x6

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    const/4 v2, 0x2

    return-wide v0

    const/4 v0, 0x7
.end method

.method public static GetProcess(Ljava/lang/String;)I
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    const/4 v7, 0x7

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/File;

    const/4 v7, 0x6

    const-string v2, "/proc"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x3

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const/4 v7, 0x3

    const/4 v2, 0x0

    array-length v3, v1

    const/4 v7, 0x3

    move v4, v2

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    const/4 v7, 0x4

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    const/4 v7, 0x7

    if-eqz v6, :cond_0

    const/4 v7, 0x5

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    invoke-static {v6}, Lcom/arcai/netcut/JProcessList;->isDigi(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x7

    if-eqz v6, :cond_0

    const/4 v7, 0x0

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x3

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    const/4 v7, 0x1

    goto :goto_0

    const/4 v3, 0x1

    :cond_1
    :goto_1
    const/4 v7, 0x5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v7, 0x3

    if-ge v2, v1, :cond_3

    const/4 v7, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v7, 0x1

    const-string v3, "cmdline"

    invoke-static {v1, v3}, Lcom/arcai/netcut/JProcessList;->GetDetails(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x6

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v7, 0x7

    if-eqz v3, :cond_2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/4 v7, 0x0

    return p0

    const/4 v1, 0x0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    const/4 v7, 0x6

    :cond_3
    const/4 v7, 0x6

    const/4 p0, -0x1

    const/4 v7, 0x6

    return p0

    const/4 v1, 0x5
.end method

.method public static GetProcessArray(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/arcai/netcut/JProcess;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    const/4 v10, 0x5

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, 0x2

    new-instance v2, Ljava/io/File;

    const-string v3, "/proc"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v10, 0x6

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    const/4 v10, 0x1

    const/4 v3, 0x0

    const/4 v10, 0x1

    array-length v4, v2

    const/4 v10, 0x2

    move v5, v3

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v2, v5

    const/4 v10, 0x0

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    const/4 v10, 0x4

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x4

    invoke-static {v7}, Lcom/arcai/netcut/JProcessList;->isDigi(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v10, 0x5

    const/16 v8, 0x48

    if-le v7, v8, :cond_0

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v5, v5, 0x1

    const/4 v10, 0x2

    goto :goto_0

    const/4 v2, 0x1

    :cond_1
    const/4 v10, 0x5

    move v2, v3

    move v2, v3

    :goto_1
    const/4 v10, 0x6

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v10, 0x5

    if-ge v2, v4, :cond_4

    const/4 v10, 0x6

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const/4 v10, 0x2

    check-cast v4, Ljava/lang/String;

    const/4 v10, 0x0

    const-string v5, "cmdline"

    invoke-static {v4, v5}, Lcom/arcai/netcut/JProcessList;->GetDetails(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v10, 0x6

    invoke-virtual {v5, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v10, 0x7

    if-eqz v6, :cond_3

    new-instance v6, Lcom/arcai/netcut/JProcess;

    invoke-direct {v6}, Lcom/arcai/netcut/JProcess;-><init>()V

    const/4 v10, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v10, 0x7

    iput v4, v6, Lcom/arcai/netcut/JProcess;->m_nPID:I

    const/4 v10, 0x5

    iget v4, v6, Lcom/arcai/netcut/JProcess;->m_nPID:I

    const/4 v10, 0x2

    invoke-static {v4}, Lcom/arcai/netcut/JProcessList;->GetProcessRunTimebyID(I)J

    move-result-wide v7

    const/4 v10, 0x5

    iput-wide v7, v6, Lcom/arcai/netcut/JProcess;->m_nDurationTime:J

    const/4 v10, 0x0

    iget v4, v6, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-static {v4}, Lcom/arcai/netcut/JProcessList;->GetProcessStartTimebyID(I)J

    move-result-wide v7

    const/4 v10, 0x0

    iput-wide v7, v6, Lcom/arcai/netcut/JProcess;->m_nStartTime:J

    iput-object v5, v6, Lcom/arcai/netcut/JProcess;->m_sCmdLine:Ljava/lang/String;

    iget v4, v6, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-static {v4}, Lcom/arcai/netcut/JProcessList;->GetProcessUsernameByID(I)I

    move-result v4

    iput v4, v6, Lcom/arcai/netcut/JProcess;->m_nUID:I

    iget-wide v4, v6, Lcom/arcai/netcut/JProcess;->m_nStartTime:J

    const/4 v10, 0x2

    invoke-static {p0}, Lcom/arcai/netcut/JProcessList;->GetFileLastChangedTime(Ljava/lang/String;)J

    move-result-wide v7

    const/4 v10, 0x7

    cmp-long v9, v4, v7

    const/4 v10, 0x3

    if-gez v9, :cond_2

    const/4 v4, 0x4

    const/4 v4, 0x1

    iput-boolean v4, v6, Lcom/arcai/netcut/JProcess;->m_bDeleted:Z

    goto :goto_2

    const/4 v1, 0x1

    :cond_2
    const/4 v10, 0x3

    iput-boolean v3, v6, Lcom/arcai/netcut/JProcess;->m_bDeleted:Z

    :goto_2
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    const/4 v10, 0x5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    const/4 v5, 0x1

    :cond_4
    const/4 v10, 0x1

    return-object v0

    const/4 v1, 0x3
.end method

.method public static GetProcessPS(Ljava/lang/String;)Lcom/arcai/netcut/JProcessList;
    .locals 4

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "ps"

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    const/4 v3, 0x5

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/4 v3, 0x0

    const/16 v0, 0x400

    invoke-direct {v1, v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    const/4 v1, 0x2

    :cond_1
    invoke-virtual {v0, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "^([^\\s]+)\\s+(\\d+)\\s+"

    const/4 v3, 0x6

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x7

    if-eqz v2, :cond_0

    new-instance p0, Lcom/arcai/netcut/JProcessList;

    const/4 v3, 0x7

    invoke-direct {p0}, Lcom/arcai/netcut/JProcessList;-><init>()V

    const/4 v3, 0x7

    const/4 v1, 0x1

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    iput-object v1, p0, Lcom/arcai/netcut/JProcessList;->m_sUsername:Ljava/lang/String;

    const/4 v1, 0x2

    const/4 v3, 0x3

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x3

    iput v0, p0, Lcom/arcai/netcut/JProcessList;->m_nPid:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x6

    return-object p0

    const/4 v0, 0x7

    :catch_0
    move-exception p0

    const/4 v3, 0x2

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    const/4 p0, 0x6

    const/4 p0, 0x0

    return-object p0

    const/4 v2, 0x0
.end method

.method public static GetProcessRunTimebyID(I)J
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x4

    const-string v1, "/proc/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v7, 0x7

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/cmdline"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v7, 0x1

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    const/4 v7, 0x7

    sub-long v5, v1, v3

    return-wide v5

    const/4 v2, 0x6
.end method

.method public static GetProcessStartTimebyID(I)J
    .locals 3

    const/4 v2, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x6

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/proc/"

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/cmdline"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    const/4 v2, 0x0

    return-wide v0

    const/4 v2, 0x2
.end method

.method public static GetProcessUsernameByID(I)I
    .locals 2

    const/4 v1, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    const-string v0, "status"

    invoke-static {p0, v0}, Lcom/arcai/netcut/JProcessList;->GetDetails(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x3

    const-string v0, "\\nUid:[\\t\\s]+(\\d+)[\\t\\s]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const/4 v1, 0x6

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x3

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x4

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/4 v1, 0x0

    return p0

    const/4 v1, 0x2

    :cond_0
    const/4 v1, 0x4

    const/4 p0, -0x1

    const/4 v1, 0x2

    return p0

    const/4 v1, 0x3
.end method

.method public static IsRunning(I)Z
    .locals 4

    const/4 v3, 0x5

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x5

    const-string v2, "/proc/"

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x1

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v3, 0x3

    return p0

    const/4 v2, 0x2
.end method

.method public static KillProcess(I)Z
    .locals 5

    const/4 v4, 0x2

    const/4 v0, 0x1

    const/16 v1, 0x48

    const/4 v4, 0x1

    if-gt p0, v1, :cond_0

    return v0

    const/4 v3, 0x0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "kill "

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    const/4 v4, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x6

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v4, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x2

    const-string v3, "kill -9 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    const-string v3, "\n"

    const/4 v4, 0x2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    invoke-static {v0, v1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x3

    const-string v3, "kill "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    invoke-static {v2, v1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v4, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "kill -9 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    const-string v3, "\n"

    const/4 v4, 0x2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    invoke-static {v2, v1, v2}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v4, 0x7

    invoke-static {p0}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result p0

    const/4 v4, 0x3

    xor-int/2addr p0, v0

    return p0

    const/4 v0, 0x1
.end method

.method public static KillProcess(Lcom/arcai/netcut/JProcess;)Z
    .locals 7

    const/4 v6, 0x7

    iget v0, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    const/4 v6, 0x1

    const/4 v1, 0x1

    const/16 v2, 0x48

    const/4 v6, 0x0

    if-gt v0, v2, :cond_0

    return v1

    const/4 v5, 0x5

    :cond_0
    const/4 v6, 0x2

    iget v0, p0, Lcom/arcai/netcut/JProcess;->m_nUID:I

    const/16 v2, 0x320

    const/4 v3, 0x5

    const/4 v3, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    if-eqz v0, :cond_4

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/4 v6, 0x6

    iget v5, p0, Lcom/arcai/netcut/JProcess;->m_nUID:I

    const/4 v6, 0x5

    if-eq v0, v5, :cond_1

    goto :goto_2

    const/4 v1, 0x0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x4

    const-string v5, "kill "

    const/4 v6, 0x0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v6, 0x7

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x1

    invoke-static {v4, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v6, 0x3

    move v0, v4

    move v0, v4

    :goto_0
    const/4 v6, 0x1

    if-ge v0, v3, :cond_3

    invoke-static {v2}, Lcom/arcai/netcut/tools;->Sleep(I)V

    const/4 v6, 0x2

    iget v5, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    const/4 v6, 0x7

    invoke-static {v5}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result v5

    const/4 v6, 0x4

    if-nez v5, :cond_2

    const/4 v6, 0x7

    goto :goto_1

    const/4 v0, 0x6

    :cond_2
    add-int/lit8 v0, v0, 0x1

    const/4 v6, 0x0

    goto :goto_0

    const/4 v6, 0x1

    :cond_3
    :goto_1
    const/4 v6, 0x4

    iget v0, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result v0

    const/4 v6, 0x7

    if-eqz v0, :cond_7

    const/4 v6, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "kill -9 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    const/4 v6, 0x6

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x6

    invoke-static {v4, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    const/4 v6, 0x0

    goto :goto_5

    const/4 v4, 0x5

    :cond_4
    :goto_2
    const/4 v6, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "kill "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x6

    invoke-static {v1, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    :goto_3
    const/4 v6, 0x3

    if-ge v4, v3, :cond_6

    invoke-static {v2}, Lcom/arcai/netcut/tools;->Sleep(I)V

    const/4 v6, 0x0

    iget v0, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result v0

    const/4 v6, 0x5

    if-nez v0, :cond_5

    const/4 v6, 0x3

    goto :goto_4

    const/4 v6, 0x3

    :cond_5
    const/4 v6, 0x1

    add-int/lit8 v4, v4, 0x1

    const/4 v6, 0x7

    goto :goto_3

    const/4 v5, 0x2

    :cond_6
    :goto_4
    const/4 v6, 0x5

    iget v0, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    invoke-static {v0}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result v0

    const/4 v6, 0x7

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "kill -9 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x7

    iget v2, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    const/4 v6, 0x2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    const/4 v6, 0x2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x2

    invoke-static {v1, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z

    :cond_7
    :goto_5
    const/4 v6, 0x4

    const/16 v0, 0x32

    const/4 v6, 0x5

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    iget p0, p0, Lcom/arcai/netcut/JProcess;->m_nPID:I

    const/4 v6, 0x4

    invoke-static {p0}, Lcom/arcai/netcut/JProcessList;->IsRunning(I)Z

    move-result p0

    const/4 v6, 0x1

    xor-int/2addr p0, v1

    return p0

    const/4 v1, 0x2
.end method

.method public static RunCommand(Ljava/lang/String;ZI)Z
    .locals 6

    const/4 v5, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    const/4 v5, 0x3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v5, 0x3

    const-string v3, "su"

    const/4 v5, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    new-instance v3, Ljava/io/DataOutputStream;

    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v3, p0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const/4 v5, 0x7

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    const/4 v5, 0x4

    if-eqz p1, :cond_1

    const-string p0, "exit\n"

    const/4 v5, 0x4

    invoke-virtual {v3, p0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const/4 v5, 0x7

    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    const/4 v5, 0x1

    new-instance p0, Lcom/arcai/netcut/ProcessWithTimeout;

    const/4 v5, 0x4

    invoke-direct {p0, v2}, Lcom/arcai/netcut/ProcessWithTimeout;-><init>(Ljava/lang/Process;)V

    mul-int/lit16 p2, p2, 0x3e8

    const/4 v5, 0x3

    invoke-virtual {p0, p2}, Lcom/arcai/netcut/ProcessWithTimeout;->waitForProcess(I)I

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 p1, -0x80000000

    if-ne p0, p1, :cond_0

    return v1

    const/4 v4, 0x1

    :cond_0
    const/4 v5, 0x0

    return v0

    const/4 v3, 0x3

    :cond_1
    const/4 v5, 0x4

    move v1, v0

    move v1, v0

    goto :goto_0

    const/4 v4, 0x6

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    const/4 v5, 0x6

    goto :goto_0

    const/4 v2, 0x4

    :catch_1
    move-exception p0

    const/4 v5, 0x5

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 v5, 0x0

    const-wide/16 p0, 0x64

    const-wide/16 p0, 0x64

    :try_start_1
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    const/4 v5, 0x4

    goto :goto_1

    const/4 v5, 0x6

    :catch_2
    move-exception p0

    const/4 v5, 0x6

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    return v1

    const/4 v3, 0x2
.end method

.method public static RunCommand(ZLjava/lang/String;Z)Z
    .locals 4

    const/4 v3, 0x7

    const/4 v0, 0x0

    const/4 v3, 0x6

    if-nez p0, :cond_0

    :try_start_0
    const/4 v3, 0x3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    const/4 v3, 0x6

    const-string v1, "sh"

    invoke-virtual {p0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    const/4 v3, 0x1

    goto :goto_0

    const/4 v2, 0x6

    :catch_0
    move-exception p0

    goto :goto_1

    const/4 v3, 0x4

    :catch_1
    move-exception p0

    const/4 v3, 0x7

    goto :goto_2

    const/4 v2, 0x2

    :catch_2
    move-exception p0

    goto :goto_3

    const/4 v0, 0x4

    :cond_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    const/4 v3, 0x7

    const-string v1, "su"

    invoke-virtual {p0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    :goto_0
    new-instance v1, Ljava/io/DataOutputStream;

    const/4 v3, 0x4

    invoke-virtual {p0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    const/4 v3, 0x5

    if-eqz p2, :cond_1

    const/4 v3, 0x1

    const-string p1, "exit\n"

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const/4 v3, 0x7

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    const/4 v3, 0x3

    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    const/4 v0, 0x6

    const/4 v0, 0x1

    const/4 v3, 0x5

    goto :goto_4

    const/4 v2, 0x0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    const/4 v3, 0x2

    goto :goto_4

    const/4 v3, 0x0

    :goto_2
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    const/4 v3, 0x3

    goto :goto_4

    const/4 v2, 0x7

    :goto_3
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_4
    const/4 v3, 0x7

    const-wide/16 p0, 0x64

    :try_start_1
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_5

    const/4 v2, 0x3

    :catch_3
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_5
    return v0

    const/4 v1, 0x7
.end method

.method public static RunCommand2(ZLjava/lang/String;Z)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v4, 0x1

    if-nez p0, :cond_0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    const-string v1, "sh"

    const/4 v4, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    const/4 v4, 0x2

    goto :goto_0

    const/4 v1, 0x3

    :catch_0
    move-exception p0

    goto :goto_2

    const/4 v0, 0x7

    :catch_1
    move-exception p0

    const/4 v4, 0x2

    goto :goto_3

    const/4 v4, 0x0

    :catch_2
    move-exception p0

    const/4 v4, 0x2

    goto :goto_4

    const/4 v3, 0x3

    :cond_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    const/4 v4, 0x0

    const-string v1, "su"

    invoke-virtual {p0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    :goto_0
    const/4 v4, 0x0

    new-instance v1, Ljava/io/DataOutputStream;

    const/4 v4, 0x5

    invoke-virtual {p0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/4 v4, 0x1

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {p0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    const/4 v4, 0x1

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "<ERROR>"

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_1
    const/4 v4, 0x2

    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    if-eqz v2, :cond_1

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    const/4 v0, 0x3

    :cond_1
    const/4 v4, 0x2

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v4, 0x1

    const-string v2, "</ERROR>"

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v4, 0x5

    if-eqz p2, :cond_2

    const/4 v4, 0x4

    const-string p1, "exit\n"

    const/4 v4, 0x6

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    const/4 v4, 0x3

    const/4 v0, 0x1

    const/4 v4, 0x6

    goto :goto_5

    const/4 v0, 0x7

    :goto_2
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_5

    const/4 v2, 0x4

    :goto_3
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    const/4 v4, 0x1

    goto :goto_5

    const/4 v1, 0x6

    :goto_4
    const/4 v4, 0x3

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_5
    const/4 v4, 0x1

    const-wide/16 p0, 0x64

    :try_start_1
    const/4 v4, 0x4

    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_6

    const/4 v0, 0x5

    :catch_3
    move-exception p0

    const/4 v4, 0x5

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_6
    const/4 v4, 0x6

    return v0

    const/4 v3, 0x5
.end method

.method public static RunService(ZLjava/lang/String;Z)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    const/4 v6, 0x1

    const-string v1, "sh"

    invoke-virtual {p0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    goto :goto_0

    const/4 v3, 0x2

    :catch_0
    move-exception p0

    goto :goto_2

    const/4 v1, 0x3

    :catch_1
    move-exception p0

    const/4 v6, 0x2

    goto :goto_3

    const/4 v6, 0x7

    :catch_2
    move-exception p0

    const/4 v6, 0x2

    goto :goto_4

    const/4 v6, 0x5

    :cond_0
    const/4 v6, 0x5

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    const/4 v6, 0x2

    const-string v1, "su"

    invoke-virtual {p0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    :goto_0
    const/4 v6, 0x0

    invoke-virtual {p0}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const/4 v6, 0x6

    invoke-direct {v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/4 v6, 0x6

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-virtual {p0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    const/4 v6, 0x1

    invoke-direct {v1, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const/4 v6, 0x2

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    :goto_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x4

    if-eqz p1, :cond_1

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v6, 0x2

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v6, 0x7

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x3

    const-string v5, "Stdout: "

    const/4 v6, 0x5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v6, 0x1

    goto :goto_1

    const/4 v0, 0x6

    :cond_1
    if-eqz p2, :cond_2

    const-string p1, "exit\n"

    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    const/4 v6, 0x7

    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_5

    const/4 v4, 0x7

    :goto_2
    const/4 v6, 0x4

    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_5

    const/4 v0, 0x1

    :goto_3
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    const/4 v6, 0x4

    goto :goto_5

    const/4 v0, 0x6

    :goto_4
    const/4 v6, 0x2

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_5
    const/4 v6, 0x3

    const-wide/16 p0, 0x64

    const-wide/16 p0, 0x64

    :try_start_1
    const/4 v6, 0x3

    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_6

    const/4 v0, 0x2

    :catch_3
    move-exception p0

    const/4 v6, 0x3

    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_6
    return v0

    const/4 v6, 0x5
.end method

.method private static isDigi(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "\\d+"

    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0

    const/4 v1, 0x4
.end method
