Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69307606A68B
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sNUE8+yv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcsepcT3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yzpLMbKuJmY1KiyHNCK34K/DNlRvSwZDs5ZqLB3bOz0=; b=sNUE8+yvwWps+lyrGafZ6pLFwk
	NCAG4UjkLaTZwfpCxEIg6pQfzT12ZokhfLW7x90v5xiF/1ortJG3SS9nE2eDIt1jlMEd8TFzobv8S
	u1EZ5enOX/iXv8XXwCKYnGadZbfpSz2cFMptbel6aF/9TpLozEE7sOM/WTP27jPnI4Sr932BWXRmY
	5sGWExLOtNkhUIjhE68x3UcUxpZbrepKPCn+feJJTaDuvLmhrt2RbbAAVMhaetU9kmmUrZJP/TPqE
	srH45OJGpMPttDYV+3Cdx31KOn1MG3Ar50IHYjM5MM1W875KTgP86Lq7uQ/dE9OKbezeeZpCDBHG7
	LRHCAsPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaZ-00000004y6T-3nO9;
	Sat, 19 Dec 2026 14:39:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaW-00000004y50-42ip
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:39:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9A7842227;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691147;
	b=x8kiopksAek2HBEuXFypBkTa5IhhG+/oyEpLxmOO2m0kHulYnFXMsRlDUkBLwMkfgMDi
	 RoiTxv3O6UzRJcSedcQSfb89M0/IA0kaBXxj5XudjolnmLjNwNtK9NQmkX/UslMiFtTYC
	 U3bHuBc1sqYRMCVUg7ob59TUY/Yj0vt5ukD+C7E37D21pgvPbhSpZUFWqWGgzvHhyQZWB
	 8p6dMkHTKw6HnGPabsu4YTMC/C7dSJjhgWiBI655R3D2S4etSisTgW/UpCLne/6cQU6HR
	 WmLcQJoMShdt2ZKnV2g8eNtvRoeeqcIcsHrvPrAWdZGZbZ76EQM8oAjG/nvlIXSCyyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691147;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/449/DG5CClYF7BM4wL0jpy7t73Swa5E1c9rlpm0YZ0=;
	b=r4UvYp4a3wjAIHyhSR0MQan3b4nUPis7Y4mMboZG/6NFPZFm1oLqz/cSVxk+aGp+Y4dn
	 piWfnYCRU94Z+541x3coYlo4oeeP9/gz4ldDtzsB7lrgg+b+gicQk8eyV5ky0IYl46BNQ
	 YoQejvkBs5+hPfZPLLasYS/AKlvDrvMwaQms8ATFkphweiRq3tb7JgXg121VUM7Qm/JNe
	 lijYVEhTGRlQpU4drsvpONhblTvJUcUUvQwALa+tuLHX95kmO2oIf9+Yv5QWLVer6KSPe
	 ZDrX0+5bpYjEs258lzUymhu7BBDo3rLRPRfTBgZZskUk/gwZGiKwgOQarRpuBmIwszA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4BEE1F000DB;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691147;
	bh=/449/DG5CClYF7BM4wL0jpy7t73Swa5E1c9rlpm0YZ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XcsepcT3lAlvvdSHhY5/4uYlAQnmPRg8h+C1DhTakYJtQsOzITE8Urs8s165hHOPU
	 4iqRoExoEHW10Qbh4GbU69ouCAKGiZQCG4k/5vkqPTTgHu+2De4eEu+OeIoec493rA
	 ygah+ha7sjMIBucRvB0QwfREqR55VhxL1veyU5P319Nmyte+k4YiTDxgMkxUlFmPGp
	 4mfEGB3TDvPe7TWivyDUK33FqHXHmBNxyzCH8i1xSrP0qYH+dmmr3rKFiREQAF2QyY
	 Lj4pwCvIuruH7javx7/qtZGYVY5Ft9Nsg0lXQemN2ibBRdYYXwETzGEbXviQhFF5pf
	 V/PSYKfTNIXIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42E82558E2;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:05 +0300
