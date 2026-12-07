Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E937606A682
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ms3KpD49;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf+4Us4y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mg9gyAnz2S0iShaMs8GZrAKUc+tVy3Lh0v83LwdF2Cw=; b=ms3KpD49qQZIxnDNYAGi1jmgqI
	+/ZKs7iAxx1CFibqgzBHLcoFfViE9HtKAUuRzg5p1fGyXVuS8MWw5rayAmsYQbMVmn4Q+A5MOFJ/J
	bI23zWbwAfUVOURRZcr4lsrzyb40wWFxRZww356WTCe76j27MRrXW+Ag91CbwV7g5q20xhkbVjlsZ
	p70NsCDue3D5U6AOZlAhrVJVk+o9KFf+jIfcivAyzlNg/ASZWxpEqMg3wFu/5Q3KiwL7sykDZBWxT
	2zKujcdrtXsMi1IT93V3JpzMJsZ/WS52O5iADZw2LpueWIzPC9je5MzeTsfbxfPetjR9FAh0hr4Aj
	ikdYJeAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxQ-00000005pu8-3DZo;
	Mon, 07 Dec 2026 13:40:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxP-00000005ptT-3I4p
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3DDBC62148;
	Mon,  7 Dec 2026 13:40:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1791F00A07;
	Mon,  7 Dec 2026 13:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650843;
	bh=wGd7R8kjlAQmF+NsjiG/OW8VcIXkOlDl/iQxdTqTF6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jf+4Us4ygUrvnHUIClQjgH+TK1+sbL0SZsxZHjT4qqY//ri6T1yZUz5B6tDsgOWl/
	 /bcZdXnO6e3aELca1nGUSUANAJ5dhgUFKA6iI4Y2EO0cBy/TdviITe5qZ8/bNObjE0
	 VX0dEY5M5fFZCKzUGhpFhjwvvrg9sX+/fHAyuaaJGIp4EFpnbjOb5/yBM9QSCnN8gp
	 R9TUz7GVRqjqx5jFBgCgfiv3glsxIUoy+vduGuHgSCFmiqrfYLf94/a+KUfQm13J+e
	 dcAZi43pzXxfBDZKGg9yEdj01zgIzQU4/wh3c3z/0qy1Eoc6q9I6PgEkhPCZDSFCYV
	 EOcbO17DDBL4w==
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
Subject: [PATCH 07/10] mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA submission
Date: Mon,  7 Dec 2026 13:39:00 +0000
Message-ID: <20261207133948.3527519-8-lee@kernel.org>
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
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
