Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039E4606A320
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 02:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wn7kIpqH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vq1C4U/d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PQSok82GGcsKEAHSNvxk9OXU4Bh190V70G/pORt+Muo=; b=wn7kIpqHvSF3rm1+3nDWXQDsKu
	F+D83D1hllraUfd16bVWiPcz6Yg7LmIMq62gafcSlqqSmqAaC/AYvCKzE0Yr0Mb4EJ7NLvAGSgSuq
	VIw2HicImHxgJWGa2PyVTPjE4wtV2bD4ppOJLW0yIvZws21NrM9EKhM8KXbldlMotj4ktDKlDcIuQ
	5OWTuhsZx+J0rbFUo4wkpVY95yI24qj9Kf8jUDHQZ7ctPwR41vXLy8oVm5GR7wHpjscwLADICl8Cs
	t9hz0XGQJNrpeMw2bCOfE2qNd3MwH4biQg9Ctr+JdTG9zcCSdM8M2XJorTrjfFl60T0dy6AMr1Mbe
	3KDuPp6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe18o-0000000FY5r-1e1C;
	Thu, 17 Dec 2026 02:22:46 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe18m-0000000FY5I-1wCU
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 02:22:45 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso120117a12.0
        for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 18:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474163; x=1798078963; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czBAsM8iEW3lco8/FH++VZIbZPDuoh/g8Lel9TTcEto=;
        b=vq1C4U/d7uOHFqSUdZeiuvD6z42iMQ22v3ncdCuTg+ik3BIMtgzx2kAjlT5otrqBre
         p5i4xkCyl7ptw12eR4FzCW8jM4kYFZty3X+py6fmPB9ytT9Sino7Pv+6ns+9yjYnvp54
         NDMy2skTr+n4nat/HPD0RiyZIxjg6um8qiFvTz7LOHMWqDfgvYOKwoZTNI1EFQDea2Ns
         Ock+zgVrjJhQHLoork/Fe88g2e9f23BUHrnKD/Prv8EAXfZqw/9QRACzRoi2pUXda8L3
         mI12fWFWeSA8sWmO7l87XfNFUVtZslPhYBGcjfyRXE/RVdnBTGL2TxrBF3odXzKFUDdk
         tRPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474163; x=1798078963;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czBAsM8iEW3lco8/FH++VZIbZPDuoh/g8Lel9TTcEto=;
        b=YYDgsynLz1FaS4Z+Jqvw+meCIl065cF6Z2amcFUghAVt2MYjvXsIsJ1EzpNKSQmas9
         CH+wFOqbimK6SN/lPLSJvWaqAWKeCCiE7iqtJZ6SH7yhgTyaHfwu2BsPd+X6FmeNHZ1Q
         7kY+t1XmKJeOE7qzGnZZp9jZiN00Rjd8MpRuO+iglg0U4xXZ1Q5n+OjKKwdI+IZYDjQo
         yBd/zy5utswjE8eN9VCSpUzl0iOWT9MSv7wNEdSCbrgsTQ8LX4Hfb4/BPvgC0hZOkxB/
         0cKRFH8KGqveUD+DDOr4jvOpODE7C0yuugvTq+wzPVImveCBmwksxERJFg4R3YAreioY
         a9yw==
X-Gm-Message-State: AB4q+uHgKWf0/SoZOsmo4IpaV8U3L7+gPmSUE78+/qGj2e/2uTd7oKsn
	oyXVQMER3h4+S4kiHc+J1jWKiPQu4D5qiUT52rvMIH1+Md5spbcOhAGb
X-Gm-Gg: AZFdTZdgPfl6wt8Lb5w9piSRXW8LgsG/c4UVnzjAF8DMMIaM5FGn447OSqICJK05KPK
	mzK89YzK61sBZzYkD4WfPJ4SNURsuM0FGElPKs1va9pSR9cHre94xb87m0FAWJHXAheKiMbtxTz
	r8IP8ie3BOtTnElndGmpPV38iFQJbNjMlt/B45kBHMddi6vrgsTeLnA4ylIdynN6e0cJ5xD6nkK
	5HrZWl4oBXBZ8NVsPVuV1/Vvjyxu4o2VoaimfbmHbqsqmQgwtkSJRsxyA+6zSpEJTctxpQAty54
	zkEV+TbkjZU0FAFQqK8emd7WlvRs6mr6UX8BK+JuwUKWBsvxwub8hqPP8fes8cSdqOxp3WIrN8w
	sSIDbdt0nVtmMU1m7z6k6IEZ62yrlktB7+A3h04J10lVRc/UB4ckYnjrdfvQSf6xFOq/v9zNHn1
	1eBLeSMO7HRwMD5q13bUUPrep2iQyHyRcdC7YvhE140XDsk4T1+Ik8DVgeimwILQJEWmhMt1NIm
	ZNdYqeuEMs/kk7OdxMK8+KhlUzfphsOYpDEZ9zquZmgMgxL5AKwjEMBzAPRHOjGiBWpuTedNCpn
	ysMOGcVcTJt4GUv8t8EHWoy5DVCsygPHRrNtLOQvw1yJVyEusJm7QeA=
X-Received: by 2002:a05:6a20:2583:b0:423:6335:4f6a with SMTP id adf61e73a8af0-429e63c4790mr533744637.10.1797474163432;
        Wed, 16 Dec 2026 18:22:43 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e688cb96sm2827647a12.20.2026.12.16.18.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:22:43 -0800 (PST)
Date: Thu, 17 Dec 2026 10:22:36 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 3/4] mtd: spinand: gigadevice: add continuous read op
 variants for GD5F1GM9
Message-ID: <ayNHbPE3pHKzSIED@gigadevice>
References: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_182244_503093_28CABF38 
X-CRM114-Status: GOOD (  10.42  )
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
(4 bytes for 0x0b/0x3b/0x6b/0xbb, 6 bytes for 0xeb). Reusing the normal
read template sent only 8 clocks for 0xeb instead of 12, causing a
2-byte data shift during quad continuous reads.

Add Mode 1 continuous read cache op variants using the shared
SPINAND_CONT_READ_FROM_CACHE_*_OP macros, wire them via
SPINAND_INFO_OP_VARIANTS_WITH_CONT(), and drop the unused
GD_FEATURE_CRDC macro (note: on GD5F1GM9 CRDC resides in register 0x60
bit 2, not 0xB0 where bit 2 is reserved).

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index ed0243abac98..c38b08b31c3a 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -26,7 +26,6 @@
 
 /* Feature bit definitions */
 #define GD_FEATURE_NR	BIT(3)	/* Normal Read(1=normal,0=continuous) */
-#define GD_FEATURE_CRDC	BIT(2)	/* Continuous Read Dummy */
 
 /* ECC status extraction helpers */
 #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
@@ -74,6 +73,13 @@ static SPINAND_OP_VARIANTS(read_cache_variants_2gq5,
 		SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
 		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
 
+static SPINAND_OP_VARIANTS(cont_read_cache_variants_gm9,
+		SPINAND_CONT_READ_FROM_CACHE_1S_4S_4S_OP(6, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_4S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_2S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_1S_1S_2S_OP(4, NULL, 0, 0),
+		SPINAND_CONT_READ_FROM_CACHE_FAST_1S_1S_1S_OP(4, NULL, 0, 0));
+
 static SPINAND_OP_VARIANTS(write_cache_variants,
 		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
 		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
@@ -666,9 +672,10 @@ static const struct spinand_info gigadevice_spinand_table[] = {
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
@@ -677,9 +684,10 @@ static const struct spinand_info gigadevice_spinand_table[] = {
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
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
