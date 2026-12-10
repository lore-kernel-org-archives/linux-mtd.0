Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC67606A32F
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zXWFjba/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfSdvxLg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kXl+K1BoftUDshCNg4ZRLAEmdZ5/5JwIKRXRt4k/3og=; b=zXWFjba/5JaZ33NlHLbZoEsL0s
	ySn2ls4ippe1jGoZf/cPK4GpZc+3Ua0gzYsk/Y88NCp+VCB4fC/pV2i7BymjbojlMFEEiTvEnYzhj
	lcGWEvVi/BfhAlIRnZi8dPQ4OplnvsIHuSbtbPmHpoAHN9lTW/aFxyuB10nDLnRyFY0soG94kYrc/
	rSKE6dTyN+KFrpo2hYNqVFAzJmG6DUUTQ+9fBtOIft3ldBNNCSfc1bHkcD73g91ucd4ntqTNI1HK4
	Yxlcu4Z+LtGt2/emmpuZT0rfYrsCobzXBX/eTsTVNQ4PEccEv0ruQTS82gbSdXuTazfix4XXtG69T
	QXQdZTPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcsz-0000000EulS-0f8H;
	Thu, 10 Dec 2026 12:04:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcsx-0000000Eukj-2Zva
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:04:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3D66B41653;
	Thu, 10 Dec 2026 12:04:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 773AE1F0092B;
	Thu, 10 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904271;
	bh=Z8BBAIsiJhk1J1zqdaas7cpgJoxI072PNInZ6XqFw50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZfSdvxLgaG5SZ794oqYhF2IBcjt7F7E93s3dH7TEEO+2kXtpIihPJdqv7C0/XlBw2
	 uburKlHkEqnKJxlDyX+l50iUvwv0pf5F3LxTpZ5/phGhK/e4ZDHX48WGF8feG0WmjW
	 CeD/CaxAyOvcPaAaGcMadUSXxx/4TmCwidy8eNEADSZqF52IQS8cH/rdhf5sgUL8gu
	 vnlQEWjAixptaqHpGIu+vF3+C3CVfUhOlUBUE7ZoSgE2fYhvPkQh8441NP2+15Jq79
	 sPMz0VucQUFJfQO+f5CpD1jvj096LsSO6Gu1ig3+DH7EvDX+p4Gv4Rs0Ih1hSG1RjX
	 neQb0JdCLo5iQ==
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
Subject: [PATCH v2 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
Date: Thu, 10 Dec 2026 12:03:25 +0000
Message-ID: <20261210120417.2190495-2-lee@kernel.org>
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

Each 32-bit BCH_BHERRn register holds two 13-bit bitflip indices, so
the even-iteration branch in jz4725b_correct() reads one register per
two errors.  Using BCH_BHERR0 + (i * 4) advances by 8 bytes per register
instead of 4, reading the wrong BCH_BHERRn and adjacent interrupt
registers for i >= 2 and corrupting NAND data.

Index the error register at BCH_BHERR0 + (i / 2) * 4.

Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the JZ4725B")
Closes: https://sashiko.dev/#/bug/linux-b26b7ca0-2e90-4e2c-8a1d-90642d1ffb85
Cc: stable@vger.kernel.org
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Paul Cercueil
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
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
