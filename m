Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB8D606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 01:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lZ8Svm8v;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GnU9j7+f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CsCMmZ1LIhD2ir8jdqGNi0EAuWbHCno+/QVupCH6Gsk=; b=lZ8Svm8v0NBMU2sr2oiXAlMNLF
	E9LNrQ59re1T4VZnQL/ezlMxXzIc3pridI1IgWBvSfqZb8zgVgDfBjj7w4P+q9NAcx289s6KigsRe
	QKsWYccPBUFc898QVph2ejgLzfZtUEbpOHYD9o2qWFFzhF3h1XlnXzy4dAuyVqMpTB2IilCKolxNr
	yqONbRWQfcUPwdCXbYbxLH6bgMMPYo1b9COW/Rqyl9q8nHg1nrBK5hAhtSKvpCN9HbiSjbjho+SVF
	F6HWL19YoXiUc4tkntXH9xkmvSttVEXmwaJrAfd3JUKGc57UPygNbldojzJx9C+YaRtZnhZT7j85r
	jUSabUPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1Uh-0000000378Z-39tU;
	Sun, 06 Dec 2026 01:56:51 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1Ua-00000003785-3TXl
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 01:56:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796522197; bh=eFIjkssjDxRHuglh6ESlzJPOOS9Nqfzgiig+tql329Q=;
	h=From:To:Cc:Subject:Date;
	b=GnU9j7+fyS0sQz9hKzzz38ktpDgxrMeBsq/C4flE4YTDhGu+dAo6hMznFKz8xnYSs
	 bq0KizlMteKIiBlkl9W7Bf0vBanAGUwAj/v+x1abbjKdBqtkbGNDYyQGBuQrbbQ3dV
	 j1zW4pE8LYJgUmAL/pEc39QI0Nd8x6cxC5vL3NR0=
Received: from MYJGMC.localdomain ([180.173.165.54])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E22A3070; Sun, 06 Dec 2026 09:56:34 +0800
X-QQ-mid: xmsmtpt1796522194tnphuf6e9
Message-ID: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
X-QQ-XMAILINFO: N7qqMxIPUfzld53p9wUsTgwi7c1JcIhlhXg1przn2jQjn6j/0GoEByIkDiIrSR
	 FcqmFdyJ+u4PLrbF/mAN+rVSb8GzKV1ctWHmBY9RBs4PqeAfA3o4oO+e3053MaSo8JPxw6cGb+uB
	 r0v7GHxRF3KCcnFvumX36XfoT8lR5IMsfoQOMeE/mEXEDIcUzfkzU1LdcFmKfcBOJNW6x4JMiwMU
	 Sr8gErB2o8P/g4OvjVpzv4Y9IfAjOQdphSTO9cnE9NbCC+zn6gZRNJMzqFceUkkF3ps5idqlT4wZ
	 tzwoHLlb+OC/KR2eencJmWs0aE8tznfaZmr6dAWU7DFpyssofLWJR82EltX/FNf1QYOnfMpappQX
	 tXQli6SIc1QN+HFizSeos7VXmci6y/9sKGf6M1rynYDAxpS4m7atMUPDXn8RraEOfaHfErThUx23
	 rv0uU1bSdXVJa8y6kgsH4G/F94wVSx7/86k9ztZL3JynkMghZLMkfvXp7Zgz6qGBClB5a5hqH3/C
	 TtebXClDEDQQ1ZTKPLPVl5xi/vw+09OGOpxFCzwxMK6wmTd0ZHTwf6mDmG7gyspd66HhJyBlvcWs
	 CxLeEuYGojL0Z+z6XC5kutexmldMeYmIUyjtQImSbCWn/EPo8SQ8rwV+l1PvrONXm2w1be4nLZ86
	 uGMIVkekdhRSYUzFTLaX8Xw1LsSCiuy0EFnJYe4ku7ZquGL9Qi/36nA1y7ivN9bTecRWRF8JZxNk
	 bRtDaUISLvKpzcA/QrFLXNUGhCnBEiMc580LycZUp1v5FvIoV4o28ENq3HJjkfz2vAmTRJ0PZGqW
	 Sx+C+jHoq13uyufub0Xdz2lP7RCjmNNaRJVAG3hXoGcU41Egly6HAWT4pKgUanOVS6SHyyneljiP
	 /7kF2BQWMKR3lMD8ypgISgaTUBC9S9TOgSDVq4ihsrkVl7tEChFGevMe8rLNiKfjI85JsqiAvU70
	 qIB/q0G6tE6q56N3qqxFIBUFyz5MSIK9WMIoE87Hp371L9onVlWNu6/iRJ12ak0ytLZMUqWMEPXd
	 7liXUM7Uex9MfWzDDTKkA/vlKK4gNKbtwb/3ZwLROm4HCp5K1Uqwb1jpH9CIQ=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Pengji Li <wjjsn@qq.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-mtd@lists.infradead.org
