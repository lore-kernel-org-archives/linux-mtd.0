Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109D7606A32E
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gcMyjaZ+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPZ0YPNS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J1XUgtjIsN2PPLoPhXPuBueiJA0zTrpDCFi4O/lR3cM=; b=gcMyjaZ+PkyO9b+pNci7un66sC
	hcJf61YzbK0VCrgPBvt/jTYSm6nSd+A29wpkV7pkj7io6C4Ewn8bUWAl4DDi5Kz81X6nX+MA/jj/5
	AqZXTpwTvBFqMf0jTwxoaASbna0RLtoEnRzZkWvcN8kEDpn06O+GTnOXE5uEHnZF9Es3iRHPLHSO1
	20s4doRw6g5ShlI8lQGd/0IyhezjcubKrgni24p38rCohqlrdjgiDSkUgyujGRjQZXygOYHW+lenH
	oOftFw8nGgMyvX803ZsAV8xQOLP5AMsbG/8a5zpRELUhUA64N42Es3Rh02QrbZAxxn7snUSjlQXHP
	NFhAOEwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctv-0000000EvTI-3LF1;
	Thu, 10 Dec 2026 12:05:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctu-0000000EvRd-0tY7;
	Thu, 10 Dec 2026 12:05:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 17EB644877;
	Thu, 10 Dec 2026 12:05:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC411F00A15;
	Thu, 10 Dec 2026 12:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904329;
	bh=vIaT8j+fS7OPbSzGRpc93zNf2P2+TjEFraPbu2U1YUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPZ0YPNSHJm8xIxkqGTBaFayl2R2v3LT5sD7MFybql6XFCVBMzwAP4wO4LymBB01X
	 +GgPCaQ3qXk5Xkf/DWK/TxD+khaHiMKJ1fVjb4/teAbkpWdZcaXe61qt5+8Rjs1ilE
	 N88i7dNAeg1jowny3aHJ4V9qOdA8/gL+FczL5pnXBoaZlcvsP9btHXYdIQ0slHoy+L
	 ecDaxylRC1W2tx4szLy9HVe2vcziU1FEvnTwhROF5zXSuQFhmFXUtkQm505kXrYJfc
	 WPjecWs5vs1w+mWcExkzdtRAjJlaqn/8Pfkf+4Q++fp4T1OYnGsHLOVsIW+5ircLnC
	 N15/cq2PMqSHA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips
Date: Thu, 10 Dec 2026 12:03:34 +0000
Message-ID: <20261210120417.2190495-11-lee@kernel.org>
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

ma35_nand_hwecc_init() unconditionally allocates a new page buffer sized
for each chip's mtd->writesize and overwrites the single controller-wide
nand->buffer pointer.  When multiple chips with different page sizes are
attached, a smaller later chip replaces nand->buffer with a smaller
allocation, causing subpage writes on a larger-page chip to overflow the
buffer.

Since only one chip uses the controller at a time, retain the single
controller buffer, track its allocated size in nand->buffer_size, and
grow it via devm_krealloc() under nand->controller.lock during
ma35_nand_hwecc_init() only when an attached chip requires a larger
mtd->writesize (serialising reallocation against any already-registered
sibling chip).

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Closes: https://sashiko.dev/#/bug/linux-b893bc37-348b-47ad-9a7e-400a372c6968
Cc: stable@vger.kernel.org
Suggested-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Keep a single shared controller buffer grown via devm_krealloc()
   under nand->controller.lock instead of per-chip buffers as
   suggested by Miquel Raynal
 .../nand/raw/nuvoton-ma35d1-nand-controller.c   | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a36b227ddeb..b11833638e9d 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -102,6 +102,7 @@ struct ma35_nand_info {
 	struct list_head chips;
 
 	u8 *buffer;
+	u32 buffer_size;
 	unsigned long assigned_cs;
 };
 
@@ -238,9 +239,19 @@ static int ma35_nand_hwecc_init(struct nand_chip *chip, struct ma35_nand_info *n
 	struct device *dev = mtd->dev.parent;
 	u32 reg;
 
-	nand->buffer = devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
-	if (!nand->buffer)
-		return -ENOMEM;
+	mutex_lock(&nand->controller.lock);
+	if (mtd->writesize > nand->buffer_size) {
+		u8 *buf;
+
+		buf = devm_krealloc(dev, nand->buffer, mtd->writesize, GFP_KERNEL);
+		if (!buf) {
+			mutex_unlock(&nand->controller.lock);
+			return -ENOMEM;
+		}
+		nand->buffer = buf;
+		nand->buffer_size = mtd->writesize;
+	}
+	mutex_unlock(&nand->controller.lock);
 
 	/* Redundant area size */
 	writel(mtd->oobsize, nand->regs + MA35_NFI_REG_NANDRACTL);
-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
