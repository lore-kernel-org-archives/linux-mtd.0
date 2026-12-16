Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F43606A32F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 09:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YTfsWP8m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cUdDKVs0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IUWjSCYoFBLa5J3xIQTyg1/mCaVeIO5ThAPdhw95Jts=; b=YTfsWP8muff21hQNJIuojd1QkW
	62z2Aoqgsnhd8mHmcxTYgCxhsvJukyJrL/9qUteNJfQ2rgYtv1lpuYbISOCS+B59LwhTVNtC1vUgR
	560+0sIGF5uFqv12MUSQnibRvjXJHVgs+uciZYMOnPeF8apF3mrKE5l29FE4VDRiBU3TYoEYmPrle
	dhhJIfGFOrAnBO7PCcf8fqdd56uQYjXG1mO9JYM2LRYkv6A0mz6Ji8w+tDf2Xdl6CF0kY8IgOLijX
	IhU2bDUjfmsY1hgGcib8vte5EOkBui8xUgvprq1w8LKeSF/QpIvJ9BNIxM4PI8DmUPO+jUleqeea+
	TRE1aFJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmx-0000000DGT1-1sWX;
	Wed, 16 Dec 2026 09:59:11 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmh-0000000DGFa-440e
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 09:58:58 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5AB231A1AE1;
	Wed, 16 Dec 2026 09:58:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2766160887;
	Wed, 16 Dec 2026 09:58:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 84931103C1EAA;
	Wed, 16 Dec 2026 10:58:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415133; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WofhM2RvYFc50SWDUsGHYvQz/LDwhRuVI1otjU5tVlE=;
	b=cUdDKVs0IiMWVJkBXGzBqH7Stvrot463Wtf9CDw8gqFzLLigfdd5PaExU3XrxseNGBwnOC
	cx/ogo3zwO724xrl3BzI4dVvc13CHGzVluJ7oFVkr6sMYa/c95GSz/8hKvyD850Fi0gUak
	5pzJxJKeklT8EqNFAk2tWmq8Zh0ITwtWNMfffadDMy/gsM8K9JoTD+h7VPGAHroqXt0AkE
	9q7laYWPOYG81GTRpB64ZVPKCckF2tMGk7rxokka7bnSZ8JftwKG2njzOw99YD4NdqwdoO
	hR0JsPcY3ds2s3aHiwqvauFNTMg5ckG5G8f2glCzjGrQMMy9csswlpSNzELBNQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:28 +0100
Subject: [PATCH v5 3/5] mtd: rawnand: cadence: Size the bounce buffer
 correctly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-3-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015856_209871_6DAEB248 
X-CRM114-Status: GOOD (  14.08  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A 16kiB default is pretty big. Many devices feature 2 or 4kiB pages,
which would be wasting several kiB or RAM for no good reason.

Even though 16kiB is big, Sahiko complained that this buffer is only
resized after the BBT scan, which might be problematic if a chip had
pages bigger than 16kiB. As of today, I know no device like that, but
keeping this situation is not future proof.

Since this buffer is first used during the identification phase (few
hundred bytes needed), we can use 2kiB as a pretty safe default, which
would also cover all the usual small chips. Resizing this buffer is
therefore only needed for pages > 2kiB (or OOB > 64B) and should happen
before BBT scran.

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 346d4775f6ef..49c500118819 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -2973,8 +2973,17 @@ static int cadence_nand_attach_chip(struct nand_chip *chip)
 	chip->ecc.read_oob_raw = cadence_nand_read_oob_raw;
 	chip->ecc.write_oob_raw = cadence_nand_write_oob_raw;
 
-	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size)
+	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size) {
+		u8 *buf;
+
+		buf = krealloc(cdns_ctrl->buf, mtd->writesize + mtd->oobsize,
+			       GFP_KERNEL);
+		if (!buf)
+			return -ENOMEM;
+
+		cdns_ctrl->buf = buf;
 		cdns_ctrl->buf_size = mtd->writesize + mtd->oobsize;
+	}
 
 	/* Is 32-bit DMA supported? */
 	ret = dma_set_mask(cdns_ctrl->dev, DMA_BIT_MASK(32));
@@ -3139,7 +3148,12 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 	if (!cdns_ctrl->cdma_desc)
 		return -ENOMEM;
 
-	cdns_ctrl->buf_size = SZ_16K;
+	/*
+	 * Allocate a scratch buffer for the identification phase which already
+	 * covers the typical case of a 2kiB pages chip. This buffer can (only)
+	 * grow when chips with a bigger geometry are attached.
+	 */
+	cdns_ctrl->buf_size = SZ_2K + SZ_64;
 	cdns_ctrl->buf = kmalloc(cdns_ctrl->buf_size, GFP_KERNEL);
 	if (!cdns_ctrl->buf) {
 		ret = -ENOMEM;
@@ -3197,13 +3211,6 @@ static int cadence_nand_init(struct cdns_nand_ctrl *cdns_ctrl)
 		goto unmap_dma_resource;
 	}
 
-	kfree(cdns_ctrl->buf);
-	cdns_ctrl->buf = kzalloc(cdns_ctrl->buf_size, GFP_KERNEL);
-	if (!cdns_ctrl->buf) {
-		ret = -ENOMEM;
-		goto unmap_dma_resource;
-	}
-
 	return 0;
 
 unmap_dma_resource:

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