Cc: Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Daniel Palmer <daniel@0x0f.com>,
	linux-kernel@vger.kernel.org,
	Pengji Li <wjjsn@qq.com>
Subject: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
Date: Sun,  6 Dec 2026 09:56:02 +0800
X-OQ-MSGID: <20261206015602.214409-1-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_175645_228506_B80BC1ED 
X-CRM114-Status: GOOD (  12.72  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the CD EA 11 device using the geometry and cache read operations
from Daniel Palmer's earlier submission. Reuse the existing FORESEE
program-load and cache-update variants for single and quad writes.

The device requires four bits of ECC per 512 bytes. Reuse the default
SPI-NAND ECC status handling and OOB layout. Status 00 does not
distinguish a clean read from up to three corrected bits in an ECC
step; status 01 reports four corrected bits.

The device allows one PROGRAM EXECUTE per page and requires programming
pages in increasing order within an eraseblock. The driver uses the
existing SPI-NAND write path without tracking the history of each page.

Link: https://lore.kernel.org/linux-mtd/20210811084924.52293-1-daniel@0x0f.com/
Signed-off-by: Pengji Li <wjjsn@qq.com>
---
Testing:

The 2021 review observed successful ECC reads with incorrect data.
nandbiterrs injects errors by programming the same page again, beyond
the device's one-program-per-page limit. nandflipbits erases the block
and restores only visible data and OOB, so it cannot preserve the
original hidden ECC. These tests do not establish the device's on-die
ECC behavior at four bitflips under the specified programming limits.

On a TCL T20 Pro running a Linux 6.18.64 OpenWrt RAM image, four raw
reads of a once-programmed page after read disturb each showed two
bitflips in the same 512-byte ECC step. In all four paired reads with
on-die ECC enabled, the entire 2048-byte page matched the original.
This used the existing SPI-NAND read path. Separate 6.18.64 RAM images
verified single and quad program loads and data readback on this board.

The available setup cannot manually inject four or more errors into
the same ECC step while preserving the original hidden ECC and
respecting the device's programming limits. Three-bit correction,
four-bit correction and uncorrectable reads above four bits remain
unverified on hardware.

This mtd/next version was build-tested with W=1 on MIPS; the board
results above are from Linux 6.18.64.

OpenCode assisted with the implementation and T20 Pro tests.

 drivers/mtd/nand/spi/foresee.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index 5ff183160..f323f5c98 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -94,6 +94,13 @@ static int f35sqb002g_ecc_get_status(struct spinand_device *spinand, u8 status)
 	return -EINVAL;
 }
 
+static SPINAND_OP_VARIANTS(fs35nd01g_read_cache_variants,
+		SPINAND_PAGE_READ_FROM_CACHE_1S_4S_4S_OP(0, 2, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_4S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_2S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_2S_OP(0, 1, NULL, 0, 0),
+		SPINAND_PAGE_READ_FROM_CACHE_1S_1S_1S_OP(0, 1, NULL, 0, 0));
+
 static const struct spinand_info foresee_spinand_table[] = {
 	SPINAND_INFO("F35SQA002G",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x72, 0x72),
@@ -125,6 +132,14 @@ static const struct spinand_info foresee_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&f35sqa002g_ooblayout,
 				     f35sqb002g_ecc_get_status)),
+	SPINAND_INFO("FS35ND01G-S1Y2",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0xea, 0x11),
+		     NAND_MEMORG(1, 2048, 64, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(4, 512),
+		     SPINAND_INFO_OP_VARIANTS(&fs35nd01g_read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     SPINAND_HAS_QE_BIT, SPINAND_ECCINFO(NULL, NULL)),
 };
 
 static const struct spinand_manufacturer_ops foresee_spinand_manuf_ops = {

base-commit: b3b86fbd14b98c6a1786308ba0ecd666827dcb0e


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
