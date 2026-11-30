Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF3D606A682
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 22:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLoda8p2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IMwXYswr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jyoSWU9Agk9wZcDk3QgLmb5HShSvwv63lE/dKqx8Y+o=; b=BLoda8p2O15EetcN1YgQ//X626
	8MOAa/5J6dQE+mJyV1qZHjjHePsbAQd3FXqpLgoao166QTo91r4PFFbTHbLx5vDLhGwbUKTShtplB
	4xVPziNEqlUNauiKYiUt/O+1EwlfmPKxvhaFFT0Jev+VTDm7td5rwdTR78JPxTOyJnsWvDkqXsXBd
	tUwaHoe/KW5hxplIA1HD3X++/LA+Qe02i5cxZv76vJaMB5wRJ8xHg0JLKjJPGTAAd8kcpN1BXWrFU
	Zly/8ctnirm6ndpedkvDoRTr/bqqi71/EWpJe85Dub4kDPtxGatYLzF1le1KCm0lj28dXnrhnUgxm
	dfSI9iZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAGL-000000060Ws-0U6i;
	Mon, 30 Nov 2026 22:54:21 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAGH-000000060W2-1B1v
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 22:54:19 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso7324794a12.2
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 14:54:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079256; x=1796684056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JSwyvesidAvwnM+W0cOVFdRILybu0c+Y/u4hwLvZMXU=;
        b=ZdaslIk7YuGYXzct5oQ2xvgf5MfRndNPve0uhCtF72TQTvks00xcboyiBjA/CD/Y+I
         1QngebZQHHXQV7SOnqQh86lHU/5LDDknApws5OeoF02Ok98VWS2Fft0cvMHQC75BTcGg
         zBGg1etIkEaKZK+4XRYpU1FlWP4AN9BZaCxWgQTOpGz56S0lqtMoKSMByuBuT9Xgv1On
         ngYGhmQvlYgtKRGBEkX+m0rg5iZ3zVYV7dolIR2yovlg+HELrnzz/lp+F6606zhW/SDP
         Mz/KWyJ3nofOhhIKyV7lekCQAV9+ZBgFJavrwcoSgJ+aU68SqmewGPP/RuloLIRgdE76
         /1YQ==
X-Gm-Message-State: APuU4Z80g3uajIX3bJuRdsYPb/w2TpG4yaeWZClwqaveVVtDtflGF4JY
	RZ73uLasKTUg8JMvaY/mm3wKY68nJAbe7ELwxkVbqHHKEkeDcm6li/Y3StnRSwNv5aZrPOVdIlI
	6nsE5PEB5x4cLzhJN2h0YKXLtFrFTdbvugHPEKgfVZNSaulJ1DMy7cClPwvgcIQbi2Qsqii04dW
	6eLybJJyTQRXvJxgL6wVOSkEr2iDmo9UO7U1dJ4L0l2yrUvf9kB4vrqFATLGPntei/ayOiGNhwX
	ZU89A25bSxy0myx7Pv9vqHCig==
X-Gm-Gg: AZFdTZc63blmQpWI/fDyHgD3D2YzJjkOhLNkmlFdaw1hczclb3BOb3ETijKfflrH5cn
	kj7932X9ynSurv2gOjv+BIZ88T6Do82O+ks4hZfh5iE678m/+SmtX5sEpXKLhrE61AqPSXasTBE
	CWjd+pvq9P8yZApYboVSi6NnfU/1CYdF1ACUHEpDsYR1kGJUZVccSiPkzBKahv7VeZwYujVU4fr
	oZeqVZ4tB/8Gh4hJtI63mmJc6bFvFu0xsz3Xvtq0d4hDARAXu+R2QZldc0BZ3OY9efVRqMJnQM6
	Yrx9Kb3uMptseSiQSWCyhA/IgD+jUQvgq32dsKSakubn2BdVu6R9FTuDUlweNIWKqb6P/n/aHRj
	dqw5Jqt0TnWwn/z66YZ4asxFz57U66cN3M3RDngOimpvR//sDwKiYsyZwsdtT3aFRyEon5ow/NU
	wbJg+fNgb6t5jnjj6BFYUnsnUnIRTT0FM+Zx5vMlCDJBc=
