Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B212606A681
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lup4TmPp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8GgZP6f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MqEHMOdKkWdn5KoPUafTS3psOciaAuK9qwCBZpLFQyc=; b=Lup4TmPpCOtgTVkhPq/0XhPL0H
	CEyeRIdzunPQcqQ2NnrxJkG23+3ApVvW9ZxWCAUsqt9zqc293rAjY0YQsThX1V9f/bTDclor9H6Tw
	dMEpL1AIViKpLWjYU/cZNFTEYukQ++IP/Cjg2wW86ZE9wqZyudHtzpiLfEe9VBMTj7HDHo8ooDqLO
	IR2MkI/L9KTjo6NZjgwmhnhmWn0k/iOlfR8HGtcznZVDO3zq7K5gecpWCeXhXJvtuHp6T0jGb6Qag
	d78yrTJ3YiSUFK+EC9GvrDmZGnP83Sb6h9+rxZBfSUrZr1qoZWS3I89vqU2eyFhkRwYadzeI2owQm
	N7UzOV4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgo-00000002bH4-04G6;
	Sat, 12 Dec 2026 06:34:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgl-00000002bGZ-26Sr
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:34:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A023844B7E;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057274;
	b=H3XBHOspO5ZTSX4f9nQ7c/uuogXQy43T2IDE9+4wdRgO3bVVSTT1flP991KYd31oYfwU
	 nc83RK4WdRBaq29W+80o2h1YoWFA6OYD8s+Gegxb3aG7586eqe8bLSS3lcmoAro9NhlL7
	 Lrw9FvZqpBcPLz0zLjUo7Zmn5ho0qSCMXBD7Us1LH71785Kn7ldQXLCWQ/aly/4X0LMRA
	 +xJbfGbjkLUdHP5NTbDRB6loV7gaxYvtSIRnbJYJMHg3Nng0bwGPJgjIm6ge0CRoi3QUW
	 ENlYh9WD2YKZqTcWNgEErXaEMiDUZr36CJMn3go0CstXdmXIg2+NLHZEok9o9uHW2GA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057274;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xBtJKwksS8OUexzV0/A5wvFabWr0fRp0oVfGCUKlbK4=;
	b=FYW8vI20SnB398IndYbJtt43ZzGJoclChF9QaWGwbqeqXIEQ9BUzmmQXRawGRvSrg+ed
	 YE5USve4XHZsakJk3w1Nyd5dp3JobSuDUaMlg+Z2DP0dmZBV6mqf1T4l+ATFO6hIZ/2RW
	 f46QU0x2eEx+rwTXCz6GFNackQaYMkNz1T3UYOQE7NuwrpK1vdYkClYdF85U6kEKWNriE
	 FcL9wHbZFeaJL8uNNpfCjDrXkrpqN7DnLRWhdtTwSFemUn/iUuzk0lZcyddTtUG1XTYu0
	 VmZx/mpja/7Ym3hlDAvJz1XLP0q/qWl2caFZ948e5XjqfA0QDsyD9imRHM+cZOybGWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07A951F01562;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057274;
	bh=xBtJKwksS8OUexzV0/A5wvFabWr0fRp0oVfGCUKlbK4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R8GgZP6f58qMPXebEJtKQBK4hwLxfjebhmtevRWEcnAz4VLkWaw/9X2nDWGB/TyYN
	 4kFA2FTpj9rZAMX9w9XHVclYMWPRwgyUqWoRzYPJ9CRPpz3QKSm6qWu2quufhYRTmg
	 PeLnFIvlHcHGWQ3NsahXRAHPD1OO02H9ttEHrQ0qJHIAD50GJDo6+y29pCg5zHYnQH
	 uV8bJPG0JA8mbtNODNgBH5E6/mEu8tQg2JoPOGvdnHQQ4rY7kU6mRUmGkOui4i3fX3
	 KfgUt6FLeBrfMemv6W0seGD2j0uz9c9Ikxa2eHjkRaK0ex9xryOsyO4tt+hRJ7cZHq
	 z1wyz2uTSySig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FA8D52CCA;
	Sat, 12 Dec 2026 06:34:33 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:34:32 +0300
Subject: [PATCH v15 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-b4-cs7542-nand-v15-1-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
In-Reply-To: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057272; l=1619;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ndNMXaNVt0TK7DnNpupiMIoJ+/vj81MtQTfkGEmXoqo=;
 b=tyNdM+fS+WRE6bZoZGOdTsv6pSdAPoFCdoN4gnH7YxOSmWjqFQtkTLZJsZ9Epz6ZVUh2bWyz5
 jatifUJq/6nCJjCiRtMfXaXl7KgdvVPwHksRg4Hy9y9QFogSLhDpmu0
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
index fe8c6dcc9c07..200d507b6889 100644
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
