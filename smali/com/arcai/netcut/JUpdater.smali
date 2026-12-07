.class public Lcom/arcai/netcut/JUpdater;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcai/netcut/JUpdater$ThreadInit;
    }
.end annotation


# instance fields
.field private m_Context:Lcom/arcai/netcut/UI/MainActivity2;

.field private m_nLastUpdateSuccessTime:J


# direct methods
.method public constructor <init>(Lcom/arcai/netcut/UI/MainActivity2;)V
    .locals 3

    const/4 v2, 0x4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x1

    iput-object p1, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x2

    const-wide/16 v0, 0x0

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/arcai/netcut/JUpdater;->m_nLastUpdateSuccessTime:J

    const/4 v2, 0x6

    new-instance p1, Lcom/arcai/netcut/JUpdater$ThreadInit;

    invoke-direct {p1, p0, p0}, Lcom/arcai/netcut/JUpdater$ThreadInit;-><init>(Lcom/arcai/netcut/JUpdater;Lcom/arcai/netcut/JUpdater;)V

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/arcai/netcut/JUpdater$ThreadInit;->start()V

    nop

    return-void

    const/4 v1, 0x2
.end method

.method private GetMacAddress()Ljava/lang/String;
    .locals 3

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod protection tool v2.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Lcom/arcai/netcut/UI/MainActivity2;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x4

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x5

    return-object v0

    const/4 v0, 0x5
.end method

.method private GetProductName()Ljava/lang/String;
    .locals 3

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/arcai/netcut/UI/MainActivity2;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x3

    const v1, 0x7f0d0088

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v2, 0x7

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x7

    return-object v0

    const/4 v0, 0x0
.end method

.method private GetVersion()Ljava/lang/String;
    .locals 2

    const/16 v0, 0x95

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    return-object v0

    const/4 v0, 0x1
.end method