X-Received: by 2002:a17:90b:2e8c:b0:3ab:884b:65a9 with SMTP id 98e67ed59e1d1-3b41c9e430fmr37950941a91.25.1796079256142;
        Mon, 30 Nov 2026 14:54:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b54034daa1sm6771586a91.2.2026.11.30.14.54.14
        for <linux-mtd@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:54:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211d51dd37so217305316d6.3
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 14:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796079254; x=1796684054; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JSwyvesidAvwnM+W0cOVFdRILybu0c+Y/u4hwLvZMXU=;
        b=IMwXYswrwTmWvIY6lqghD/IYhZiB2qAwLmnFHmfrQrZIkgvMpC1f1gtxHkscxcylOd
         HfSLRJ/5KnxFbpSs9167HQse2Vn+UIkmNZhMia0fGTy7cUNe0sE603F/Z0reOSisooZg
         Vn9WkSK5XTjgeqMyR4tsS43ytefIDE35dZD4U=
X-Received: by 2002:a05:6214:3d9e:b0:91e:760c:b8c5 with SMTP id 6a1803df08f44-92134b6d1c0mr701656566d6.44.1796079253665;
        Mon, 30 Nov 2026 14:54:13 -0800 (PST)
X-Received: by 2002:a05:6214:3d9e:b0:91e:760c:b8c5 with SMTP id 6a1803df08f44-92134b6d1c0mr701656016d6.44.1796079253174;
        Mon, 30 Nov 2026 14:54:13 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a1d948sm306174916d6.40.2026.11.30.14.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:54:12 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	David Regan <david.regan@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	Aleksei Sviridkin <f@lex.la>,
	Jeff Kim <jekim@issi.com>,
	Han Xu <han.xu@nxp.com>,
	Bill Lee <blee@issi.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Gabor Juhos <j4g8y7@gmail.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] mtd: nand: spi: add Etron EM73C044VCF support