Subject: [PATCH v16 2/7] mtd: rawnand: macronix: serialize OTP access with
 page I/O
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-b4-cs7542-nand-v16-2-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
In-Reply-To: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=2910;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=XpORAXv5jI/H/O+4zW0yWrPPuYwHXNXVsgTh1Nn7hwY=;
 b=Rtzm/dKo3TqvcaCiP4KMUG2IL5UPRXi6xjQlKw4Ne5NjzxWIgDD9cKmOAxRQZhSd+A0rYkExM
 hB/VfO+gDFAAtTrUbUjj39j0wAhXCSTnx2b65aJ14qWAJSoUr4Zn+xo
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

OTP mode affects the whole chip. Keep target selection, mode
switches and the complete transfer under the same chip and
controller locks as normal page operations. Otherwise a feature
command may change mode or clear ECC state during a page read.

Make the existing lock helpers available within the raw NAND
core. No new symbol is exported to controller drivers.

Fixes: e87161321a40 ("mtd: rawnand: macronix: OTP access for MX30LFxG18AC")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/internals.h     | 2 ++
 drivers/mtd/nand/raw/nand_base.c     | 4 ++--
 drivers/mtd/nand/raw/nand_macronix.c | 2 ++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/internals.h b/drivers/mtd/nand/raw/internals.h
index b8b29341b88cd..2668f527e637b 100644
--- a/drivers/mtd/nand/raw/internals.h
+++ b/drivers/mtd/nand/raw/internals.h
@@ -81,6 +81,8 @@ extern const struct nand_manufacturer_ops toshiba_nand_manuf_ops;
 extern const struct mtd_pairing_scheme dist3_pairing_scheme;
 
 /* Core functions */
+void nand_get_device(struct nand_chip *chip);
+void nand_release_device(struct nand_chip *chip);
 const struct nand_manufacturer_desc *nand_get_manufacturer_desc(u8 id);
 int nand_bbm_get_next_page(struct nand_chip *chip, int page);
 int nand_markbad_bbm(struct nand_chip *chip, loff_t ofs);
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 6045a85cf9ff4..c7f866fd934ce 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -207,7 +207,7 @@ EXPORT_SYMBOL_GPL(nand_deselect_target);
  *
  * Release chip lock and wake up anyone waiting on the device.
  */
-static void nand_release_device(struct nand_chip *chip)
+void nand_release_device(struct nand_chip *chip)
 {
 	/* Release the controller and the chip */
 	mutex_unlock(&chip->controller->lock);
@@ -336,7 +336,7 @@ static int nand_isbad_bbm(struct nand_chip *chip, loff_t ofs)
  *
  * Lock the device and its controller for exclusive access
  */
-static void nand_get_device(struct nand_chip *chip)
+void nand_get_device(struct nand_chip *chip)
 {
 	/* Wait until the device is resumed. */
 	while (1) {
diff --git a/drivers/mtd/nand/raw/nand_macronix.c b/drivers/mtd/nand/raw/nand_macronix.c
index 03237310852cb..4fe7036ae9921 100644
--- a/drivers/mtd/nand/raw/nand_macronix.c
+++ b/drivers/mtd/nand/raw/nand_macronix.c
@@ -380,6 +380,7 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 	int ret;
 
 	nand = mtd_to_nand(mtd);
+	nand_get_device(nand);
 	nand_select_target(nand, 0);
 
 	ret = macronix_30lfxg18ac_otp_enable(nand);
@@ -426,6 +427,7 @@ static int __macronix_30lfxg18ac_rw_otp(struct mtd_info *mtd,
 			write ? "write" : "read");
 
 	nand_deselect_target(nand);
+	nand_release_device(nand);
 
 	return ret;
 }

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
