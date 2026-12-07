Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4432A606A693
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pBQhIqq9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOKndukZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UREN2WZUsP/rDqaBNB4VGA2TZxJIRebrJxdr3aOcpf0=; b=pBQhIqq9bgGpW/B4Wyle2Ha2PC
	ldikJNx1YkjLMAyE0TbacXovaRDauBZqfuIkLKP/fg/fzhWcdm2IRknquDgWp56QREVUG7SKpuFRZ
	ayrrtUOJ+MGhkVAtsGNCrWqbces4XzDJot94Hd5Oxa9W0glm3PXIJDRTN894zoV1FB7fE5HyyXquA
	lHGGYuCuslUHXw1UkFYAVCLLyNBLtEIVBmKiiuubnFz4oyQ2ZVa3+b3ukK63jTm4BORpuqDBgCdKJ
	4Sd763XJXT2ifcgzeETPQ2WtsRFMwoWz7Q4ut6HoJXUHa+K70PWjm+QVCJTIu+ZF91GW2cstTe6MK
	Vy5Tzodw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYwr-00000005pai-49XS;
	Mon, 07 Dec 2026 13:40:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYwr-00000005pZw-1Uqp
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA4F262123;
	Mon,  7 Dec 2026 13:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9121F0093B;
	Mon,  7 Dec 2026 13:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650808;
	bh=3qWo7PoukdayVdUQlBPapDabBkZ12SJ48tH6bnPsZuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AOKndukZ+FotAfURcdo+nafcdMhgxSws90WajrxnI8bySF6/Dpqm4d+aFXhR5Oray
	 1+P64FBgeiffI8MImHMF1otmK9+C34BdcxRCqMyL2qm9zYMfbMDANUe4igWb0AqlVv
	 xS3nLGt3Sv3kdrRrJNfwcu5YN7RfG9wzm/KZI8oBbF9C1cXnzuq60UvSbN9favmp6V
	 IkHogd+AzI6/WGXHjAsSmKp1q6X4WWRoTXAMWYPMTX/hcVwFF3Ub4HxyGyxsAN6r3t
	 i3ONVbWldzYWuq7/8Mn+L/lBi/3MUWi5evZkfzPQUPvt60WvM9Mk99Vu+Tuz77D7R4
	 wsHSu8uAoJaOw==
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
Subject: [PATCH 02/10] mtd: rawnand: ingenic: Return corrected bitflip count in jz4725b_correct()
Date: Mon,  7 Dec 2026 13:38:55 +0000
Message-ID: <20261207133948.3527519-3-lee@kernel.org>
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

After correcting bitflips in jz4725b_correct(), ret still holds the 0
returned by jz4725b_bch_wait_complete(), so the function always returns
0 instead of the number of corrected bitflips.  This prevents the MTD
core and UBI from tracking corrected bitflips and scrubbing degrading
blocks.

Assign ret = errors after completing the correction loop, matching
jz4780_correct().

Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the JZ4725B")
Closes: https://sashiko.dev/#/bug/linux-5dc2808f-fde8-49c6-bb9d-c4a5661ec11e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
index 7e0e4c9c43b0..d8a1305426e2 100644
--- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
+++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
@@ -266,6 +266,8 @@ static int jz4725b_correct(struct ingenic_ecc *bch,
 		buf[(bit >> 3)] ^= BIT(bit & 0x7);
 	}
 
+	ret = errors;
+
 out:
 	jz4725b_bch_disable(bch);
 	mutex_unlock(&bch->lock);
-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
