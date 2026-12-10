Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05C3606A32E
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KtD3o4f5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9zJldyd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TG/RNtRuYw1oSba/9rijSGin0fGd43GFUOyRou5EBrY=; b=KtD3o4f5dGzm61J+FELjjkBhTB
	Ryw3HO3rClzjGNjM+sdZd53t2VmHr6IiCS71Df5IEs9sY4gnWmU+kcMqdqOXfhOIlHHospbTb1xf4
	bB9FxBvhmUBTrsNUKFYZjVF50NcET4m1C998kTNIPfxTaXrX8uMDg25lRt86dtw1QDozmzwVqXgKi
	7Pi+UDRpMuH1JfebUnlFuOVXon5vk2DNAtiP6ZlEtSvHCN1totij7BHtYmi3G/9lzmGZ/gcY1SbxT
	OA1A/2fgPQKTnFvkNV1TBCifm9wfD4mQNs2NSpWdr4b4wxlVf5Ki//7GcR/V8u+iHeoAkNvKScFyM
	8Z6GvypA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcti-0000000EvHm-25nv;
	Thu, 10 Dec 2026 12:05:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctg-0000000EvFx-3VMZ
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48D5D6279B;
	Thu, 10 Dec 2026 12:05:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BEC1F0092B;
	Thu, 10 Dec 2026 12:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904316;
	bh=mw591Mhu4Na5+RQwxW81s2O5bXDXhGSfxem/UbXuY/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X9zJldydO1dkZZajhXLz0Jzt1VdNJhRLxYLUbXjJzI5/DMAMnDtYNlkqrJicwjPsN
	 N+gGDxfR1L/CLOVvC32Z377BGBtOTinEN6ZtRn9w2+A17TBJtb06vfdmEmRaVhjSJ4
	 XdabmSDaoNK663rAY5jjJf2h54RSQ3vUNCGsL1MVQVi+srAEKFhbCtgwvXyakcfhkb
	 Wp33bblFGp9N2zNtIqNO2gcqKO17oHICseOXastROj1oOWn7SHBKR7RBppnJrCTviV
	 GjwGc/7R38HY5pRGZ+IloqNtVRl7llHoiXoP+6GdygY4a4i86Jey343VPUI1kfrklm
	 WyMl9F5jIkcbA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Bastian Hecht <hechtb@googlemail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 08/10] mtd: rawnand: sh_flctl: Fix DMA unmap on mapping and prep errors
Date: Thu, 10 Dec 2026 12:03:32 +0000
Message-ID: <20261210120417.2190495-9-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
