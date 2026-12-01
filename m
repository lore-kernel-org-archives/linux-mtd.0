Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D482C606A327
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 02:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HB8RAsft;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ohgpMmH/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Wp+nXD4WTeXvXDhCNOulrrA6O+tA1ExWczMzlsdN2GQ=; b=HB8RAsftNmnkU4riZrSu7l6biu
	772EWvcp7quEXj9ZbHrR6BFnWl9d1d29Nq3ghZT8cIKdsbop737G3GmMdQTuOkfucaxjq0JrlsdRc
	FxJGuSlZZf6Kv7SQrvrUFMRlkW/THejQj6duQ/ZMQ6uq6fI8/QC7NQjM4h1ooHKri2nd0xStLm8Vs
	B5XbJMfwRHyV0sHxfGdKsoq5JhPiBLqoO4onWgmbrg2LEf+gIJDdEnI9Y+AweQk9bHOdjMXpD/Vwn
	8LeijHu4R2baovqkNRvQKAglxV5rBO8AjGXllXtLW6nx6WeKvhBiEEbhcq7XC8POLPmjvv6oTRv/o
	EBmdDyuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDdv-00000006Ktq-0YK1;
	Tue, 01 Dec 2026 02:30:55 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDdr-00000006KrX-0BLM
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 02:30:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796092242; bh=8s8EScuPMPEl0tpqtI9X0cky5OjPA2+tekbetNVbt70=;
	h=From:To:Cc:Subject:Date;
	b=ohgpMmH/0MbAJqQ6AXSS6UhWHPy/cuELKcG2uqBpUfvLdTLKrMp/mzHCQDWcb4sYM
	 7Lhqsqff+4hs6RF7LxEpykrY3BLaMEo3aNhxtLp4mAdgQAm51fXh+2RGNJlBcWWAS6
	 n+rxS5HE85ohpTfSdI+Lt2vTK2un1czMkg8KLh74=
Received: from MYJGMC.localdomain ([218.1.141.174])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 7A82406C; Tue, 01 Dec 2026 10:30:40 +0800
X-QQ-mid: xmsmtpt1796092240tvw71z0vz
Message-ID: <tencent_3C5C30A7964DFBBF3EA5CD0136AB5ECDB20A@qq.com>
X-QQ-XMAILINFO: NUaRPsENHoCK46ljmkBtux4icGwDmYVCCo73XcMHT6lKqbhKQlUvH/TC7P/uj/
	 rGZ51nWu27zrnqRVxYBZAjwi5brbp6upTHyRErm5yrLFA1t3hEyXpbyZCUnekfJyRb905zPGTsTL
	 en1oDFzabaUbrkNFwJbl/IOoV/2nFQVu7n1NUSSMAXxbMtTu3lXOhBPy8C5wA/2NOBPPhbFzpa07
	 L50H+bR0qIz4Q3YAaU6HMdyyYKAfT5y56X+i5xAYcfy91UoCrW11gGBjps6ly0fWqrgAfyrlO7eP
	 Nf2j9QR7mYVt5pFtX2RXzVQhSeUUwQ202lSST3WomkpuQ0rln4qJOiwH+I0tqEbhJE0N5YzCOhhR
	 9QWQb8IQrGJ8ba3sgbMJXxaywfBkAYY7kEC8TFT5ZyqRRDxzuA16rjaWB1FwC3VdJhPaXGVjzsOy
	 s71uWSgOBIop9iV24QL2gxhib4FvVzDB+WW5gCxqT/yR5EQ5ced0QnxYeF/6frMavD96VhTtnkrq
	 yTz687l+7Rt73jl9yY71CmH6hoGy51yYnduUV6wMykC/sd9WNTuvC8hujv2DcWNSrZs1JUGoNJFE
	 +MszQhTE77TbooM6r21zxTkInsLaDwqyIvKHbMSZ/i3uxDEs1gxnoTTvzFMfnVRWOCouwkVtM465
	 PRmL9jDj8KGglbptJTXGKdHuxGjwBSv6otOXfuKmQfbRPYGNzO8qvYDqlt7OustJxwcC0xx2TTNs
	 EGZH0Q8piw6TGESIJnmBoTDX6DALxYpJfx/X+Xf1yHTICKpDUUEy/6uPT8tbS4u/Z/Wpn9B/oMdL
	 xU60+RpGoM8Ts9cQbTOeo6EvBxfn/0lYY7HeF8wjVM8RIPU12UYDjWj2IM2PFrQpSbqdYGOLuR80
	 8cO1skn91Is9nq6a1Ryu/dg/VU3+Q3TqgEBt2E91/7iEBnQNQq5jOSJreydvj/pKhssR28I4pxB5
	 akUANWLjZDrsx1neAXHfGeu518HxryI5QNoUO+NN+rvCVg7SWsvRkh6WaN4NRH1hwrDaAbjOPQp1
	 DxUUsxksFW/q+mvhns
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Pengji Li <wjjsn@qq.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Daniel Palmer <daniel@0x0f.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] mtd: spinand: support FS35ND01G-S1Y2 with external ECC
Date: Tue,  1 Dec 2026 10:30:06 +0800
X-OQ-MSGID: <20261201023006.549172-1-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_183051_640323_01711988 
X-CRM114-Status: GOOD (  10.74  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the FORESEE FS35ND01G-S1Y2 (CD EA 11). Use the ID,
geometry, ECC requirement and read-cache variants from Daniel Palmer's v3.

Hardware testing on the TCL T20 Pro with Realtek BCH6/512 verified all
five single-, dual- and quad-SPI cache-read variants. Each read the same
8 MiB with no reported bitflips. Single-SPI random program load (0x84),
quad program load (0x32) and quad random program load (0x34) each passed
raw and ECC readback of eight programmed pages. Quad tests ran with the
QE bit set in feature register 0xb0.

Testing on the TCL T20 Pro reproduced the on-die ECC symptom Daniel
Palmer reported with nandbiterrs in his 2021 v3 submission: a read
reported as corrected still returned incorrect data. After a raw
partial program, the chip returned status 0x10, which the driver
interpreted as four corrected bitflips, but the readback still differed
from the original data. This suggests a silicon bug, but the test does
not establish the root cause or the ECC correction limit. Leave on-die
ECC disabled and require a verified external ECC engine.

Link: https://lore.kernel.org/linux-mtd/20210811084924.52293-1-daniel@0x0f.com/
Signed-off-by: Pengji Li <wjjsn@qq.com>
---
OpenCode assisted with driver and test code, hardware debugging,
and analysis of raw versus corrected readback.

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 4241ea19d..a238522b2 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -375,6 +375,12 @@ static int spinand_ondie_ecc_init_ctx(struct nand_device *nand)
 	struct mtd_info *mtd = nanddev_to_mtd(nand);
 	struct spinand_ondie_ecc_conf *engine_conf;
 
+	if (spinand->flags & SPINAND_NO_ON_DIE_ECC) {
+		dev_err(&spinand->spimem->spi->dev,
+			"On-die ECC is unsupported; select an external ECC engine\n");
+		return -EOPNOTSUPP;
+	}
+
 	nand->ecc.ctx.conf.engine_type = NAND_ECC_ENGINE_TYPE_ON_DIE;
 	nand->ecc.ctx.conf.step_size = nand->ecc.requirements.step_size;
 	nand->ecc.ctx.conf.strength = nand->ecc.requirements.strength;
diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index 5ff183160..90eddade6 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -94,6 +94,21 @@ static int f35sqb002g_ecc_get_status(struct spinand_device *spinand, u8 status)
 	return -EINVAL;
 }
 
