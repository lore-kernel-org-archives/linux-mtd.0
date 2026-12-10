Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A768606A330
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dPtuRKME;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0rm732T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zCZgKdRKivKi6O3Jdb/v4mii/tq2K/SN0XDj0sZf3js=; b=dPtuRKMEdEQGdSkKmzEPOyC4m9
	xrexaH1+qHCKRyFRjD7bBuqmOwMJs9Wp+FUBNnQDX9MqjN1pBHghUBEZH5SXSf6keNjHp/HK3HGmh
	UKI99ZjN/IUDEpMKk0ZNGSkSQHxMMV/tpyrDxdnJ7hjQ0oAWvZ9a65E0TWdUmWAyo1kg6RZAv7PzZ
	4VpsA/UUWEwNZdSk3vZmSbf6X5pmyr7bylpN1rdaB6+Njk1HssYKkbt7/ecSYYl4q7WMZkPTZwAIx
	JH5f4B+a/aAX75enrG6E7T5IkO1QryFApqEW1r6AX1obRgcBs76ypFGlUu+F2CMuVJaao2FusxpF+
	2GXfAbqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctb-0000000Ev9K-0KOx;
	Thu, 10 Dec 2026 12:05:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcta-0000000Ev8G-2YFs
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 112AD627BE;
	Thu, 10 Dec 2026 12:05:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E0F01F00A07;
	Thu, 10 Dec 2026 12:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904309;
	bh=wzMvtjc5u6vKDKRNe85/MVYgL3sBzVlvJZHbzWr+BLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A0rm732T389SqVdO9TYwHj1IYEMxTdODAODz8gFsEocwILMKIgT6ZVs+cGhDHKIq4
	 bbkNsTlEnCvrhAo5QUYX14vKAneMcf7wlMtQRkuuAEwLnh0BJX/GEJ4983wrGAVtX6
	 vWZrZHH7F3Wpmv77YuTtTmLpEZV3dWX1fGNT+rZf8D5g/Qr3kfNt9gI6J1S7GzQNM5
	 w4+lxATp4XzW58OOdHyLxdRKZF0JwszObfOsO1JKc3gh2HvOsJAbXTZ/Fq/6/mnE4P
	 Ju+CaNf0DPRU59J+MQINnxMhDukc3y1tlYlFIhx+SZqtLR/lCYhQaqmbPC2S9yoj9N
	 VNTMhMP1CXLHw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Bastian Hecht <hechtb@googlemail.com>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 07/10] mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA submission
Date: Thu, 10 Dec 2026 12:03:31 +0000
Message-ID: <20261210120417.2190495-8-lee@kernel.org>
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

flctl->dma_complete is initialised only once during DMA setup.  If a
previous transfer times out and its completion callback fires before
dmaengine_terminate_sync() finishes, dma_complete stays signalled and
the next flctl_dma_fifo0_transfer() returns immediately from
wait_for_completion_timeout() and unmaps the buffer while DMA is still
running.

Call reinit_completion(&flctl->dma_complete) before starting each DMA
transfer.

Fixes: 83738d87e3a0 ("mtd: sh_flctl: Add DMA capabilty")
Closes: https://sashiko.dev/#/bug/linux-af05e78f-d662-464c-aa59-1fcd5d53564a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/sh_flctl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/raw/sh_flctl.c b/drivers/mtd/nand/raw/sh_flctl.c
index a6f1b2129b7f..9e209ae8c25c 100644
--- a/drivers/mtd/nand/raw/sh_flctl.c
+++ b/drivers/mtd/nand/raw/sh_flctl.c
@@ -403,6 +403,8 @@ static int flctl_dma_fifo0_transfer(struct sh_flctl *flctl, unsigned long *buf,
 			tr_dir, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (desc) {
+		reinit_completion(&flctl->dma_complete);
+
 		reg = readl(FLINTDMACR(flctl));
 		reg |= DREQ0EN;
 		writel(reg, FLINTDMACR(flctl));
-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
