Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B36606A331
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J49qlLaj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTQtwZ5b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kDJaPCPevr41KY+/6UxJ8CgL+FbYlVb/Y8bbLIo/ods=; b=J49qlLajHEftdynwwYEUQYUcLm
	VWBA9iFtwcC6yqIZtQUZbbVkuLfgFb8ZXxidEUgIR7G+1LASIr52ty58Z0AOdtv/NiCRs9kv/WuJg
	5sHDnsOgRwoWE1yMnn4GksKbWEnILvMgnu51qUMtf1mgx2qjDkajtW04djIc2IYCTCQDAasAWn7vM
	GUdq+Z5mSN+W6ZJjHjBwnYeDfaBaD6M+wBipgPyhljiWxA+GDyIMVAbFFEp6LeQeCVJIGlDZYNs6A
	d+skrsZlG4Uqzx1zgHFS+Ud8qkGdfTawoZW1+/BEnA40uGFTqt7l3fv3ax/gadlpkrf5LTG584cyI
	FxKn2RpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbct5-0000000Euot-3gOU;
	Thu, 10 Dec 2026 12:04:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbct3-0000000EuoI-3McE
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:04:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C5AD4173B;
	Thu, 10 Dec 2026 12:04:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56631F00A04;
	Thu, 10 Dec 2026 12:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904277;
	bh=x6U9y6tO7Rz4r8P4QXevvQtYWfkG3cZWeLAXDfdh420=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTQtwZ5b+LZUWdB2kgVM8AZlD/xVq+mue2sI9oOdQYZVICX2QXjoSNj7XvZoBxVQr
	 5l41Df0+KbHsc2lNeCKGrjl1n3APqoZ3sDUVW7kkaynXr/OauGLOBZDs+dRD4hejXD
	 Ha1kDF7UTmbXeXdsKxZSJm7AvJJ/t6go/nfkVg6mo+Bl+PPnn3NX+cZuhpBEC0muvC
	 C7I2obfTJBP3UbGmNfcibC0S4tO4vAP5Vo7yvibHHv/f00LQr1TWNv8TmsjASbmc+9
	 1VNmndUlRPaZL4VI8dBSTUYgb5kisMbI5mz8ovq2f8Ng92rfJ2OtxMiqy35i8ojOBI
	 0Cyj4/RMNlEjQ==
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
Subject: [PATCH v2 02/10] mtd: rawnand: ingenic: Return corrected bitflip count in jz4725b_correct()
Date: Thu, 10 Dec 2026 12:03:26 +0000
Message-ID: <20261210120417.2190495-3-lee@kernel.org>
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
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Paul Cercueil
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
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
