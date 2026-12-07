.class public Lcom/arcai/netcut/MdSpeedTest;
.super Ljava/lang/Object;
.source "MdSpeedTest.java"


# static fields
.field private static final CONNECT_TIMEOUT_MS:I = 0x1770

.field private static final DOWNLOAD_LIMIT_BYTES:J = 0xb71b00L

.field private static final DOWNLOAD_LIMIT_MS:J = 0x2710L

.field private static final DOWNLOAD_URLS:[Ljava/lang/String;

.field private static final PING_HOSTS:[Ljava/lang/String;

.field private static final PING_PORTS:[I

.field private static final READ_TIMEOUT_MS:I = 0x4e20

.field static final STR_FAILED:I = 0x7f0d00b6

.field static final STR_RESULT:I = 0x7f0d00b5

.field static final STR_RUNNING:I = 0x7f0d00b4

.field static final STR_TITLE:I = 0x7f0d00b3

.field static final TAG:Ljava/lang/String; = "MdSpeedTest"

.field private static final UPLOAD_BYTES:I = 0x1e8480

.field private static final UPLOAD_URLS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 29
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "https://speed.cloudflare.com/__down?bytes=25000000"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "https://download.thinkbroadband.com/20MB.zip"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "https://speedtest.tele2.net/10MB.zip"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sput-object v1, Lcom/arcai/netcut/MdSpeedTest;->DOWNLOAD_URLS:[Ljava/lang/String;

    .line 34
    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "https://speed.cloudflare.com/__up"

    aput-object v2, v1, v3

    const-string v2, "https://speedtest.tele2.net/upload.php"

    aput-object v2, v1, v4

    sput-object v1, Lcom/arcai/netcut/MdSpeedTest;->UPLOAD_URLS:[Ljava/lang/String;

    .line 39
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "1.1.1.1"

    aput-object v1, v0, v3

    const-string v1, "8.8.8.8"

    aput-object v1, v0, v4

    const-string v1, "9.9.9.9"

    aput-object v1, v0, v5

    sput-object v0, Lcom/arcai/netcut/MdSpeedTest;->PING_HOSTS:[Ljava/lang/String;

    .line 40
    const/16 v0, 0x1bb

    const/16 v1, 0x35

    filled-new-array {v0, v1, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/arcai/netcut/MdSpeedTest;->PING_PORTS:[I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static measureAll()[Ljava/lang/String;
    .registers 13

    .line 74
    invoke-static {}, Lcom/arcai/netcut/MdSpeedTest;->measurePing()J

    move-result-wide v0

    .line 75
    invoke-static {}, Lcom/arcai/netcut/MdSpeedTest;->measureDownload()D

    move-result-wide v2

    .line 76
    invoke-static {}, Lcom/arcai/netcut/MdSpeedTest;->measureUpload()D

    move-result-wide v4

    .line 78
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ping="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " download="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " upload="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "MdSpeedTest"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    cmpg-double v10, v2, v8

    if-gtz v10, :cond_4a

    cmpg-double v10, v4, v8

    if-gtz v10, :cond_4a

    cmp-long v10, v0, v6

    if-gtz v10, :cond_4a

    .line 81
    const/4 v0, 0x0

    return-object v0

    .line 84
    :cond_4a
    const/4 v10, 0x3

    new-array v10, v10, [Ljava/lang/String;

    .line 85
    const-string v11, "\u2014"

    cmp-long v12, v0, v6

    if-lez v12, :cond_67

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_68

    :cond_67
    move-object v0, v11

    :goto_68
    const/4 v1, 0x0

    aput-object v0, v10, v1

    .line 86
    const-string v0, "%.2f Mbps"

    const/4 v6, 0x1

    cmpl-double v7, v2, v8

    if-lez v7, :cond_81

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v12, v6, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v12, v1

    invoke-static {v7, v0, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_82

    :cond_81
    move-object v2, v11

    :goto_82
    aput-object v2, v10, v6

    .line 87
    cmpl-double v2, v4, v8

    if-lez v2, :cond_96

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v2, v0, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    :cond_96
    const/4 v0, 0x2

    aput-object v11, v10, v0

    .line 88
    return-object v10
.end method

.method private static measureDownload()D
    .registers 10

    .line 123
    sget-object v0, Lcom/arcai/netcut/MdSpeedTest;->DOWNLOAD_URLS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    const-wide/16 v3, 0x0

    if-ge v2, v1, :cond_38

    aget-object v5, v0, v2

    .line 124
    invoke-static {v5}, Lcom/arcai/netcut/MdSpeedTest;->measureDownloadUrl(Ljava/lang/String;)D

    move-result-wide v6

    .line 125
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "download "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " -> "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v8, "MdSpeedTest"

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    cmpl-double v5, v6, v3

    if-lez v5, :cond_35

    .line 127
    return-wide v6

    .line 123
    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 130
    :cond_38
    return-wide v3
.end method

.method private static measureDownloadUrl(Ljava/lang/String;)D
    .registers 18

    .line 134
    nop

    .line 135
    nop

    .line 137
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :try_start_5
    new-instance v0, Ljava/net/URL;

    move-object/from16 v4, p0

    invoke-direct {v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/net/HttpURLConnection;
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_b5

    .line 139
    const/16 v0, 0x1770

    :try_start_15
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 140
    const/16 v0, 0x4e20

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 141
    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 142
    const-string v0, "Cache-Control"

    const-string v5, "no-cache"

    invoke-virtual {v4, v0, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v0, "User-Agent"

    const-string v5, "NetCut-Android"

    invoke-virtual {v4, v0, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->connect()V

    .line 146
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 147
    const/16 v5, 0xc8

    if-lt v0, v5, :cond_a6

    const/16 v5, 0x12c

    if-lt v0, v5, :cond_40

    goto/16 :goto_a6

    .line 151
    :cond_40
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 152
    const/16 v0, 0x4000

    new-array v0, v0, [B

    .line 153
    nop

    .line 154
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    move-wide v9, v7

    .line 156
    :goto_50
    invoke-virtual {v3, v0}, Ljava/io/InputStream;->read([B)I

    move-result v11

    .line 157
    if-gez v11, :cond_57

    .line 158
    goto :goto_6d

    .line 160
    :cond_57
    int-to-long v11, v11

    add-long/2addr v9, v11

    .line 161
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v11, v5

    .line 162
    const-wide/32 v13, 0xb71b00

    cmp-long v15, v9, v13

    if-gez v15, :cond_6d

    const-wide/16 v13, 0x2710

    cmp-long v15, v11, v13

    if-ltz v15, :cond_6c

    .line 163
    goto :goto_6d

    .line 165
    :cond_6c
    goto :goto_50

    .line 166
    :cond_6d
    :goto_6d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11
    :try_end_71
    .catchall {:try_start_15 .. :try_end_71} :catchall_ae

    sub-long/2addr v11, v5

    .line 167
    cmp-long v0, v9, v7

    if-lez v0, :cond_98

    cmp-long v0, v11, v7

    if-gtz v0, :cond_7b

    goto :goto_98

    .line 170
    :cond_7b
    long-to-double v0, v9

    long-to-double v5, v11

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v5

    const-wide v5, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double v1, v0, v5

    .line 175
    if-eqz v3, :cond_92

    .line 177
    :try_start_8d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_91

    .line 179
    goto :goto_92

    .line 178
    :catchall_91
    move-exception v0

    .line 181
    :cond_92
    :goto_92
    if-eqz v4, :cond_97

    .line 182
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 170
    :cond_97
    return-wide v1

    .line 168
    :cond_98
    :goto_98
    nop

    .line 175
    if-eqz v3, :cond_a0

    .line 177
    :try_start_9b
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_9f

    .line 179
    goto :goto_a0

    .line 178
    :catchall_9f
    move-exception v0

    .line 181
    :cond_a0
    :goto_a0
    if-eqz v4, :cond_a5

    .line 182
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 168
    :cond_a5
    return-wide v1

    .line 148
    :cond_a6
    :goto_a6
    nop

    .line 175
    nop

    .line 181
    if-eqz v4, :cond_ad

    .line 182
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 148
    :cond_ad
    return-wide v1

    .line 171
    :catchall_ae
    move-exception v0

    move-object/from16 v16, v4

    move-object v4, v3

    move-object/from16 v3, v16

    goto :goto_b7

    :catchall_b5
    move-exception v0

    move-object v4, v3

    .line 172
    :goto_b7
    :try_start_b7
    const-string v5, "MdSpeedTest"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "download failed: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cf
    .catchall {:try_start_b7 .. :try_end_cf} :catchall_dd

    .line 173
    nop

    .line 175
    if-eqz v4, :cond_d7

    .line 177
    :try_start_d2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_d5
    .catchall {:try_start_d2 .. :try_end_d5} :catchall_d6

    .line 179
    goto :goto_d7

    .line 178
    :catchall_d6
    move-exception v0

    .line 181
    :cond_d7
    :goto_d7
    if-eqz v3, :cond_dc

    .line 182
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 173
    :cond_dc
    return-wide v1

    .line 175
    :catchall_dd
    move-exception v0

    move-object v1, v0

    if-eqz v4, :cond_e6

    .line 177
    :try_start_e1
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_e5

    .line 179
    goto :goto_e6

    .line 178
    :catchall_e5
    move-exception v0

    .line 181
    :cond_e6
    :goto_e6
    if-eqz v3, :cond_eb

    .line 182
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 184
    :cond_eb
    goto :goto_ed

    :goto_ec
    throw v1

    :goto_ed
    goto :goto_ec
.end method

.method private static measurePing()J
    .registers 13

    .line 92
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sget-object v2, Lcom/arcai/netcut/MdSpeedTest;->PING_HOSTS:[Ljava/lang/String;

    array-length v2, v2

    const-wide/16 v3, -0x1

    if-ge v1, v2, :cond_88

    .line 93
    nop

    .line 94
    const/4 v2, 0x0

    :goto_b
    const/4 v5, 0x3

    const-wide/16 v6, 0x0

    if-ge v2, v5, :cond_7f

    .line 95
    nop

    .line 97
    const/4 v5, 0x0

    :try_start_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 98
    new-instance v10, Ljava/net/Socket;

    invoke-direct {v10}, Ljava/net/Socket;-><init>()V
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_44

    .line 99
    :try_start_1b
    new-instance v5, Ljava/net/InetSocketAddress;

    sget-object v11, Lcom/arcai/netcut/MdSpeedTest;->PING_HOSTS:[Ljava/lang/String;

    aget-object v11, v11, v1

    sget-object v12, Lcom/arcai/netcut/MdSpeedTest;->PING_PORTS:[I

    aget v12, v12, v1

    invoke-direct {v5, v11, v12}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v11, 0xbb8

    invoke-virtual {v10, v5, v11}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 100
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11
    :try_end_31
    .catchall {:try_start_1b .. :try_end_31} :catchall_42

    sub-long/2addr v11, v8

    .line 101
    cmp-long v5, v3, v6

    if-ltz v5, :cond_3a

    cmp-long v5, v11, v3

    if-gez v5, :cond_3b

    .line 102
    :cond_3a
    move-wide v3, v11

    .line 107
    :cond_3b
    nop

    .line 109
    :try_start_3c
    invoke-virtual {v10}, Ljava/net/Socket;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    .line 111
    :goto_3f
    goto :goto_73

    .line 110
    :catchall_40
    move-exception v5

    goto :goto_3f

    .line 104
    :catchall_42
    move-exception v5

    goto :goto_47

    :catchall_44
    move-exception v6

    move-object v10, v5

    move-object v5, v6

    .line 105
    :goto_47
    :try_start_47
    const-string v6, "MdSpeedTest"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ping "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/arcai/netcut/MdSpeedTest;->PING_HOSTS:[Ljava/lang/String;

    aget-object v8, v8, v1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " attempt failed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6d
    .catchall {:try_start_47 .. :try_end_6d} :catchall_76

    .line 107
    if-eqz v10, :cond_73

    .line 109
    :try_start_6f
    invoke-virtual {v10}, Ljava/net/Socket;->close()V
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_40

    goto :goto_3f

    .line 94
    :cond_73
    :goto_73
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 107
    :catchall_76
    move-exception v0

    if-eqz v10, :cond_7e

    .line 109
    :try_start_79
    invoke-virtual {v10}, Ljava/net/Socket;->close()V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_7d

    .line 111
    goto :goto_7e

    .line 110
    :catchall_7d
    move-exception v1

    .line 113
    :cond_7e
    :goto_7e
    throw v0

    .line 115
    :cond_7f
    cmp-long v2, v3, v6

    if-lez v2, :cond_84

    .line 116
    return-wide v3

    .line 92
    :cond_84
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 119
    :cond_88
    return-wide v3
.end method

.method private static measureUpload()D
    .registers 10

    .line 188
    sget-object v0, Lcom/arcai/netcut/MdSpeedTest;->UPLOAD_URLS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    const-wide/16 v3, 0x0

    if-ge v2, v1, :cond_38

    aget-object v5, v0, v2

    .line 189
    invoke-static {v5}, Lcom/arcai/netcut/MdSpeedTest;->measureUploadUrl(Ljava/lang/String;)D

    move-result-wide v6

    .line 190
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "upload "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " -> "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v8, "MdSpeedTest"

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    cmpl-double v5, v6, v3

    if-lez v5, :cond_35

    .line 192
    return-wide v6

    .line 188
    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 195
    :cond_38
    return-wide v3
.end method

.method private static measureUploadUrl(Ljava/lang/String;)D
    .registers 13

    .line 199
    nop

    .line 200
    nop

    .line 202
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 203
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_a7

    .line 204
    const/16 v3, 0x1770

    :try_start_12
    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 205
    const/16 v3, 0x4e20

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 206
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 207
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 208
    const-string v4, "POST"

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 209
    const v4, 0x1e8480

    invoke-virtual {p0, v4}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 210
    const-string v5, "Content-Type"

    const-string v6, "application/octet-stream"

    invoke-virtual {p0, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    const-string v5, "User-Agent"

    const-string v6, "NetCut-Android"

    invoke-virtual {p0, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->connect()V

    .line 214
    const/16 v5, 0x4000

    new-array v6, v5, [B

    .line 215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 216
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9
    :try_end_4a
    .catchall {:try_start_12 .. :try_end_4a} :catchall_a3

    .line 217
    const/4 v10, 0x0

    .line 218
    :goto_4b
    if-ge v10, v4, :cond_58

    .line 219
    sub-int v11, v4, v10

    :try_start_4f
    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 220
    invoke-virtual {v9, v6, v3, v11}, Ljava/io/OutputStream;->write([BII)V

    .line 221
    add-int/2addr v10, v11

    .line 222
    goto :goto_4b

    .line 223
    :cond_58
    invoke-virtual {v9}, Ljava/io/OutputStream;->flush()V

    .line 224
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_5e
    .catchall {:try_start_4f .. :try_end_5e} :catchall_a1

    .line 225
    nop

    .line 227
    :try_start_5f
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 228
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4
    :try_end_67
    .catchall {:try_start_5f .. :try_end_67} :catchall_a3

    sub-long/2addr v4, v7

    .line 229
    const/16 v2, 0xc8

    if-lt v3, v2, :cond_99

    const/16 v2, 0x12c

    if-lt v3, v2, :cond_71

    goto :goto_99

    .line 232
    :cond_71
    if-lez v10, :cond_91

    const-wide/16 v2, 0x0

    cmp-long v6, v4, v2

    if-gtz v6, :cond_7a

    goto :goto_91

    .line 235
    :cond_7a
    int-to-double v0, v10

    long-to-double v2, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    const-wide v2, 0x3f80624dd2f1a9fcL    # 0.008

    mul-double v0, v0, v2

    .line 240
    nop

    .line 246
    if-eqz p0, :cond_90

    .line 247
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 235
    :cond_90
    return-wide v0

    .line 233
    :cond_91
    :goto_91
    nop

    .line 240
    nop

    .line 246
    if-eqz p0, :cond_98

    .line 247
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 233
    :cond_98
    return-wide v0

    .line 230
    :cond_99
    :goto_99
    nop

    .line 240
    nop

    .line 246
    if-eqz p0, :cond_a0

    .line 247
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 230
    :cond_a0
    return-wide v0

    .line 236
    :catchall_a1
    move-exception v2

    goto :goto_ab

    :catchall_a3
    move-exception v3

    move-object v9, v2

    move-object v2, v3

    goto :goto_ab

    :catchall_a7
    move-exception p0

    move-object v9, v2

    move-object v2, p0

    move-object p0, v9

    .line 237
    :goto_ab
    :try_start_ab
    const-string v3, "MdSpeedTest"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "upload failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c3
    .catchall {:try_start_ab .. :try_end_c3} :catchall_d1

    .line 238
    nop

    .line 240
    if-eqz v9, :cond_cb

    .line 242
    :try_start_c6
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_ca

    .line 244
    goto :goto_cb

    .line 243
    :catchall_ca
    move-exception v2

    .line 246
    :cond_cb
    :goto_cb
    if-eqz p0, :cond_d0

    .line 247
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 238
    :cond_d0
    return-wide v0

    .line 240
    :catchall_d1
    move-exception v0

    if-eqz v9, :cond_d9

    .line 242
    :try_start_d4
    invoke-virtual {v9}, Ljava/io/OutputStream;->close()V
    :try_end_d7
    .catchall {:try_start_d4 .. :try_end_d7} :catchall_d8

    .line 244
    goto :goto_d9

    .line 243
    :catchall_d8
    move-exception v1

    .line 246
    :cond_d9
    :goto_d9
    if-eqz p0, :cond_de

    .line 247
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 249
    :cond_de
    goto :goto_e0

    :goto_df
    throw v0

    :goto_e0
    goto :goto_df
.end method

.method public static start(Landroid/content/Context;)V
    .registers 5

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start ctx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MdSpeedTest"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    if-nez p0, :cond_1b

    .line 51
    return-void

    .line 55
    :cond_1b
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v0, v2, :cond_2a

    .line 56
    new-instance v0, Landroid/app/ProgressDialog;

    const v2, 0x10302d1

    invoke-direct {v0, p0, v2}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;I)V

    goto :goto_2f

    .line 58
    :cond_2a
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 60
    :goto_2f
    const v2, 0x7f0d00b3

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 61
    const v2, 0x7f0d00b4

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 62
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 63
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 65
    :try_start_4b
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    .line 68
    goto :goto_55

    .line 66
    :catchall_4f
    move-exception v2

    .line 67
    const-string v3, "progress show failed"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    :goto_55
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/arcai/netcut/MdSpeedTask;

    invoke-direct {v2, p0, v0}, Lcom/arcai/netcut/MdSpeedTask;-><init>(Landroid/content/Context;Landroid/app/ProgressDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 71
    return-void
.end method
