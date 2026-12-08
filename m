Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612DF606A6A3
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 12:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4LlZiH+t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSvu9kvT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MoBng9Jh/tRFGL/AOG4hcjft3DL6Z1VYyYk7OetFu/8=; b=4LlZiH+tbu8ewRRAtAnmW164kw
	NGqJuIQ0ekjKKA4gW8Esp+IBBakKCP9YmZxCfxyYr4Rtc41DEeO1sE9nIXRqh3hIu2uDa/Qcv5MTN
	4kAh6BWrcQVqjfafxbeAp68hIic60vQSUpouQcONJFsfsW9IsJh5CPqFnXx1Ss4C51yn1Nr7qdTEu
	ZxnRODcmPpEULZ+gRpg+8M6BOpwww0cNfEM+LbAz03w6wLQXLPp4jnIf6zviLKyigq+pPNSbRAkm0
	fnbYr3pxqaDQhNAkuMDTLpQkmGtG20mOyVfCbZVG7z+7C/qqHEelTYdq4qVGUD/733n03licikrHO
	ws8J2Zjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauOh-00000008y20-1USO;
	Tue, 08 Dec 2026 12:34:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauOf-00000008y1V-3T8p
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 12:34:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0FF2C62165;
	Tue,  8 Dec 2026 12:34:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733256;
	b=dcX7nLXVfxgyowrOQDxeyEklcGGWmNb4wCTBDtaC6evY1LkPPAfzqni8jSBAt/4hnmmA
	 RPCeu5U4rCMQBRtodfSWu+Sbdqb8UnqFjQctjoDR0Hl6Vv5EU1XNGew9WzHw23pDo0SCM
	 ldC+PAphQDn9DpPS/lGQTB4DyInbRLYUpilsVm8Mrv8um6E9kfet/KzRVUEq8RALvhOrd
	 5kO3iz4/xuJvhMRMjSz67BLgb5dqQ7cwxURtcStrEwXvwW29lLkLQiM+H3+zqqUFbJl+i
	 ZqGF0EzsVw9jx9vl3frwaNbQPox5OqIwYwtX8ibbncAOxggj9jjCDTU+HslJkHV51DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=UusVx3WDO/Qc25PckLGhkkoW3WuwTndh/SJ1N1eaCaqhQCn9jAy7uwfwCFWFFgQW3H8a
	 yolHt3P029hAegnb13Pk2/1dEaaVD9H9UdXYAa7rO6jGpSl7l/Mty+85ateApsnIoQiGK
	 kN2qVjYU+BNH2eydz0K8Exngc7awCgxJt6nFPCgzZOH5TUsCnZSOBEB2l5gWp2fcrA9WT
	 mKivrKJE71dE6tbtzhNXEhGcQVmu66mM842wl+S8AZ2KDI6OgXTYmyK3dyYKWXHkUu/qm
	 gqtDvaHr27LmMHxgub13TiJzY8G98TNMRccZmu+2dZysuWbQyI9XGlJGwM3hLaCvO5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30B6A1F00936;
	Tue,  8 Dec 2026 12:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733256;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jSvu9kvTcCzctmCjVvTWKa1IJpWXbNrJbDtfiK7G8C4lHgSZLOvg5Dgh54OAaBRNl
	 tILyZEwdgqY05GMZzrV4JeBijN5deXywyW9FlNMtjRXA0WlhASvQD2bRk38S5I1c3X
	 4Girf5wLOmtNoXp/dT81Z/Y1mlae1lndUj/KAhMaN8vGJbsk1d5x0HLR/AzWkfPE4k
	 SKiUYC+AJZe6GwrdBnXZ5q1B3AWM5PIfdBWwo4slfUVLXhoP4l4e5NiC8hv6hUAgxk
	 qWESNgs9v6y72SiTBrxNLgHek5PB96wYddKmq7v4Rt8I+6LjoZn78JqrhDGVw6Oshc
	 qaql/ypwiwh9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B327D51317;
	Tue,  8 Dec 2026 12:34:15 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:34:13 +0300
Subject: [PATCH v13 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-b4-cs7542-nand-v13-1-d9af48960d05@gmail.com>
References: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733252; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=mbGkmUHi2mRO+x/w//eWhwD4KLwlFzLglniyS5dCn+pXuHqK5XNMxlF0iYpnmKjptTKkVUFvs
 7khtG0wDjXYCZ61smy5uhwmRWitelV6ONvJo2wcKkPnZf7Ix9V3G2u0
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