+static SPINAND_OP_VARIANTS(fs35nd01g_read_cache_variants,
+		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
+
+static SPINAND_OP_VARIANTS(fs35nd01g_write_cache_variants,
+		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
+		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
+
+static SPINAND_OP_VARIANTS(fs35nd01g_update_cache_variants,
+		SPINAND_PROG_LOAD_1S_1S_4S_OP(false, 0, NULL, 0),
+		SPINAND_PROG_LOAD_1S_1S_1S_OP(false, 0, NULL, 0));
+
 static const struct spinand_info foresee_spinand_table[] = {
 	SPINAND_INFO("F35SQA002G",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x72, 0x72),
@@ -125,6 +140,14 @@ static const struct spinand_info foresee_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&f35sqa002g_ooblayout,
 				     f35sqb002g_ecc_get_status)),
+	SPINAND_INFO("FS35ND01G-S1Y2",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xea, 0x11),
+		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
+					      &fs35nd01g_write_cache_variants,
+					      &fs35nd01g_update_cache_variants),
+		     SPINAND_NO_ON_DIE_ECC | SPINAND_HAS_QE_BIT),
 };
 
 static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {
diff --git a/include/linux/mtd/spinand.h b/include/linux/mtd/spinand.h
index d7c99fcfb..b4d78e79b 100644
--- a/include/linux/mtd/spinand.h
+++ b/include/linux/mtd/spinand.h
@@ -492,6 +492,7 @@ struct spinand_ecc_info {
 #define SPINAND_HAS_READ_PLANE_SELECT_BIT		BIT(3)
 #define SPINAND_NO_RAW_ACCESS				BIT(4)
 #define SPINAND_ODTR_PACKED_PAGE_READ			BIT(5)
+#define SPINAND_NO_ON_DIE_ECC				BIT(6)
 
 /**
  * struct spinand_ondie_ecc_conf - private SPI-NAND on-die ECC engine structure


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
