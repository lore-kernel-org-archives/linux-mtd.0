Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F05606A69B
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rRqNIs2g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuWznAv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MyWuYc95XquJgodAivL64pFLaUjVxnk9a5mBdiID3Qk=; b=rRqNIs2gm1zba0naudSsTCLdCM
	TUv5Ffed/rSIoZl64rdodhuLulxooTn3ZamQR6WWLVwcnF79gm/5IFhotAGbTyO853eCz1jNF7LE2
	NmypnirPAG0TAh2je8/Jg9mSiiE5iGgY4oIcrwsU9cFI84S7HyqMF4VUXM7lm/Vviic8KgUVIoVWD
	y21oS7/sPZhlFnuTLAWKIt9+68bzp1+bKxr8JW2MqsnvmkwPoxbZRxV7mi4LGWxMnEWi1Li3XK+I4
	5rIzCBvDlEDCVqLpq7R2J11lPjFUqGgXKqHg8fFQn04Rne2cI2+tnJJ/edufV6wzafRr5MWfMRZuu
	cuONojBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxW-00000005pxu-3bJY;
	Mon, 07 Dec 2026 13:40:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxW-00000005pxQ-0SKl
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A254240F14;
	Mon,  7 Dec 2026 13:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0AF1F00A07;
	Mon,  7 Dec 2026 13:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650849;
	bh=JHQElI0Fc0i1IHlzJ+zAn4sRyiRHDfitd5jFDd6Pcug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WuWznAv7d3Om2MEQJs4ky3/C343ur2nuzVzDjOzlYq+5xryTJ0zGUIuifkwMEBxIn
	 osiXKZiQJoW6yPgFwLi7rLhPDdd+raB4iTnMi+FkT5UFaZLGh7/1aYTIBuUwieV5Vt
	 njviAcF4EFE3N6tzUIFIJnvnLUTknonMxWa+dlkyWHLSHozAubAjNX3CAo49PdqnJa
	 oU3gYt5jmMsAZfu4ajaQPZ85XZo9cgc17cCCcDrEQMkJzTKo4VKZnjfXBvHTkjdsY+
	 yqi/g1omQcD1bsaEgW8v5hpGrqrfvF99OHr2U1pUFgJ2JNg+y6tZEBgc46itTcOpJ4
	 Ds2l2W0RRWalg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Bastian Hecht <hechtb@googlemail.com>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
Date: Mon,  7 Dec 2026 13:39:01 +0000
Message-ID: <20261207133948.3527519-9-lee@kernel.org>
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

In flctl_dma_fifo0_transfer(), a dma_map_single() failure falls into
the else branch, releases the DMA channels, and jumps to out where
dma_unmap_single() is called on DMA_MAPPING_ERROR.  Likewise, a
dmaengine_prep_slave_single() failure releases the DMA channels before
dma_unmap_single() uses dma_dev.

Return early without unmapping on dma_mapping_error(), and unmap the
buffer before calling flctl_release_dma() when descriptor preparation
fails.

Fixes: 83738d87e3a0 ("mtd: sh_flctl: Add DMA capabilty")
Closes: https://sashiko.dev/#/bug/linux-4343bc24-eaed-4c6c-933c-ae63803fc8a5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/sh_flctl.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/sh_flctl.c b/drivers/mtd/nand/raw/sh_flctl.c
index 9e209ae8c25c..4abfcac3b3c5 100644
--- a/drivers/mtd/nand/raw/sh_flctl.c
+++ b/drivers/mtd/nand/raw/sh_flctl.c
@@ -397,10 +397,15 @@ static int flctl_dma_fifo0_transfer(struct sh_flctl *flctl, unsigned long *buf,
 
 	dma_dev = dmaengine_get_dma_device(chan);
 	dma_addr = dma_map_single(dma_dev, buf, len, dir);
+	if (dma_mapping_error(dma_dev, dma_addr)) {
+		flctl_release_dma(flctl);
+		dev_warn(&flctl->pdev->dev,
+			 "DMA mapping failed, falling back to PIO\n");
+		return -EIO;
+	}
 
-	if (!dma_mapping_error(dma_dev, dma_addr))
-		desc = dmaengine_prep_slave_single(chan, dma_addr, len,
-			tr_dir, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
+	desc = dmaengine_prep_slave_single(chan, dma_addr, len, tr_dir,
+					   DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (desc) {
 		reinit_completion(&flctl->dma_complete);
@@ -422,11 +427,11 @@ static int flctl_dma_fifo0_transfer(struct sh_flctl *flctl, unsigned long *buf,
 		dma_async_issue_pending(chan);
 	} else {
 		/* DMA failed, fall back to PIO */
+		dma_unmap_single(dma_dev, dma_addr, len, dir);
 		flctl_release_dma(flctl);
 		dev_warn(&flctl->pdev->dev,
 			 "DMA failed, falling back to PIO\n");
-		ret = -EIO;
-		goto out;
+		return -EIO;
 	}
 
 	time_left =
-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
