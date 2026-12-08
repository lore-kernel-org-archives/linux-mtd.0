Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A96606A338
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 06:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JMReuc00;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMH9UcPV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MoBng9Jh/tRFGL/AOG4hcjft3DL6Z1VYyYk7OetFu/8=; b=JMReuc00sAzz3FzjMnZRYcRiYG
	bgGmq3W9jaAm5nvWMgNRTVJOklCfmZ4w7Wh46tPwre+/rn1Z23NV8KxzJxBgsxueKKXGIrpDiuowR
	RGWyEyBOuJysrnGyU7zifdvgbFOlb+y6QgiZB7JXMt0G9FW4b9UaV2jYp1pjdw9F0L4M2hnVNPg5a
	UT4S95bpPnZJu8lz37U/4Ak/4q9O0P+du8MUyl0XwP5yEwfUdFYN1N4sDnEhEkcOpbcMuWxBpSwBp
	i+Pe0Lwavr9B8nuR2wAg5TzrpCUsI9vlKjmKXNFKH8BCV6X1y+9PrgPOZ5/ql+5UpTsDZl+TpMCvJ
	JE9+/udA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaodN-00000008HAw-2fES;
	Tue, 08 Dec 2026 06:25:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaodM-00000008HAC-25kQ
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 06:25:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88D0D618F2;
	Tue,  8 Dec 2026 06:25:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796711102;
	b=kx55GV6uE60ZfVx4SzyC85wJjF4QF6bUNTJ99zVmxAVMN7WLH/9nhY+nUA6yNHZn+pOq
	 Lk5ksZSeCzvXZsrFfyai/sioo9lf87X03m7KKlgZsNCcefMQ+k37bGRDufeAwx09RBHiN
	 W4DFiLuVk20gV9doZGUcZT+x2uuVdt6cojh8c2QEgJh5uKo48Bep++hxx+Ymyp3w8/QLp
	 PbHdsqn5EYCVUJU+S2/7QbOAb6QpxGMOAOujumXus9bFWFasWNJTE+J2gU84YPNFCkxgL
	 a4AoeKY/fRQ2PqFtZdyG9mO1gX2lBvtgsZFbLX1dTSBgLEdY/16iE/Vis+2IR8PzGjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=GGfDqE1jLN+EffnJVsfWSmdQ4EPQhMVrQm3ce5iNkoDjN86Hx0TmTUyvr3dkeQQhGfRn
	 ER6xpq+08TO7qT52b4Dz+hJB52BtRzGI+TvNHLK6oYRIdxBmArAIV3Qn7gMgaS/klCAdX
	 3tiDU4c8y6qtZvKpK2BhYmn+lzpeDkeqd8JlpldTR+VtMMFHJELoa7Z5ETdycYXRumdQ+
	 8r6MUWA63spmNM/EO+BiFZsti+Z72xnVf2cjqcgN5LcI6vPlTrK8b4Q9lWG0wBvonJFli
	 U53F+nVurt1ISMGDlHyO5y0zGRQx4weZUWR2RezG/inJhrAEx58BBQeOgU0jR8+kHsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7C7C1F00A04;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711102;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lMH9UcPVUsTiV1m9ZdL35IKTLoVv3YdLozPrr6DuAaaAM3R2PYlFjMmHZGblNShP9
	 /2+hcIx6TsE9Sy776W1Xw3fAwEqbxBNq4t7VBJxmF4ZYcPUzsvJ4qU001LimGnwT7O
	 Iq/XQVShJ9XMavFXLa8nM0UuRaMi1Hn6ICiJUDIkmKu2gN895/DyLNmtZS7vX3LwUi
	 2crt0liR33NThO2V725bDp308tqaFQfb53wJFD5jfeBMOgHFV9Mbos6krhtiQgqiMZ
	 KVEfBGJB30QrbwThB7ygPLnUL9FT83qAQC2yeSfnn7gXIsT4jTFWdzVIbPWZltHpQu
	 UG9CzGMr1uRQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FCA65118D;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 09:25:00 +0300
Subject: [PATCH v12 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-b4-cs7542-nand-v12-1-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796711099; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=lJKQHx6uef0zVEyTX4f7jXh8yrbpFHTQRZBKHRtUeDm6CMx8ur48lHwruqQHxAytTj9aRaop1
 E697VrMfoBiCxVFoWJ6tc5nDnudd14B5JYTUo4SBnsP1nOJRSwUDfZw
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