Date: Mon, 30 Nov 2026 14:53:35 -0800
Message-Id: <20261130225341.1989256-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_145417_495709_60701ADA 
X-CRM114-Status: GOOD (  22.96  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Regan <david.regan@broadcom.com>

Add support for the Etron EM73C044VCF SPI-NAND chip (manufacturer ID
0xD5, 1Gb/3.3V, 4-bit ECC). The device only reports four ECC status
states on read, so the exact number of corrected bitflips is not known
for the "some bitflips corrected" state and the maximum for that state
(3) is reported. The "correction limit reached" state reports 4.

Signed-off-by: David Regan <david.regan@broadcom.com>
[florian: forward porting, commit message]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 drivers/mtd/nand/spi/Makefile |   2 +-
 drivers/mtd/nand/spi/core.c   |   1 +
 drivers/mtd/nand/spi/etron.c  | 116 ++++++++++++++++++++++++++++++++++
 include/linux/mtd/spinand.h   |   1 +
 4 files changed, 119 insertions(+), 1 deletion(-)
 create mode 100644 drivers/mtd/nand/spi/etron.c

diff --git a/drivers/mtd/nand/spi/Makefile b/drivers/mtd/nand/spi/Makefile
index f6b2a094fafc..02c27ec2ea67 100644
--- a/drivers/mtd/nand/spi/Makefile
+++ b/drivers/mtd/nand/spi/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 spinand-objs := core.o otp.o
-spinand-objs += alliancememory.o ato.o dosilicon.o esmt.o fmsh.o foresee.o gigadevice.o heyangtek.o
+spinand-objs += alliancememory.o ato.o dosilicon.o esmt.o etron.o fmsh.o foresee.o gigadevice.o heyangtek.o
 spinand-objs += issi.o macronix.o micron.o paragon.o skyhigh.o toshiba.o winbond.o xtx.o
 obj-$(CONFIG_MTD_SPI_NAND) += spinand.o
diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 0fd5ce99b23b..5fdceae0fc2e 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1381,6 +1381,7 @@ static const struct spinand_manufacturer *spinand_manufacturers[] = {
 	&dosilicon_spinand_manufacturer,
 	&esmt_8c_spinand_manufacturer,
 	&esmt_c8_spinand_manufacturer,
+	&etron_spinand_manufacturer,
 	&fmsh_spinand_manufacturer,
 	&foresee_spinand_manufacturer,
 	&gigadevice_spinand_manufacturer,
diff --git a/drivers/mtd/nand/spi/etron.c b/drivers/mtd/nand/spi/etron.c
new file mode 100644
index 000000000000..7f75f8968fad
--- /dev/null
+++ b/drivers/mtd/nand/spi/etron.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2022 Broadcom
+ *
+ * Author: David Regan <david.regan@broadcom.com>
+ */
+
+#include <linux/device.h>
+#include <linux/kernel.h>
+#include <linux/mtd/spinand.h>
+
+#define SPINAND_MFR_ETRON		0xD5
+
+#define ETRON_STATUS_ECC_LIMIT_BITFLIPS	(3 << 4)
+
+static SPINAND_OP_VARIANTS(read_cache_variants,
+		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_FAST_1S_1S_1S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
+
+static SPINAND_OP_VARIANTS(write_cache_variants,
+		SPINAND_PROG_LOAD_1S_1S_4S_OP(true, 0, NULL, 0),
+		SPINAND_PROG_LOAD_1S_1S_1S_OP(true, 0, NULL, 0));
+
+static SPINAND_OP_VARIANTS(update_cache_variants,
+		SPINAND_PROG_LOAD_1S_1S_4S_OP(false, 0, NULL, 0),
+		SPINAND_PROG_LOAD_1S_1S_1S_OP(false, 0, NULL, 0));
+
+static int etron_ooblayout_ecc(struct mtd_info *mtd, int section,
+			       struct mtd_oob_region *region)
+{
+	if (section)
+		return -ERANGE;
+
+	region->offset = mtd->oobsize / 2;
+	region->length = mtd->oobsize / 2;
+
+	return 0;
+}
+
+static int etron_ooblayout_free(struct mtd_info *mtd, int section,
+				struct mtd_oob_region *region)
+{
+	if (section)
+		return -ERANGE;
+
+	/* Reserve 1 byte for the BBM. */
+	region->offset = 1;
+	region->length = (mtd->oobsize / 2) - 1;
+
+	return 0;
+}
+
+static const struct mtd_ooblayout_ops etron_ooblayout = {
+	.ecc = etron_ooblayout_ecc,
+	.free = etron_ooblayout_free,
+};
+
+/*
+ * The EM73C044VCF only reports four ECC status states when reading a page:
+ * no bitflips, some bitflips corrected, correction limit reached, and
+ * uncorrectable. The exact bitflip count is not available for the "some
+ * bitflips corrected" state, so the maximum for that state (3) is reported.
+ * The "limit reached" state reports the full ECC strength (4), which is
+ * what makes the MTD core return -EUCLEAN and ask for the data to be
+ * scrubbed.
+ */
+static int etron_ecc_get_status(struct spinand_device *spinand,
+				u8 status)
+{
+	switch (status & STATUS_ECC_MASK) {
+	case STATUS_ECC_NO_BITFLIPS:
+		return 0;
+
+	case STATUS_ECC_UNCOR_ERROR:
+		return -EBADMSG;
+
+	case STATUS_ECC_HAS_BITFLIPS:
+		return 3;
+
+	case ETRON_STATUS_ECC_LIMIT_BITFLIPS:
+		return 4;
+
+	default:
+		break;
+	}
+
+	return -EINVAL;
+}
+
+static const struct spinand_info etron_spinand_table[] = {
+	/* EM73C 1Gb 3.3V */
+	SPINAND_INFO("EM73C044VCF",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x25),
+		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     0,
+		     SPINAND_ECCINFO(&etron_ooblayout, etron_ecc_get_status)),
+};
+
+static const struct spinand_manufacturer_ops etron_spinand_manuf_ops = {
+};
+
+const struct spinand_manufacturer etron_spinand_manufacturer = {
+	.id = SPINAND_MFR_ETRON,
+	.name = "Etron",
+	.chips = etron_spinand_table,
+	.nchips = ARRAY_SIZE(etron_spinand_table),
+	.ops = &etron_spinand_manuf_ops,
+};
diff --git a/include/linux/mtd/spinand.h b/include/linux/mtd/spinand.h
index a51829a8cdea..e9eea7060390 100644
--- a/include/linux/mtd/spinand.h
+++ b/include/linux/mtd/spinand.h
@@ -434,6 +434,7 @@ extern const struct spinand_manufacturer ato_spinand_manufacturer;
 extern const struct spinand_manufacturer dosilicon_spinand_manufacturer;
 extern const struct spinand_manufacturer esmt_8c_spinand_manufacturer;
 extern const struct spinand_manufacturer esmt_c8_spinand_manufacturer;
+extern const struct spinand_manufacturer etron_spinand_manufacturer;
 extern const struct spinand_manufacturer fmsh_spinand_manufacturer;
 extern const struct spinand_manufacturer foresee_spinand_manufacturer;
 extern const struct spinand_manufacturer gigadevice_spinand_manufacturer;
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
