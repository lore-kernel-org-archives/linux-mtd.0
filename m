Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EB8606A320
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 19:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cP3o9b+A;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=auK+B7Jy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=19LXMQ6wzApINZSKg7zakA6AcI2HuYUwO0nbaGLFXMo=; b=cP3o9b+A+0e7dcGtCGJJ4L8zoZ
	g2Y3ng4WXNa3mU6taCNDCMdHM7aymwD2q+9RU90+pPTQG7XNCJTTuGzbov75pFmoeAQa+BRqve0lJ
	iibnHCJp6R8o2HgnpMkMe/5Z+n6DcZnGL8+k8HUnTvFXnAYpBCioxNWzhIvmka5TYeudD2UIpsf+T
	JcwUl/4rqLUIDc3cwpzn1ObTSQs5booBTSjPinipl2Thif2qpfz5tLA2m1TNBeCFXMiY7bB7/zie4
	4OMyeCIpz/4zPJMQ2/R1V16Y4nbDDLj1nuLPkScFdEvxG+sg8cSYm9GvFIskynTkM4MeRthjzaT8+
	fnKIwjmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTAM-000000098pr-1gs6;
	Tue, 01 Dec 2026 19:05:26 +0000
Received: from mail-vk1-xa61.google.com ([2607:f8b0:4864:20::a61])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTAC-000000098oe-2IZp
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 19:05:18 +0000
Received: by mail-vk1-xa61.google.com with SMTP id 71dfb90a1353d-5ed2f163a2fso3935802e0c.1
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 11:05:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151914; x=1796756714;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sj+F8wSBsQp6ZRn46eGfzM1A9YRGUwX3GnRpjlgrIk0=;
        b=om41ZuJrO3A/tg9CaJvvIQDd1Xp3ndnfy6m/yAMrXzXUPcOzvJ54x+fOif5N1eClMt
         coElpH6RdLcjqrFBV1tZZmPGpJLLWBSAo40MMq0UWeLcBGpLWwXRt0sJgs/rBOpde6sX
         tFDCYuWM6fW+AqtfHbSXysHx2cWoeNs1N8s5csLGrQtZI4QLAwdE9eqiksdHsDAI2lJ4
         jBiuxHpOCZjWedGo2O8XJ7kPQOR02mfmiSBaU1kfcgawM+hANkMvW2lOZdzwStRibChM
         wvOL/QNmgLWaYywlEDatZ2Rc56BxoaTM/ZGaYks5p33OBuvRvvCJHo+ao8nrtg0GxHVa
         Do9Q==
X-Gm-Message-State: APuU4Z+AIRLKEQzRXklx1eRlVMsl/KLLDs+hVnxsB1koXqOxAtwPHxRZ
	N+km5aagOe1bRDPATNijTPbNKgiJWa6orUMoNSPuWMy9Zxg3a1mlp+7uvPqAf1XSlkJw913rVfe
	wfJtBNC7f6nQlIVXnF9Uz2v5OXsjS622ouPqb3TanmuMmfHWW57tVD3wxSSA+eRntex3WJwmVib
	IRtXoAeG3Lp7lvWAUta1Y+ixpSH0Sfo9Bg1YbiR5LJTCZSK8TsOZOEa4rzaHPWbBCKIGTqs5DW9
	uDnJ5h3CggonyfDRDasVVQP6w==
X-Gm-Gg: AZFdTZev5iW73mgSoaxP0yS0jBJsMNQGOhBO1E3ut2oiHbWEk0s8wk5m7ndGB0/iwIc
	cPBuwvaSalvxh6YbPHNUlj1Dff5gIQoUOW6Odva9C3pDUjpT+9SvVyraXmb4jjwLlo6PEWXhTgr
	Mhypjc2jW3rPqnnwrfcnIyy5bgGcc0qC0e66CUbcPTj/XWpsryceYbd5DdVru/fZbbgE7FEA0TB
	8ITFVwGgj2Z8CMFJ+IkrcMy7fJ0KFkHdEonmYKmo9CyU1nN+Rlng5xzOR3ToSQUwC94zLU5tSKx
	BUyAfAp7crtzMZZ3O/ulHYdJtKzLDprneOnPdee0YrTWX1+mCsryD+z79pg73R73TNT67LHgcSL
	UE+PrRFXaJGtJtOSy66cCwWr/zaXt1Y61llg2AyUW/0BNym6z/oJcSpqKh9/C2v5EKO4ar3ozYW
	uUtsa7Om5jXuBTzHooBORJIum7EV5zxhVuGy1KaMc0qOI=
