Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15936606A682
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 19:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k9BRR0z6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzPRUMil
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MoBng9Jh/tRFGL/AOG4hcjft3DL6Z1VYyYk7OetFu/8=; b=k9BRR0z68WcsqMioNP+eP9r7mh
	PNLygw4/7nlj2GdsSp0vWrGHE/w59LCZjOLrffqQ89V+4p/JXy7xYIDAsYpBRsm03Wy1SeEz+Ii+C
	A9e8gqm2Qr3eL7OyjDzAOZXjpfy3jMicuGF00lRsY71rNkNZtCjbqxw4YCsfqoBmRttRH/HrLXJNz
	YYkQEzk3ukYMepvE2Jljj9jSu9fsH9iYBrZc/Xc9O9XLB/h8yCRMB6RPHRK348+GDcZZzPKWIvnfT
	OYOmnNv6Bd470/xpF9749leteF7XqNuk77rDl9XS/PaiBQpVUoOCCiW/o4JCP8EgwVSn9ljO+siAs
	r7QpLgUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeVZ-000000075Q9-2SgE;
	Mon, 07 Dec 2026 19:36:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeVX-000000075Om-1szz
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 19:36:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B08E5623FC;
	Mon,  7 Dec 2026 19:36:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796672178;
	b=C9xszlU/0kT8UNrjhQoXt5BQC0UVlmRiCiVjo39WtvhJYQp07aLJDsr+S9f+ugHjUmfm
	 r3dS3JvLDfNrQsvLGsKCRpybLFCPe7fIOIqklEDN+5trvfcpRh0sr57QkiuLe6BLt08Oi
	 CTMoG4m7jPc/y4/HiQd/f8ZuXyJIVoZo2gyNrplHomvP7Rl9smj/hnojuYOJE+dLwOtCN
	 o6ojgdxYz6kFI7ZcAiabMKB6ypvFLTCSCtI5SQum2lk3TBDNBatu7Hjy7l1T0fTVoDuG3
	 1ED7O2rzGhiposeKFMzQg2vA/gjKkdUeRnIsAC4OE9YiesNSoDeHag27NaP1irAS0oQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=BZPSLfd6c11mwG8MMsE4CB0OCvALz4J16RfUmtOXWU9g7ZV7yHP1bLr9t2oPu6yPfYxo
	 2zWZp/9i1azCtrtJy8id1+67rvz7ly6eHj2gRxBeOaJCGcuQIqptZ7xaufq8argQ1xnGL
	 uETJACoPII5jmLfswQlFzwfYcSsCM9lgS+BROvJYq2PUji66hTNrWgGJ2OSEwqMs5T4I4
	 3bxISu/ULVsggqlQ/H5V/B/+HOvB5V1gf8XUOekBpoZpOvp2jH8sbCUcYfAmJX1uU9eSz
	 WMbCqDilUkB610bXjeUnHauCVOEQga2Wfp3JBwikvIw6oc4JhPGxT/qa7jVVU6XG0Aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C862F1F00A13;
	Mon,  7 Dec 2026 19:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672178;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RzPRUMiljEScMZMPK+QI+lgP/9e78Qlwt2Ao1lJyw+LCzpcW7JTv20HC8sAraBxWI
	 7djug5TXYWksTqZe3eVkdajMINsnjSJjOtaBp4O49CIASoh6iLPeUR56QHIu8+n1mK
	 hDmAAlkd+RUB8n4nfU/svCqLSVbvgTiQqtGxoclkaDtuXclAJUNqbU0TtR/FyNTzJg
	 j6peha7zEZvBhqoCJpRqa4C/eneZNQZMXwOtpLLEMwUx+Wvv6uf52P0RpVAZAs47bz
	 qUZWaxzDpldUHxKoTkpkZeeiM1bNrKiD5cIejBvAaRRmmXTo1yK04PiCmF5V7gRKvA
	 xr/5bPochCRfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59F2650EAD;
	Mon,  7 Dec 2026 19:36:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:36:14 +0300
Subject: [PATCH v11 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-b4-cs7542-nand-v11-1-758666f732ca@gmail.com>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796672174; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=3DW8YyuY7Bg+Hn32mzVUmBYVFfGxPEcVh00EjMYvIgetWEGml/7OzXztQrBuFJwYE+xpNhAes
 2HUdwfHccI0Ao87LGDsgZUyhCRVzTG+VlNBwnN4oyIIzmzK5K+I40VT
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
