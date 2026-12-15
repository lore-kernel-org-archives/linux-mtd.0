Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD09606A31D
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fNqqr4bA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCCQkzoa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GiCUYoS2eSrtlONXM7n7H2Ysy2z07k5f3qHlLxl3V+4=; b=fNqqr4bAwDmVT9Vau92RJeHFvC
	qFGo2babZCRVEpBq8+Db/+aCBy4+A4T1jVtEbJIKyfxKfWK160nMsx+4apdlxaxgG9Ur6a9Y3kxXp
	kNw6N9rMzbyZ3/2EFo5VUhDVz71cdDfxGpwcQUPT9nswqsOGKy0D0WJSe5kpIAhnjQs9T4pj6Lhfe
	inIBWZGj1YGgaDPq1/JJn2mLgtPF5ZhnYlp6IzsA/8pu3fRkw+17zBW8K7PEY1XXOl0b8dzw3hvwq
	aBK46ls6uZbWwsMxu9d2jZhXKvfcfVVID7jnRwwHnDdOL/ndT6sRefMBXvNp2D8zO37Czasxepyl1
	O2wrQFhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO8W-00000009wEH-2zfY;
	Tue, 15 Dec 2026 08:43:52 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO8T-00000009wCa-3lyZ
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:43:51 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f05b465cd1so3005515ad.3
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 00:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324229; x=1797929029; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aWc9Xqnf3Ybq56/vI9WIxwZyJcaC77oKJOXv1+461tE=;
        b=oCCQkzoahgSVPZr9xGHwcrGPwr+GUFU6v/SZhxAJzZn72mQXvABpjYvkCTO5pEgVRe
         iWbAF1ecfbPC00KKSO/oINqo4UCM/dnEEQ0U35wbCtDd3eD9+p5g/XBnPr9LaJg+b6JW
         45rdb/i3u/d0YBmAwBd33E8uOCIfQKt0bulrhyDJtBGr3tZT/rxWlVHHqfsH7SXqhXfZ
         4wRlRXMZeV2G81NDRn/nuMqHGdOtf/xkAJV/hxlwSZ+Nv8DAG+jsVxuRGTzqbieFNz6W
         U3LxY9dsD65/Kmky+qn7VKY21dOjNAB/d7Ppr5tBeUTcmQnAzGB6XLyeAGeaevdBI0U4
         tswA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324229; x=1797929029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aWc9Xqnf3Ybq56/vI9WIxwZyJcaC77oKJOXv1+461tE=;
        b=xQl00TOWx5wJbNkVymLcd+3dnOdzpfHLHMQr8N+qlJASBC+lGf4804Kw320DlozrSS
         Jddp8MjeQCnoAuYhHN5aQY4FWnr65xRs20EpPbx/EQpPcHsGdxhHsSX4+6bcgJbd09db
         UD0l628rWhuBhM3+bn3HIrchF0EzWpEn/X/DDqNjrqL9G3bxOCQQ+10Cr6uyasUsic8D
         RkRrYN1Q9JrNEVE39fct7IB0VHsB8PAmUgj3RBz1znOHAcB49TadlJ1VXKr7bxk4RKQ4
         f9tgVexVBaN/XvrQjA0DruV1/yCkYjHZbhmUmeoxI5xHSfTEBLd+5KCgtfUeZ6jdgYav
         KLrw==
X-Gm-Message-State: AB4q+uFivHRVmKn/+Tz+oIqIkobtpz68WwB8sR3LNRP7GETql1i4qL+t
	TECxDRJPyoBfPOJ5OH8/HCqhNuF7cjUvlfzPWnGUkHbEmDOqNFU5HqMW
X-Gm-Gg: AZFdTZdR8yJx7PuEu+jHmqqCkKQQm3exaNQ8eirIZxBMKCmo0BiwX025OjRasX/aqSf
	dV1jcGm/v6eHcSfISCjEQJlXaDqMhLYdwoYmoReNM0F2E7KLMqDtdTqCYTXdGNwwmikdY2MYee7
	UBaeOpJ9Iu/QloEkhCdNVglwNRNRI63RAk0rCSw5GZnJN3pgy+8fP1CtkPxyIdydlBQUed6FIxm
	OWyqo5ZcYEygSheRMcNxt+NuV5kNEAJ+PqJ+TzfGajzz9nAzjxJc1O01M78LG77zxZieqiOZp4J
	nkN3MRk2TJUXRN1hY9GtsyTgUHMMCYUl41FyzxlRwkSA/5jzHLnt68Yd9wFr0p++NE7P/RHCqoO
	uAvCrEYE6Eph/jnQouLjezONHbtleLHBQNzQsyRRulrNaxgHO7ukE5Apd2chqPIRNL15172nxBa
	8ersYxz87RJGKpNBhxbXlyfhIPhsA3jYcEUUUuxxHs8ZNTBrq1YHQhlDMtM9ztjh4z8yPMj+Yrl
	QwxXDLPGYnNVif9AeenULu9S5TbDADWbjMTWx6NgW4qcHEzb96HXZHk1BvKguiWlfvrZ2hxfy2s
	G96yoYEe8zhU8ZxUb1OryBldl3f+8uy7vQ==
X-Received: by 2002:a17:902:fd83:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f5045b1fbamr12959825ad.15.1797324228909;
        Tue, 15 Dec 2026 00:43:48 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm11622585ad.70.2026.12.15.00.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:48 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:43 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 3/3] mtd: spinand: gigadevice: place GD5F1GM9 entries before
 GD5F1GM7
Message-ID: <ayD9v6FulR6A3dXo@gigadevice>
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004349_947987_67C7BD22 
X-CRM114-Status: GOOD (  10.27  )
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

GD5F1GM7 uses a 1-byte device ID (0x91 / 0x81), whereas GD5F1GM9 uses a
2-byte device ID sharing the same first byte (0x91 0x01 / 0x81 0x01).
Because spinand_match_and_init() matches table entries in order using
each entry's devid length, GD5F1GM7 shadowed GD5F1GM9 and prevented
continuous read from being enabled.

Move GD5F1GM9UExxG and GD5F1GM9RExxG before GD5F1GM7UExxG so the longer
2-byte IDs are matched first.

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 48 +++++++++++++++----------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index b6c1590eb80f..78c19f2ca4d9 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -617,6 +617,30 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgq5xexxg_ecc_get_status)),
+	SPINAND_INFO("GD5F1GM9UExxG",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(8, 512),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
+				     gd5fxgm9_ecc_get_status),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
+	SPINAND_INFO("GD5F1GM9RExxG",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(8, 512),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
+				     gd5fxgm9_ecc_get_status),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 	SPINAND_INFO("GD5F1GM7UExxG",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91),
 		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
@@ -717,30 +741,6 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgq4uexxg_ecc_get_status)),
-	SPINAND_INFO("GD5F1GM9UExxG",
-		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
-		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
-		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
-							&write_cache_variants,
-							&update_cache_variants,
-							&cont_read_cache_variants_gm9),
-		     SPINAND_HAS_QE_BIT,
-		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
-				     gd5fxgm9_ecc_get_status),
-		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
-	SPINAND_INFO("GD5F1GM9RExxG",
-		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
-		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
-		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
-							&write_cache_variants,
-							&update_cache_variants,
-							&cont_read_cache_variants_gm9),
-		     SPINAND_HAS_QE_BIT,
-		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
-				     gd5fxgm9_ecc_get_status),
-		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 };
 
 static int gd5fxgm9_spinand_init(struct spinand_device *spinand)
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
