Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C52606A68E
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PaZ8A0Gf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX1EElxb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IVA6+lMu32+GMApr8dD07d3sDw3AsZxOa7tPOVlT+HQ=; b=PaZ8A0Gf/KugPMG41G0ONR+RYU
	16nNpvi/3dY+I2R+wEffwoTpaZT+wEgI4n63mE6XIBySmkiXWe8uYtjO5rzqNtcMD/ZTcV+4GkIzG
	FMU1zdWwRjizuPyesgDDtnXPclZGxpTFcTgOv1BcLXdkdZAJWkEUGsgN4sRa9yqwF38wmM8pVehwU
	5BXeANIKIb444D1Y/aCn44d65m2zV6MmuouPFWOBL/blydRymMcHv7PJzDnHIZQRkMOTxV1a77WMC
	5nbYLApxZ2ak/F0+i/3+P++Zv86IXG8S2myFXKq46GWfmyTSB9EwWY/bNPQbc1JQRPNjzwoM/5sTw
	VmuturOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxk-00000005q83-1AVk;
	Mon, 07 Dec 2026 13:41:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxj-00000005q6y-0sI1;
	Mon, 07 Dec 2026 13:41:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E042F444E4;
	Mon,  7 Dec 2026 13:41:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78961F00936;
	Mon,  7 Dec 2026 13:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650862;
	bh=eFZ1XT/ySDxbHYHCVY2sFSAiex1EyFsVb5WFHHM7R/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hX1EElxb8VWXTO5fc+fz0xut8h0Ye+o3yZxzMGK4UitndleQE6QBqgqK8X1PpGkod
	 vLwqff9JQt078UY/of9TeJZ7RVq8tku64Oyx3b2PLn4kz0Td3UI1TLcCcx2omB8iS5
	 siJRkHY6LkkHmqYmGKbk4Kp57vmxYfsGLdEdVZUg1T3VRP4jIV82ouEE2oTWW92pcE
	 pUygRKPIDtTm6ueBP8q5dq+aJbqS6UtSRr14AJgS+2seGTcJBV4IOGimAlbm2uubCv
	 U3bNXcFauB1bCS7RoS/XRN+OmqNknqienvEQhSAKaZqonkgjhOjclOEDF+8uaPa3rN
	 h/VYj+fRzqg6g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] mtd: rawnand: nuvoton: Store subpage buffer per NAND chip
Date: Mon,  7 Dec 2026 13:39:03 +0000
Message-ID: <20261207133948.3527519-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ma35_nand_hwecc_init() allocates a page buffer sized for each chip's
mtd->writesize and stores it in the single controller-wide nand->buffer
pointer.  When multiple chips with different page sizes are attached,
the later allocation overwrites nand->buffer, causing subpage writes on
a larger-page chip to overflow the smaller buffer.

Move the buffer pointer from struct ma35_nand_info to struct
ma35_nand_chip so each attached chip owns its own writesize buffer.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Closes: https://sashiko.dev/#/bug/linux-b893bc37-348b-47ad-9a7e-400a372c6968
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a36b227ddeb..a15c0c046474 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -87,6 +87,7 @@ struct ma35_nand_chip {
 	struct list_head node;
 	struct nand_chip chip;
 
+	u8 *buffer;
 	u32 eccstatus;
 	u8 nsels;
 	u8 sels[] __counted_by(nsels);
@@ -101,7 +102,6 @@ struct ma35_nand_info {
 	struct completion complete;
 	struct list_head chips;
 
-	u8 *buffer;
 	unsigned long assigned_cs;
 };
 
@@ -238,8 +238,8 @@ static int ma35_nand_hwecc_init(struct nand_chip *chip, struct ma35_nand_info *n
 	struct device *dev = mtd->dev.parent;
 	u32 reg;
 
-	nand->buffer = devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
-	if (!nand->buffer)
+	nvtnand->buffer = devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
+	if (!nvtnand->buffer)
 		return -ENOMEM;
 
 	/* Redundant area size */
@@ -527,6 +527,7 @@ static int ma35_nand_do_read(struct nand_chip *chip, u8 *addr, u32 len)
 static int ma35_nand_format_subpage(struct nand_chip *chip, u32 offset,
 				    u32 len, const u8 *buf)
 {
+	struct ma35_nand_chip *nvtnand = to_ma35_nand(chip);
 	struct ma35_nand_info *nand = nand_get_controller_data(chip);
 	struct mtd_info *mtd = nand_to_mtd(chip);
 	u32 page_off = round_down(offset, chip->ecc.size);
@@ -536,9 +537,9 @@ static int ma35_nand_format_subpage(struct nand_chip *chip, u32 offset,
 	int i;
 
 	reg = readl(nand->regs + MA35_NFI_REG_NANDRACTL) | 0xffff0000;
-	memset(nand->buffer, 0xff, mtd->writesize);
+	memset(nvtnand->buffer, 0xff, mtd->writesize);
 	for (i = start; i < end; i++) {
-		memcpy(nand->buffer + i * chip->ecc.size,
+		memcpy(nvtnand->buffer + i * chip->ecc.size,
 		       buf + i * chip->ecc.size, chip->ecc.size);
 		reg &= ~(1 << (i + 16));
 	}
@@ -551,6 +552,7 @@ static int ma35_nand_write_subpage_hwecc(struct nand_chip *chip, u32 offset,
 					 u32 data_len, const u8 *buf,
 					 int oob_required, int page)
 {
+	struct ma35_nand_chip *nvtnand = to_ma35_nand(chip);
 	struct ma35_nand_info *nand = nand_get_controller_data(chip);
 	struct mtd_info *mtd = nand_to_mtd(chip);
 	u32 reg, oobpoi, index;
@@ -568,7 +570,7 @@ static int ma35_nand_write_subpage_hwecc(struct nand_chip *chip, u32 offset,
 
 	ma35_nand_format_subpage(chip, offset, data_len, buf);
 	nand_prog_page_begin_op(chip, page, 0, NULL, 0);
-	ma35_nand_do_write(chip, nand->buffer, mtd->writesize);
+	ma35_nand_do_write(chip, nvtnand->buffer, mtd->writesize);
 	nand_prog_page_end_op(chip);
 
 	oobpoi = mtd->oobsize - chip->ecc.total;
-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