X-Received: by 2002:a05:6122:3d10:b0:5ea:c11b:432c with SMTP id 71dfb90a1353d-5ee8af2e7bamr26020152e0c.15.1796151914186;
        Tue, 01 Dec 2026 11:05:14 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e11ebabsm2881476241.7.2026.12.01.11.05.13
        for <linux-mtd@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 11:05:14 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so2632960085a.1
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 11:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796151913; x=1796756713; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sj+F8wSBsQp6ZRn46eGfzM1A9YRGUwX3GnRpjlgrIk0=;
        b=auK+B7Jya37Ck1ijwdvhBC/afNdBEzFjCIvDLLXtoDlH77r3f/wkMo8KKlU1GowE9o
         17U7v6vCCQ/9F6CT8lAAyqjUVTnbnr8yXAbKqXJSo/R+7TfRUFvu49kR5afyZKqywiNm
         tIofQ8nuPyGpluVKpCEiV6uchjLbWrrWdBbQM=
X-Received: by 2002:a05:620a:462a:b0:949:7472:b845 with SMTP id af79cd13be357-949bab0dc11mr6702278485a.55.1796151913276;
        Tue, 01 Dec 2026 11:05:13 -0800 (PST)
X-Received: by 2002:a05:620a:462a:b0:949:7472:b845 with SMTP id af79cd13be357-949bab0dc11mr6702269685a.55.1796151912440;
        Tue, 01 Dec 2026 11:05:12 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ac11sm2900724385a.14.2026.12.01.11.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:05:11 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	David Regan <david.regan@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sasha Levin <sashal@kernel.org>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Han Xu <han.xu@nxp.com>,
	David LaPorte <dalaport@amazon.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2] mtd: nand: spi: add Etron EM73C044VCF support
Date: Tue,  1 Dec 2026 11:05:02 -0800
Message-Id: <20261201190503.4023210-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_110516_646564_5D69CF5C 
X-CRM114-Status: GOOD (  28.05  )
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
(3) is reported. The "correction limit reached" state reports 4. With
a 4-bit ECC strength the MTD bitflip threshold is 3, so any corrected
bitflip is reported to upper layers as -EUCLEAN.

The ECC-free OOB region starts at offset 2, past the 2 byte bad block
marker the SPI-NAND core reads and writes.

Per the datasheet the device needs the QE bit (B0[0]) set to use Quad
SPI, is identified with Read ID followed by an address byte, and uses a
single dummy byte (2 clock cycles) for Read from Cache Quad IO (EBH).

Signed-off-by: David Regan <david.regan@broadcom.com>
[florian: forward porting, commit message]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
Changes in v2:

- Reserve 2 bytes for the BBM in etron_ooblayout_free() (offset 2, length
  oobsize/2 - 2) so the free OOB region no longer overlaps the 2 byte bad block
  marker used by the SPI-NAND core.
- Set SPINAND_HAS_QE_BIT: the datasheet requires B0[0] (QE) to be set for Quad
  SPI and it defaults to 0.
- Use 1 dummy byte instead of 2 for Read from Cache Quad IO (EBH), matching the
  datasheet timing diagram (2 dummy clocks at x4).
- Use SPINAND_READID_METHOD_OPCODE_ADDR, as the datasheet defines Read ID as
  9Fh followed by an address byte.
- Rewrite the ECC status comment and move it above etron_ecc_get_status(). The
  v1 comment described an 8-bit device and did not match the code. It now
  explains that both reported values (3 and 4) reach the MTD bitflip threshold of
  3 and so return -EUCLEAN.
- Prefix the ECC limit macro with ETRON_ and rename the manufacturer ops to
  etron_spinand_manuf_ops, as in the other SPI-NAND drivers.
- Fix the commit message (4-bit ECC, not 8-bit) and document the BBM, QE, dummy
  byte and Read ID points.

 drivers/mtd/nand/spi/Makefile |   2 +-
 drivers/mtd/nand/spi/core.c   |   1 +
 drivers/mtd/nand/spi/etron.c  | 119 ++++++++++++++++++++++++++++++++++
 include/linux/mtd/spinand.h   |   1 +
 4 files changed, 122 insertions(+), 1 deletion(-)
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
index 000000000000..66f3af1cfb57
--- /dev/null
+++ b/drivers/mtd/nand/spi/etron.c
@@ -0,0 +1,119 @@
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
+		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 1, NULL, 0, 0),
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
+	/* Reserve 2 bytes for the BBM. */
+	region->offset = 2;
+	region->length = (mtd->oobsize / 2) - 2;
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
+ * The "limit reached" state reports the full ECC strength (4).
+ *
+ * The MTD bitflip threshold for a 4-bit ECC strength is 3, so both states
+ * make the MTD core return -EUCLEAN. Any corrected bitflip is therefore
+ * reported for scrubbing, which may cause more block relocations than
+ * strictly needed.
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
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_ADDR, 0x25),
+		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     SPINAND_HAS_QE_BIT,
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
