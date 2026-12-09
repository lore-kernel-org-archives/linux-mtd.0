Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC451606A6AC
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dgmk0ij2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXFSGY8U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MoBng9Jh/tRFGL/AOG4hcjft3DL6Z1VYyYk7OetFu/8=; b=Dgmk0ij25Zmfjlef3g6BNGetJ1
	lMXuiI+PeBwf5bYTXn7RgXsTvp0I7D3x8on+CrNA/U5/KbFAWz6G5BABUHiB2yOBpAoQw0SN9zaJX
	Kw7vR6E2GPRG92NaB2BWQC8/ofcVNkxuBIYYHyMipCRKLysq2drUJ1mFrawonUzX0vrZszlDbKzpN
	75Y0Y4z1y+uzkyMNb7fHTGjOkyWeycDxt5s6UBWQjQ/bZQnYZqatWFeB5o3oEzU+5xQt7dEtoUFot
	UtXoQ7WIQmSivjlr5tROVp/Y2U5ut5Z0iURm70YINTykUhzCihWT5fmNcY1bvIXtm+CZKR31uDSxD
	6H3C6Iig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExK-0000000BZOG-1EJd;
	Wed, 09 Dec 2026 10:31:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExE-0000000BZMK-0DtO
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:31:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 321D5609E9;
	Wed,  9 Dec 2026 10:31:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812278;
	b=KJkiwEObmX+kIwc45Z+y8nwXlCVpli3/KncPZ6IIQiUd90zn2ZZAFSWEWer2BzgxN/0O
	 7UrCYzp3hN/bk2h7Ca4tiq3y6A/ei/lRos2kWQifgbx1AAm8h4D5NBKvJjWkQ4/opBd7c
	 +inXY+SCGmHOz39FfQDBoPaHH0IOPZgv7QQLj59os1izzKNcrccVdjyDXoyFvx7IlAa+6
	 OC1IbeQ8fQdlQ9TY+fLoMeGHUfmdIkST/0qBLe8b1w3zw4qo3fcctNqov/gPI+G7ksPM9
	 2XrAoDEZOK7FUtTLdbxgz7LzDA+HRAAxlfR8jLGg0FV5g7IFXG4yi7SN/rueyccT8Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812278;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=UcftvSHDnjjzyOlWCv89c0Uv8OeoqfSuu1Ha3+grYQShXZQPD38qVElegNUCQpppxkLI
	 YQvhGgYzFGxao0lLNbPatellI93uHvLb3BHVl+Um9qkmgUhUGCuBnSlauW5fkBPip4a2O
	 oOhJ5fufQNKYlFUqat7ObkHx6QWbWRrhLThqgJzX51rOCP5PFtsMvont9yiLN9RZxUqaj
	 yG0L9Fd80q9S2Eqw48y8Jt2iuqVsNeAbOqNsaAWZvk3GGI4CZFt3sXHVCnJku7wa1taiJ
	 +pWo2yxXwOMJxr9gTj7VlyPXfI8h4sn6ZUzmUHuCAey5y3ycrYEdY4nKgtLb6GBIMmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 61A611F00936;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812278;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QXFSGY8UvarqhDaCDLTIaTDnVqGUqt/f6yJ6d8VAQp8OAItG3+9YwJC4UjZVY9ma3
	 GCZKWt59obWWEjBPxjE/5yIY2BVNHstgVXi+I9dMCOcg4GajmVXtegwd5Kgl+GtMwE
	 n2Jop6L83FqpUcYUANHq6JaTJn/XNz6YiR/3glJqpjO2MbOSP15Gk7cY0VzRaz4U3s
	 TnclENPK1qBh4smocpSj3s4AiAzkbP9qOgrTQ2XpGczDPI7bH6LuQjWIBQvFQVCeWO
	 hDyZw6V9JB9/yFN/9zBSurJqMWgXSsNv5J7Kl12Y3Z8S9zx5h5qdZymIHtztxhcVGz
	 wozLu1TcOjgmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E359751851;
	Wed,  9 Dec 2026 10:31:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:31:17 +0300
Subject: [PATCH v14 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-b4-cs7542-nand-v14-1-4f422ea36109@gmail.com>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
In-Reply-To: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=AmLV7I0P87PeTzdsAOXCMr57ekQ81eIL2lJb2u/KGegKBsqa0WmI8JHhpNwYIl77x5FXJyI3V
 7rHWAuvwjGRDk+0CR3I+SgrZqpuoTjkfi6aOq9aj6azccWFW393y7kX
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
