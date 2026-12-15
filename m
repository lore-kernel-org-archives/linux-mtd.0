Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAACA606A322
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sZLRfNLQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUkL8u6m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o2SohLfNPZ+Bt/39Mx6CkJ0VZotuCMWRWQaQzEId2QQ=; b=sZLRfNLQA8rOxBRwK/gVo4wBDN
	rq4FnwWROLDUvuEGl6K9RId+R4GyTWhP4dGKk2iRJIQKZwsunmIHa8j4+b+zIOxvWi3J68rMf3/1i
	a9bQnMp/AZ65QGzpnzmsYkMKq5k1GSJ5T34++fUfYVJXCxRCORxQPELzn2KjWMowHM4/agjfuGERL
	XceluB3yGPwCExSsxtlQETQPfvGwbin9AUihyVpxOx4XZ7zicYUGQ1uvuxQ7uInaFvzN0rz4TAG8e
	b8teEJ0Ih2UOj6E841s/qu801t4QYAWqDn99lvqScmKFX/TBCfKh9qWlHWSO+RWce4Mr+RSdxidva
	uvBu8/xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO8O-00000009wAg-2FGG;
	Tue, 15 Dec 2026 08:43:44 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO8L-00000009w8o-0CaR
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:43:42 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f3f8e00920so2904295ad.1
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 00:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324220; x=1797929020; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNydJ9vvpgWCAzo4tKP5vXohmqCjKvYdQRsaiZQUrRI=;
        b=BUkL8u6mBtzW+0/8qewy/X+VEAVrioUTszsqfrA7r0+Rg9RG0wbSRLFxGlUPiqFRcp
         IWEc/EyqOHXG5/wuSI89hpDkgRA2CM+miW/+U6c34zWovsSNLr94bVrrND/TdyAKNi9e
         +PoXbcf2l1zezziGzFY+Udf3kR6oHdOOkOYsCUWPboqPfXBL0Czic33a6uQXrWiv3SkE
         WCXyltSbRzZb6ng/PV/0IWWNzulFlKMSGyQzCO9ZP9Z023TTEPqt/3YkI961kKAi5DKI
         uYV8j3txiEcxHhLLXfZaZCc9BLAaBgeCBw0lgNNqdj3saiHz5NZZWOCKb8len/0le0cS
         gS+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324220; x=1797929020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNydJ9vvpgWCAzo4tKP5vXohmqCjKvYdQRsaiZQUrRI=;
        b=EMU/1SKFNjHJmf8vn7f00yZmCCPzVqUabV5zWzP4wjWv/5I+6rkIBqgw8dRnBGgDgd
         nDeXFgLV81BDhRs+i6SvdTueKGzCkPLklZmIydczFWF3FBS1RtTwX4NnDYBll11TKar1
         DigipdavkeYFXOzV6f7cNYZqTiZR9sszj5ITHZej/EMLqsKNpvQH29upCOo363uwWcih
         Y/y1WvLVYGGR7pjU/WvGX3eBq02w2F/N+QEXzvNXr9FBVHyr7YY1p73nxZejJVrNs8qy
         SaM0yoj9MV4Orx6RmrktEmJxPBguGG2WCERIA0flmVFUC/ephocMDO3o/j24X9McbpFt
         vYsQ==
X-Gm-Message-State: AB4q+uEkhnzVSFA+WamVqquuPQ1m1U4qA4U7SCbPJvQQJTTZpufflLQp
	e6waCw3amvDuMSVv1owZpMuySlXYZhcYs276U8G4V/GxWW9WY/Hw9tu6
X-Gm-Gg: AZFdTZfpC+E9mwm0elWDQGxrDHmaCDFqNWB7aKbwG8B6VRbIpi8x2fEnY0eVtanYg0r
	kt+xTAqcttMdZD9zfRYjelj6d6A3xe8giligPKWKr0bstYAsWqnBZpJ8EkmsPkeS2UmTUcUeiMv
	8y/aPFwz+l2tt+UOLBDO7jJepNFby7pQpb/NsDGGoIiEVdw8wAVVRzWHlf8MEIa9cbL//nXTMqw
	I6TELlzA6jniA/D8Ms3PsJGzJbZWGghLbtXj8Wv6VSm+EYVs7MSBeCPkTlP4QR9R7q/+rsCxpSM
	ki5irSFtrhco566/rYdfN75Z9ggb+pGdSm/Qr4/Jo1NsLp3fFAeI9CPe4uRbd1y7GWOUFHJvzH5
	E5MENN7/7fs1m3CmvjY8QeeLh2EHA4h8YhgT6eBEco4IsMe1m2kFMA91N349vQ+nUlOaj/1DcwP
	KynfzxohM6dmkvt5XWpS44Z9f7FNlYzDl0/VuRv9Hb6XbbfZhyJ9+foygtd4eSAetA+s5Kj+w67
	bhP6Rf0qOwfQh+scQkKCacMVlIeg+ooMO9l0RjcqmueJC149OHg9jkfkg274glDqK6yz4txV1YQ
	b83ypw5sdAc4rYc9JXGzLNBERqm5+D26QuM=