.method private UpdateOneTime()V
    .locals 8

    const/4 v7, 0x2

    const-string v0, ""

    const/4 v1, 0x0

    :goto_0
    const/4 v7, 0x5

    if-nez v1, :cond_3

    invoke-direct {p0}, Lcom/arcai/netcut/JUpdater;->GetProductName()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    invoke-direct {p0}, Lcom/arcai/netcut/JUpdater;->GetVersion()Ljava/lang/String;

    move-result-object v3

    :goto_1
    const/4 v7, 0x1

    iget-object v4, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v7, 0x4

    invoke-static {v4}, Lcom/arcai/netcut/tools;->isWifiConnected(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v7, 0x5

    const/16 v4, 0xbb8

    const/4 v7, 0x3

    invoke-static {v4}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_1

    const/4 v3, 0x5

    :cond_0
    const/4 v7, 0x2

    invoke-direct {p0}, Lcom/arcai/netcut/JUpdater;->GetMacAddress()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x5

    invoke-static {v4}, Lcom/arcai/netcut/tools;->GetMd5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x3

    iget-object v5, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v7, 0x6

    invoke-virtual {p0, v5}, Lcom/arcai/netcut/JUpdater;->wifiIpAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x7

    if-nez v6, :cond_2

    const/4 v7, 0x3

    invoke-virtual {p0, v2, v3, v4}, Lcom/arcai/netcut/JUpdater;->Update(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v7, 0x4

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v7, 0x7

    iput-wide v1, p0, Lcom/arcai/netcut/JUpdater;->m_nLastUpdateSuccessTime:J

    :cond_1
    const/4 v7, 0x2

    move v1, v0

    move-object v0, v5

    :cond_2
    const/4 v7, 0x7

    const v2, 0xdbba0

    invoke-static {v2}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_0

    const/4 v7, 0x4

    :cond_3
    const/4 v7, 0x6

    return-void

    const/4 v0, 0x2
.end method

.method public static Url2Message(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    const/4 v3, 0x2

    invoke-direct {v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    new-instance v1, Lorg/apache/http/client/methods/HttpGet;

    const/4 v3, 0x4

    invoke-direct {v1, p0}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    const-string p0, ""

    :try_start_0
    invoke-interface {v0, v1}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    const/4 v3, 0x1

    const-string v1, "Praeda"

    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    const/4 v3, 0x0

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v0

    const/4 v3, 0x7

    invoke-static {v0}, Lcom/arcai/netcut/JUpdater;->convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const/4 v3, 0x3

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-object p0, v1

    move-object p0, v1

    :catch_1
    :cond_0
    const/4 v3, 0x3

    return-object p0

    const/4 v2, 0x5
.end method

.method static synthetic access$000(Lcom/arcai/netcut/JUpdater;)Lcom/arcai/netcut/UI/MainActivity2;
    .locals 1

    const/4 v0, 0x6

    iget-object p0, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v0, 0x3

    return-object p0

    const/4 v0, 0x2
.end method

.method private static convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/io/BufferedReader;

    const/4 v4, 0x2

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/4 v4, 0x6

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_0
    :try_start_0
    const/4 v4, 0x4

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v4, 0x3

    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x6

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    const-string v2, "\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x2

    goto :goto_0

    const/4 v1, 0x2

    :cond_0
    :try_start_1
    const/4 v4, 0x3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v4, 0x3

    goto :goto_1

    const/4 v2, 0x0

    :catch_0
    move-exception p0

    const/4 v4, 0x4

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    const/4 v0, 0x5

    :catchall_0
    move-exception v0

    const/4 v4, 0x2

    goto :goto_2

    const/4 v1, 0x0

    :catch_1
    move-exception v0

    :try_start_2
    const/4 v4, 0x0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    const/4 v4, 0x4

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :goto_1
    const/4 v4, 0x5

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    const/4 v0, 0x5

    :goto_2
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    const/4 v4, 0x1

    goto :goto_3

    const/4 v2, 0x4

    :catch_2
    move-exception p0

    const/4 v4, 0x2

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_3
    throw v0
.end method

.method private doNewVersionUpdate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object p1, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v1, 0x3

    new-instance v0, Lcom/arcai/netcut/JUpdater$1;

    invoke-direct {v0, p0, p2}, Lcom/arcai/netcut/JUpdater$1;-><init>(Lcom/arcai/netcut/JUpdater;Ljava/lang/String;)V

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivity2;->runOnUiThread(Ljava/lang/Runnable;)V

    nop

    return-void

    const/4 v1, 0x2
.end method


# virtual methods
.method public ThreadInitRun()V
    .locals 7

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v6, 0x5

    iget-wide v2, p0, Lcom/arcai/netcut/JUpdater;->m_nLastUpdateSuccessTime:J

    const/4 v6, 0x2

    sub-long v4, v0, v2

    const/4 v6, 0x6

    const-wide/32 v0, 0x5265c00

    const-wide/32 v0, 0x5265c00

    const/4 v6, 0x4

    cmp-long v2, v4, v0

    const/4 v6, 0x4

    if-lez v2, :cond_0

    invoke-direct {p0}, Lcom/arcai/netcut/JUpdater;->UpdateOneTime()V

    const/4 v6, 0x6

    goto :goto_0

    const/4 v4, 0x7

    :cond_0
    const/4 v6, 0x3

    sub-long v2, v0, v4

    long-to-int v0, v2

    add-int/lit8 v0, v0, 0x32

    const/4 v6, 0x0

    invoke-static {v0}, Lcom/arcai/netcut/tools;->Sleep(I)V

    goto :goto_0

    const/4 v0, 0x7
.end method

.method public Update(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const/4 v5, 0x4

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x6

    const-string v2, "name="

    const/4 v5, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x6

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    const-string p1, ":version="

    const/4 v5, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    const-string p1, ":id="

    const/4 v5, 0x2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    const/4 p2, 0x2

    invoke-static {p1, p2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://www.arcai.com/netCut/Update3.php?query="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x5

    invoke-static {p1}, Lcom/arcai/netcut/JUpdater;->Url2Message(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x1

    new-instance p3, Ljava/lang/String;

    const/4 v5, 0x1

    invoke-static {p1, p2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    const/4 v5, 0x4

    invoke-direct {p3, p1}, Ljava/lang/String;-><init>([B)V

    const/4 v5, 0x1

    const-string p1, "\\r\\n"

    const/4 v1, -0x2

    const/4 v1, -0x1

    invoke-virtual {p3, p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x1

    array-length p3, p1

    const/4 v5, 0x3

    const/4 v1, 0x4

    if-ge p3, v1, :cond_0

    const/4 v5, 0x0

    return v0

    const/4 v4, 0x1

    :cond_0
    const/4 v5, 0x4

    new-instance p3, Ljava/lang/String;

    aget-object v1, p1, v0

    invoke-static {v1, p2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    const/4 v5, 0x5

    invoke-direct {p3, v1}, Ljava/lang/String;-><init>([B)V

    const-string v1, "Upgrade"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v1, 0x5

    const/4 v1, 0x1

    if-eqz p3, :cond_4

    new-instance p3, Ljava/lang/String;

    const/4 v5, 0x3

    aget-object p1, p1, v1

    invoke-static {p1, p2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    const/4 v5, 0x0

    invoke-direct {p3, p1}, Ljava/lang/String;-><init>([B)V

    const-string p1, "\\r\\n"

    const/4 v5, 0x2

    invoke-virtual {p3, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x0

    move p3, v0

    :goto_0
    const/4 v5, 0x6

    array-length v2, p1

    const/4 v5, 0x6

    if-ge p3, v2, :cond_3

    aget-object v2, p1, p3

    const-string v3, "\r"

    const/4 v5, 0x3

    const-string v4, ""

    const/4 v5, 0x2

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    const/4 v5, 0x3

    const-string v3, "\n"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    const/4 v5, 0x6

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x5

    array-length v3, v2

    const/4 v5, 0x2

    if-eq v3, p2, :cond_1

    return v0

    const/4 v4, 0x5

    :cond_1
    const/4 v5, 0x2

    aget-object v3, v2, v0

    aget-object v2, v2, v1

    const/4 v5, 0x1

    invoke-virtual {p0, v3, v2}, Lcom/arcai/netcut/JUpdater;->downFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x5

    if-eqz v4, :cond_2

    invoke-direct {p0, v3, v2}, Lcom/arcai/netcut/JUpdater;->doNewVersionUpdate(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    const/4 v5, 0x5

    add-int/lit8 p3, p3, 0x1

    const/4 v5, 0x0

    goto :goto_0

    const/4 v1, 0x3

    :cond_3
    return v1

    const/4 v0, 0x0

    :cond_4
    return v1

    const/4 v3, 0x2

    :catch_0
    const/4 v5, 0x3

    return v0

    const/4 v3, 0x1

    :catch_1
    const/4 v5, 0x4

    return v0

    const/4 v0, 0x1

    :catch_2
    return v0

    const/4 v0, 0x2
.end method

.method downFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    const/4 v8, 0x7

    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    const/4 v8, 0x3

    invoke-direct {v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>()V

    const/4 v8, 0x5

    new-instance v1, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v1, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    :try_start_0
    invoke-interface {v0, v1}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v0

    const/4 v8, 0x6

    invoke-interface {v0}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContentLength()J

    move-result-wide v1

    const/4 v8, 0x4

    invoke-interface {v0}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v0

    const/4 v8, 0x3

    const/4 v3, 0x0

    const/4 v8, 0x4

    if-eqz v0, :cond_2

    const/4 v8, 0x2

    new-instance v3, Ljava/io/File;

    const/4 v8, 0x1

    iget-object v4, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v4, p2}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x5

    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v8, 0x3

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v8, 0x0

    const/16 v3, 0x400

    const/4 v8, 0x4

    new-array v3, v3, [B

    const/4 v8, 0x3

    move v5, p1

    :goto_0
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v8, 0x3

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    const/4 v8, 0x2

    invoke-virtual {v4, v3, p1, v6}, Ljava/io/FileOutputStream;->write([BII)V

    add-int/2addr v5, v6

    goto :goto_0

    const/4 v0, 0x6

    :cond_0
    const/4 v8, 0x5

    int-to-long v5, v5

    cmp-long v0, v5, v1

    if-eqz v0, :cond_1

    return p1

    const/4 v5, 0x2

    :cond_1
    move-object v3, v4

    :cond_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    const/4 v8, 0x5

    const/4 v0, 0x1

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    const/4 v8, 0x2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chmod 755 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {v2, p2}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v8, 0x1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    const-string p2, "\n"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x3

    const/4 v1, 0x5

    invoke-static {p2, v0, v1}, Lcom/arcai/netcut/JProcessList;->RunCommand(Ljava/lang/String;ZI)Z

    move-result v1

    const/4 v8, 0x1

    if-nez v1, :cond_3

    const/4 v8, 0x4

    iget-object v1, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    iget-object v1, v1, Lcom/arcai/netcut/UI/MainActivity2;->netCutDriver:Lcom/arcai/netcut/JNetCutDriver;

    invoke-virtual {v1}, Lcom/arcai/netcut/JNetCutDriver;->onNoRoot()V

    invoke-static {p1, p2, v0}, Lcom/arcai/netcut/JProcessList;->RunCommand(ZLjava/lang/String;Z)Z
    :try_end_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    const/4 v2, 0x3

    :cond_3
    const/4 v8, 0x7

    return v0

    const/4 v1, 0x0

    :catch_0
    move-exception p2

    const/4 v8, 0x0

    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    const/4 v8, 0x7

    return p1

    const/4 v0, 0x2

    :catch_1
    move-exception p2

    const/4 v8, 0x4

    invoke-virtual {p2}, Lorg/apache/http/client/ClientProtocolException;->printStackTrace()V

    const/4 v8, 0x6

    return p1

    const/4 v5, 0x6
.end method

.method update(Ljava/lang/String;)V
    .locals 4

    const/4 v3, 0x2

    new-instance v0, Landroid/content/Intent;

    const/4 v3, 0x5

    const-string v1, "android.intent.action.VIEW"

    const/4 v3, 0x7

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    const/4 v3, 0x6

    invoke-virtual {v2, p1}, Lcom/arcai/netcut/UI/MainActivity2;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const/4 v3, 0x4

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x7

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const/4 v3, 0x2

    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {p1, v0}, Lcom/arcai/netcut/UI/MainActivity2;->startActivity(Landroid/content/Intent;)V

    const/4 v3, 0x3

    iget-object p1, p0, Lcom/arcai/netcut/JUpdater;->m_Context:Lcom/arcai/netcut/UI/MainActivity2;

    invoke-virtual {p1}, Lcom/arcai/netcut/UI/MainActivity2;->finish()V

    return-void

    const/4 v0, 0x1
.end method

.method protected wifiIpAddress(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const/4 v2, 0x1

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result p1

    const/4 v2, 0x3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    const/4 v2, 0x0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x4

    if-eqz v0, :cond_0

    const/4 v2, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result p1

    :cond_0
    const/4 v2, 0x0

    int-to-long v0, p1

    const/4 v2, 0x3

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p1

    const/4 v2, 0x4

    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p1

    :try_start_0
    invoke-static {p1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object p1

    const/4 v2, 0x5

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x6

    goto :goto_0

    const/4 v1, 0x0

    :catch_0
    const/4 v2, 0x0

    const/4 p1, 0x0

    :goto_0
    return-object p1

    const/4 v1, 0x3
.end method
