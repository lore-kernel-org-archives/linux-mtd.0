Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C99760A2603
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GXR5EUYo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I57Pkt7a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MoBng9Jh/tRFGL/AOG4hcjft3DL6Z1VYyYk7OetFu/8=; b=GXR5EUYoXuJEF1k8EYysHTQsdX
	WO46XMyWOTFCany5ceaJnMcu/V5aeHnyPItNf3JZGwtxts182uiSREWoy1uOO1en/dEVKZkGA1uF/
	AAIOq2uWWt6NwX4lbwMCKlfy9bZadHgixCalmk462TiYocnvRAlmutdezE0VGtBWrmXuy0usE6AgH
	JZGJY4JfdXpvpItq8M5okht73+hNotMXcvrZecnyNpLxV72+WHh4A8BCV5cSCxwOmf3Mk1Zv5k5hD
	SFU3oPbmIKtdsgqMWrvHJ5hSEuuP87JHVGU6o/MosNxPFR07kgSF84Z1zyQHorljX72tisGh6gOIo
	4213HfWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTpy-00000004ski-3sKQ;
	Mon, 07 Dec 2026 08:12:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTpx-00000004skC-2yRO
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:12:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CF814503B;
	Mon,  7 Dec 2026 08:12:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796631161;
	b=oO2y4UKXUnR6XXmEk/LUc68EPrwyQemWDQxuuYkiKxZ5L7h8AUsNa6GzyzOLBtZKaeY7
	 wfnzJ0WbWBdGpLuhDnJUq9/nEOF2gcKupBW3vMjFMv6p3lFTUip9crNwnmqHgMxGDjoRb
	 l1hkhqw79klKFGVlAyv7pQOIH2NhVyy5pXsaHmUKbPLKJf+aicam2iPzbtk5uibLg8CZo
	 3kwoTIARuLNKSM4nzAy7VK8UrMRYGp+goivIntyDYKgbYxxmnTGOio76IU/2Sio2Zak+U
	 RNbRY3eI/1EvO+xQSE9JEocvOoBCi8GfCOJPu62hN/aNyC44b502haD9ySk+htl8Iug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796631161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=mf/mkJO08hPNYpOND+7AGohQZ2fQlIwx+/4URrC6WIT20vLn3fjBKG52aUGyJ6YQZV5j
	 E4x61UnMj0y4bv7HUD7Dx5z3KYUHbULGikfXmDJHFihd7V4/l9nN/9FYxyDVOwIeXRutD
	 498JxjYzkbm0jJcsKfBkXv2PjjUSwmck2btnLWhL799PFHmer6C5VZCTdQ2tjinNTogum
	 rmxNZmuoMMgH5XSyWlcB/BfrbNlPkP5b+G22ARDLUmBRttCq3RTq2GfJsaVJVASYtRzPB
	 Jmad0OjGO5Rcqb6h/e9bUzTPFNqvZAHTTwtq1QirNqHhspr5wz2SjyQ/CUsKP1UvY5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 695EC1F00A11;
	Mon,  7 Dec 2026 08:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631160;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I57Pkt7arF6l/puQ16qHBTadARG0D3gM/eHF7WcXdPlfvehuszg0pmr1zLVTF1VAA
	 4EAtIWJ6SKnCcj+lUlDkrjYO8C8/MFWKR3hyqDFRXZ64XTBJjPr+uWoRbcDM61tRTW
	 1hmo6l/UMt+OQs3Ip91lIwGA5XGVjuRWopI4NTFHFsVMT/vBrf1SfhYcPBmUmBibtn
	 51SY3jektHaZyGcqPvK9yNv9w5ejk6U5T/FvEGKvRCEyA1Rw2MEBUNxDpJs77XpD/o
	 Wa2mV6VFSGa48xSJB7A7YJj0gIeiHCkCqqE4RdFcY4dNe5FEcAo5zVv1+tqyoE3XA1
	 ibM4wOk2OkpWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8E8650BB0;
	Mon,  7 Dec 2026 08:12:39 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:12:39 +0300
Subject: [PATCH v10 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-b4-cs7542-nand-v10-1-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796631158; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=V/Eu7PQy/rm4m/Dv+d5mDZd1oq1Ah5yL1sJQX4ZRwnKTT65FbzPUOeD5wgvdhxgggT7/rKNkK
 TqLPyi6cfHmCwrMqfUWoTKwfUXhYhwHE2CllqjwqWUoyC+/i7FleltB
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
