Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FA0606A6A1
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DaJgo7VJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRslgBep
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JfaCyKXgCLqXPFgU0uBrk9URc3d76Z9KRZN/G8LYs7g=; b=DaJgo7VJYT6orXSCBpqTOs6Unt
	mMIyKu5dYVika9Zhvy8Yzs8CEx2SZS+h36uXvSBGVB2G/XjNEPrwIF3cCORY26VUn7TcwkTZy/JQD
	1jZYGEJnyXFqlBoqRlyxidoJ+41MsImYTvyUO+YnK3s3MuNnwnC94nzOkeUHXU7h6TRxrrbYX2Bia
	jsae6Zzzoozj3wNgZKXkdDfC+mKyeJqBG752Ffp/QBX7fR1RG6EbkFx0+2mYPFec7fP2z3zm2ole8
	imbxZGgcMBS1J+q6SFQElcUCBr6vFLPxYcjJW77SbwwwoLVb9S12vALpP/Nm2yDKbSY/2ar30UV2v
	1QXlHq9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYx4-00000005pfm-0lqJ;
	Mon, 07 Dec 2026 13:40:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYwx-00000005pdk-37CF
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E64A4127A;
	Mon,  7 Dec 2026 13:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2FA1F0093B;
	Mon,  7 Dec 2026 13:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650815;
	bh=Qwtvrv4CbJrQvD3PY3zL3/XuxbVvuB6P3z/43bXlbRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TRslgBepYyxUddEVVAfZbYUqKIAcjTbVAq7YpUhprxN/8scn91FkOM+AZsi8D7C+b
	 bHSfN3CE1RqZ3LXuDjKCiY0D4luTjbKBMKzSE3C/rylHNa1F8NYFImeBuwyFyXieg8
	 Eg1tSmN0EO7h2v3Kyl22Zm18ULNs0uBzKIhLZ5+7jEPC838jN5vxUu3/JKDfZp9gXT
	 C8iVltqiem44H9Il4L8N4TxDK+vIXv5De2JPmcbn+/b/QneC0oU6nj7E2waFczQeZS
	 aCLdX7aMK08WSfZkPUiv7bHiZp32NU7rh2U5uz/TioyYi0hjvHSwehuT0lPOn0cBQy
	 VU3IXL+Kr5H6Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
Date: Mon,  7 Dec 2026 13:38:56 +0000
Message-ID: <20261207133948.3527519-4-lee@kernel.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

jz4740_ecc_correct() compares the 9-bit Reed-Solomon symbol index
against params->size before jz_nand_correct_data() converts the symbol
index into a byte offset via index += (index >> 3) and accesses both
buf[index] and buf[index + 1].  For symbol indices 455..510, the scaled
byte offset reaches or exceeds params->size and reads and writes past
the end of buf.

Pass params->size into jz_nand_correct_data() and validate both index
and index + 1 after computing the byte offset.

Fixes: a0ac778eb82c ("mtd: rawnand: ingenic: Add support for the JZ4740")
Closes: https://sashiko.dev/#/bug/linux-69d03736-6f5e-4da8-ae81-27eab029e783
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
