Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFECA606A32E
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Td0unPko;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1OK1YUU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MloVUyxvq3FzTreG/VfS2Ith0xI6kJHOgy8Dlnu8NDg=; b=Td0unPkoTczzqihfqYEVNqaW7f
	CPrqVmKmeJ8xomCcCYSOy2tV/1DdqAEq/NiZNEI9KuKqTOGdEW5ZtYFZtgzYJvqHwZX1zlMLg77pS
	R2EOs+SsMJYJ+vGoZs6d75rtO22PVLmD2QWCKReSaI66kg4axbQZGcga0OVxZndAH097kcE5xROAh
	DYfc8h5nrNgtVGWDm1Ys1a0l/nqBilQfl9ixZ8tIeBc3N9DOU3WanVQC71Za6BFfIBcVjelvE/3yj
	nmUtjOsjkg+ExoghOtRu1NXHkVM53e+MDlXrPGmoHMARjaTLqZeYTwMl4jYueDsfn/k2Gu5rfchqx
	7dbrhg0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctB-0000000Eurg-2rYK;
	Thu, 10 Dec 2026 12:04:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctA-0000000EurC-2SRD
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:04:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CB7F618F3;
	Thu, 10 Dec 2026 12:04:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18F2F1F00936;
	Thu, 10 Dec 2026 12:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904283;
	bh=liXg9//4rUd/Ki7ZfQeVTUCuneD40SYj12endnzCfJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N1OK1YUUCRCT2JwbemilYbDIi95ZJLkctBq9WCQbmFQvWSUNIhYzRVJ1BMu7PNRNU
	 yC0Tnlg1BYHH3fUTS/4VRDgs88xELXc4twNQcD2DdNE+RPEVMyNmdx0rW18Zdbz8Q3
	 Z7WcztvHpAAz/b5/T4kAdHVCosOT7a7+p2b7oUBujewnBUa8WhWBiC8zJTzUqWxkM5
	 AwClwIj65iyTHLD64w1e/RyEZHuIrGh9Mfid7LaOZQPKayI0bjs+8PScRbxhipdg/h
	 VWMCitrLk49F1t70tRkW9cSTopUIeePUNvJk85VXzwjpXj9MNXIA7EwIVxbcT6N2fv
	 /siT0NylQ+7YQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 03/10] mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
Date: Thu, 10 Dec 2026 12:03:27 +0000
Message-ID: <20261210120417.2190495-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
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

In JZ4740 Reed-Solomon ECC, a 512-byte data block plus 9 parity bytes
(521 bytes total) forms a codeword of 464 9-bit symbols: symbols 0..455
cover the 512 data bytes, while symbols 456..463 cover the 9 parity
bytes.  When a bitflip occurs in the parity region, hardware reports a
9-bit symbol index in 456..463 (or up to 510 on miscorrected syndromes).

jz4740_ecc_correct() compares this 9-bit symbol index directly against
params->size (512 bytes) before jz_nand_correct_data() scales it into a
byte offset via index += (index >> 3) and reads and writes buf[index]
and buf[index + 1].  For any symbol index >= 456 (and for buf[index + 1]
at symbol index 455), the scaled byte offset reaches or exceeds
params->size and corrupts memory past the end of buf.

Pass params->size into jz_nand_correct_data() and validate both index
and index + 1 after computing the byte offset.

Fixes: a0ac778eb82c ("mtd: rawnand: ingenic: Add support for the JZ4740")
Closes: https://sashiko.dev/#/bug/linux-500da938-e4f3-4d30-a11d-2b749692323d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Clarify 9-bit Reed-Solomon symbol indices (456..463 parity) versus
   512-byte data-region bounds in the commit message
 drivers/mtd/nand/raw/ingenic/jz4740_ecc.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c b/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c
index 54e377754a6c..9f91ac150945 100644
--- a/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c
+++ b/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c
@@ -96,22 +96,26 @@ static int jz4740_ecc_calculate(struct ingenic_ecc *ecc,
 	return 0;
 }
 
-static void jz_nand_correct_data(uint8_t *buf, int index, int mask)
+static void jz_nand_correct_data(u8 *buf, int size, int index, int mask)
 {
 	int offset = index & 0x7;
 	uint16_t data;
 
 	index += (index >> 3);
+	if (index >= size)
+		return;
 
 	data = buf[index];
-	data |= buf[index + 1] << 8;
+	if (index + 1 < size)
+		data |= buf[index + 1] << 8;
 
 	mask ^= (data >> offset) & 0x1ff;
 	data &= ~(0x1ff << offset);
 	data |= (mask << offset);
 
 	buf[index] = data & 0xff;
-	buf[index + 1] = (data >> 8) & 0xff;
+	if (index + 1 < size)
+		buf[index + 1] = (data >> 8) & 0xff;
 }
 
 static int jz4740_ecc_correct(struct ingenic_ecc *ecc,
@@ -151,8 +155,9 @@ static int jz4740_ecc_correct(struct ingenic_ecc *ecc,
 		for (i = 0; i < error_count; ++i) {
 			error = readl(ecc->base + JZ_REG_NAND_ERR(i));
 			index = ((error >> 16) & 0x1ff) - 1;
-			if (index >= 0 && index < params->size)
-				jz_nand_correct_data(buf, index, error & 0x1ff);
+			if (index >= 0)
+				jz_nand_correct_data(buf, params->size, index,
+						     error & 0x1ff);
 		}
 
 		return error_count;
-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
