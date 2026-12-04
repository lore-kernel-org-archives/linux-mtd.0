Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D33606A687
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 14:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x1YPnNz6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4OmEznI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MoBng9Jh/tRFGL/AOG4hcjft3DL6Z1VYyYk7OetFu/8=; b=x1YPnNz6VFFvjYX0iIgASK7QNS
	Jon7+kBgeN4LnQBMelDw2AWe390UfA6kIlvgGe9nqqEPin83V96Qov/iAdrZF1PEGI3bVm1P1fvbE
	cNcLMNzmWm6KTQMA85HmzPf4ybrrOufDRXBX3wbZ10ysB8L9hNmUNguqRwW1RQBKwBSB0Iqe+y7aF
	E+G+oHppFUC1Lfgf3ZyRTDdq2/GP3TW9K0ll1/ObJQJSD5cEGM89C+gMYc51IyCB1A9iPxXPEd02Y
	JkOBE1wF11rwzdD4nlYHOkklx6ZaJpf5lORifTm1qGjfAp4D/hgkjVeUPThdPS7qaQLbr1pg6rrnY
	cbjfEjbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtT-00000000WOJ-2ENH;
	Fri, 04 Dec 2026 14:04:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtQ-00000000WMr-07go
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 14:04:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C45EB41F3B;
	Fri,  4 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393047;
	b=RMoE0If/NPqApAUJK98Bj5OsP7x5T9iSxRvTBgcGLnWHL2HXgHy94dp04sGdyjOcuf/I
	 lPczPsDfvm7VIZ6hbuMokZHbBBoLmKWicvfYLepXsWCZMbpdlnfsMaA3CMcgU7FjNg3Zw
	 tXNBAqIsjReLMOqP2jxVtvdInFvOIBi1U6yKR28+q3lxswp8n3iiCxdr1z7QWgeq870v8
	 7P2yKqcjShclhI8ijwiAJUIHQ/QTCaxIJUgt6RzwHM7BOnrX8wKGVxi+GrDoqACLTNAkB
	 4cVk4/dkT0IT8o1pWWzR3W1WYmHFecO7TwkCUoUXh0LAWFAAOTAd/AXS0AXjBSuLl5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=HJIF42ZrtA8RvJqztOfdUY/id/0GGHnu6DAMr1myps0bG0xDwWb49NnFtGxa2CHJoaHC
	 KdREZNMTqzBG6VwJV4DqV1o9bcaPbXfyK81IRqbcRgN5TvbxF5Bfzawg+bgmmounubsRL
	 hmf48Cp3OolTXQrNYn/JCuyxEkr1HFrbSAit5ev2muy8y53l++b7yCFTeuvolJDmRTozq
	 uE5XdKsei2CheZpina+zL5LT14Dk4puT8hKeRMiDA3CgGy9ZrOvaFwbRtxYEzJxCDfaj3
	 7TW8mRv9MCZJu1pjzawr25LIEFX87uAtBKrR9wZRKOFSYhE2QMWpqnmfjFRT6f0ctLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E3871F00934;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393047;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H4OmEznIxugMJFGn7FU1vCa3BLWl1Ld6nRfAglbCUXf6GjYCKtMXHonP00SGi+j0O
	 h9wbteyOpf58zkoVrG6z2c7tyYFPZN3IvoQocxIWWTjM76RXTMI8/pikCBwcH3e0+O
	 7c03yXWLtwfxUazR1yuE0YUDr2YgsiJm73Ebn0e3ZQEhPCvuCk44DiWigf0/TuJrU0
	 obQXTyq//nfuwAgYPaoa/71IGSVkVrQo84CrDr3nNi3/xDJxWB3ffCRxKCzOPjSClU
	 AXjugP7TNtmnAZBw4JUyPuXHdiUOpdPFKy3mSLpzQuDAYt8gn+KxVTfoAMyWk4LhJd
	 YPp9pYAz9DZJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEF694DB27;
	Fri,  4 Dec 2026 14:03:53 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:53 +0300
Subject: [PATCH v8 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-b4-cs7542-nand-v8-1-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
In-Reply-To: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393032; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=43vdBxwWkot058vyWhNXU9mdvHySBjUfxefl5td0MW1wnNvHHmB5HW0i3NGFSwCHtQmQ4DZ8y
 RoZyOBmBS0zARmOjEWb3XTxX5DUOeOCYgq5F2qRJZSLOJPg8+twNvVj
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

The ECC_NONE path installs the generic raw page helpers unconditionally.
These helpers split main and OOB accesses and split the program
transaction. Controllers which require a single transaction provide
monolithic raw callbacks, but the ECC_NONE path discards them.

Keep the controller callbacks when supplied and install the normal
generic fallbacks otherwise. Use those same raw callbacks for page I/O
when ECC is disabled. Preserve the existing OOB helpers and geometry.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index fe8c6dcc9..200d507b6 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -6301,11 +6301,13 @@ static int nand_scan_tail(struct nand_chip *chip)
 
 	case NAND_ECC_ENGINE_TYPE_NONE:
 		pr_warn("NAND_ECC_ENGINE_TYPE_NONE selected by board driver. This is not recommended!\n");
-		ecc->read_page = nand_read_page_raw;
-		ecc->write_page = nand_write_page_raw;
+		if (!ecc->read_page_raw)
+			ecc->read_page_raw = nand_read_page_raw;
+		if (!ecc->write_page_raw)
+			ecc->write_page_raw = nand_write_page_raw;
+		ecc->read_page = ecc->read_page_raw;
+		ecc->write_page = ecc->write_page_raw;
 		ecc->read_oob = nand_read_oob_std;
-		ecc->read_page_raw = nand_read_page_raw;
-		ecc->write_page_raw = nand_write_page_raw;
 		ecc->write_oob = nand_write_oob_std;
 		ecc->size = mtd->writesize;
 		ecc->bytes = 0;

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