X-Received: by 2002:a17:903:388f:b0:2ed:1fba:e5eb with SMTP id d9443c01a7336-2f504168c3emr11259225ad.27.1797324219994;
        Tue, 15 Dec 2026 00:43:39 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm11841575ad.59.2026.12.15.00.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:39 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:34 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 2/3] mtd: spinand: gigadevice: add continuous read op
 variants for GD5F1GM9
Message-ID: <ayD9ts3u/ake83gl@gigadevice>
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004341_093236_62422D00 
X-CRM114-Status: GOOD (  13.14  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In Continuous Read Mode 1 (NR=0, CRDC=0, default), GD5F1GM9 drops the
column address and requires extra dummy cycles compared to normal read
(3 bytes for 0x03, 4 bytes for 0x0b/0x3b/0x6b/0xbb, 6 bytes for 0xeb).
Reusing the normal read template sent only 8 clocks for 0xeb instead of
12, causing a 2-byte data shift during quad continuous reads.

Add dedicated Mode 1 continuous read cache op variants (keeping a 1-byte
zero address and reducing the dummy byte count by 1 for SPI controller
dirmap compatibility), wire them via SPINAND_INFO_OP_VARIANTS_WITH_CONT(),
and drop the unused GD_FEATURE_CRDC macro.

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 75 +++++++++++++++++++++++++++----
 1 file changed, 66 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index ed0243abac98..b6c1590eb80f 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -26,7 +26,6 @@
 
 /* Feature bit definitions */
 #define GD_FEATURE_NR	BIT(3)	/* Normal Read(1=normal,0=continuous) */
-#define GD_FEATURE_CRDC	BIT(2)	/* Continuous Read Dummy */
 
 /* ECC status extraction helpers */
 #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
@@ -38,6 +37,54 @@
 #define GD_ECCSR_UNCOR_ERROR		2
 #define GD_ECCSR_8_BITFLIPS		3
 
+/*
+ * In Continuous Read Mode 1 (NR=0, CRDC=0), GD5F1GM9 ignores the column
+ * address and treats all bytes after the opcode as dummy cycles. Keep a
+ * 1-byte zero address and reduce the dummy byte count by 1 so SPI controllers
+ * that require an address phase in dirmap ops can still issue the transfer.
+ */
+#define GD_CONT_READ_FROM_CACHE_1S_1S_1S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x03, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(ndummy, buf, len, freq) \
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x0b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 1),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_1S_2S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x3b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_2S_2S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xbb, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 2),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 2),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 2),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_1S_4S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0x6b, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 1),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 1),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
+#define GD_CONT_READ_FROM_CACHE_1S_4S_4S_OP(ndummy, buf, len, freq)	\
+	SPI_MEM_OP(SPI_MEM_OP_CMD(0xeb, 1),				\
+		   SPI_MEM_OP_ADDR(1, 0, 4),				\
+		   SPI_MEM_OP_DUMMY((ndummy) - 1, 4),			\
+		   SPI_MEM_OP_DATA_IN(len, buf, 4),			\
+		   SPI_MEM_OP_MAX_FREQ(freq))
+
 struct gigadevice_priv {
 	bool continuous_read;
 };
@@ -74,6 +121,14 @@ static SPINAND_OP_VARIANTS(read_cache_variants_2gq5,
 		SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
 
+static SPINAND_OP_VARIANTS(cont_read_cache_variants_gm9,
+		GD_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0),
+		GD_CONT_READ_FROM_CACHE_1S_1S_1S_OP(3, NULL, 0, 0));
+
 static SPINAND_OP_VARIANTS(write_cache_variants,
 		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
 		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
@@ -666,24 +721,26 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
 		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
 		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
-					      &write_cache_variants,
-					      &update_cache_variants),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgm9_ecc_get_status),
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 	SPINAND_INFO("GD5F1GM9RExxG",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
 		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
 		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants_1gq5,
-					      &write_cache_variants,
-					      &update_cache_variants),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgm9_ecc_get_status),
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 };
 
 static int gd5fxgm9_spinand_init(struct spinand_device *spinand)
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
