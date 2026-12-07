Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F565606A33E
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CpADJNNl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxQeCBv3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1LOjm2nM2U7gv/BGIhxvSLfjoJyZpeu2XlIio0CxSdk=; b=CpADJNNl1md34MCgkLzpOVQsVl
	B1LKwCzceNGvIVb2ONMLKPbd0xZkQ4qrKwP5M3m4w+CMx/pS3jXLLI7Bq0l9BrDyP+NVbIcVX+p+S
	6NDVNMXBzhRWw7Vl29NL7fojwrDQrJ7BpTVZ9gNEdzLXmQZ8R0qY7SJe5Vx5COxaZ/0/oMPlzVKkO
	03vY3TyNbKgHDdziBcdik7pLXaE/0S/4gdl+ZBzme8dKsfvqshFnxYOTrE9uvinEWxNCkG9q6SC0m
	UYraJBvBysx0a2GCCmReljy0h+A2BKj79KiZKggJu9lUF4xGTTTG2g2K6M6yfbYw1Y+LfcwhdvXFo
	zCo4apIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYwl-00000005pWn-3o8b;
	Mon, 07 Dec 2026 13:40:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYwk-00000005pVs-3Jl8
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4004462123;
	Mon,  7 Dec 2026 13:40:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 508C01F00A07;
	Mon,  7 Dec 2026 13:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650802;
	bh=uwcjz3Bmz7b54GFkQpO9jxUh28aWX7bIPh6Gqc1yDk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AxQeCBv3fcO3ZsaRVp//EZeAXcZBu6ZZE4svmofrfo4Vgf43WOfxyD1FBiBrvgISQ
	 dGrlKHbXQsJyREO10VKqipW7h+eu4vW0DZl0HMGRwj3P4/nxzqnZBX8XDyZ+yggkqk
	 KKxrCM0B8X7ZEc8YcMftBWMRPMxKa9/2vdK2svBqPnOAh3y7YKSvdItJq7CWU5t4AS
	 oepG4pGgeiqR8bIhopKQxvRaBnLV4NdvExO+5p7C4p8OG5Av4ggEdmT5g9TP9JGCPg
	 G8kZ9w9GPB8lcfW8RQJjVaeKzAMuVIVCD17pQlMhh5vWdxv/jQgFtbsAKWT6zoKIzh
	 qhIAhpYUIKzyw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
Date: Mon,  7 Dec 2026 13:38:54 +0000
Message-ID: <20261207133948.3527519-2-lee@kernel.org>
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

Each 32-bit BCH_BHERRn register holds two 13-bit bitflip indices, so
the even-iteration branch in jz4725b_correct() reads one register per
two errors.  Using BCH_BHERR0 + (i * 4) advances by 8 bytes per register
instead of 4, reading the wrong BCH_BHERRn and adjacent interrupt
registers for i >= 2 and corrupting NAND data.

Index the error register at BCH_BHERR0 + (i / 2) * 4.

Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the JZ4725B")
Closes: https://sashiko.dev/#/bug/linux-b26b7ca0-2e90-4e2c-8a1d-90642d1ffb85
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
index f2e048efe91c..7e0e4c9c43b0 100644
--- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
+++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
@@ -255,7 +255,7 @@ static int jz4725b_correct(struct ingenic_ecc *bch,
 		if (i & 1) {
 			bit = (reg & BCH_BHERR_INDEX1_MASK) >> BCH_BHERR_INDEX1_SHIFT;
 		} else {
-			reg = readl(bch->base + BCH_BHERR0 + (i * 4));
+			reg = readl(bch->base + BCH_BHERR0 + (i / 2) * 4);
 			bit = (reg & BCH_BHERR_INDEX0_MASK) >> BCH_BHERR_INDEX0_SHIFT;
 		}
 
-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
