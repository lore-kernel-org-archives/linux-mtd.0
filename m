Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9372B606A32C
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 03:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LFnBv+GP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AeVuU0CX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZXoOZcFft2mLzvX18AUsbZGLVfbs8anAN6BiNeVyhqk=; b=LFnBv+GPGh3/NqmlvE1Z7U3wYx
	JoGsxjgpmCCrypDglYJoC9c6phwgS+T8he1OFMP6Aonic+V+oxQlPMkgMvTsof+o+29CVS7IxTvHa
	7smj/H6RrzEPnH39iBZLwnMAgKSq0AHRw6pvZEZwT9x2aVr9O1ASk5ZkxkdY3pbPP/xjBUKnI0r70
	Fgo6T6aGI2YfGJFp2x4pyYHZUmdNgza8d0+x9u7q2QOykUKWNUsrHJW5etOnytAhOg9ZuFa3p7FJI
	YKRIkx5sAK7/8XGlgDmvkS0nl5JyJt4QwefJi14TREl9fO6jnUW9rJYHZy8iLf/Xf6oRmJHb2gDGd
	fPpEwsGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxY3-0000000DNuA-3yRU;
	Thu, 03 Dec 2026 03:31:55 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxXz-0000000DNt1-22hf
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 03:31:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=CZmObGf8BpAqS3syfTOnuHGAkenKqyh8aMf39c9YeU8=;
	b=AeVuU0CXkuQpxXUVTtW08F1agWsSWSQDWv3FkW/9alOQSDlB+WVgEm9VGF7kdi
	Ou0+J2p7/dcAhtO6kcyqvpeN/c63H3iVTPq49SsW2iuk38HledRurayIFGhjw1/x
	l6wZX1FNnOfB1nWFq1x/odO8c34RW2VFo+pZ7uEcRxVt8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCnQzeX4hBrAbUEMA--.33804S2;
	Thu, 03 Dec 2026 11:31:36 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: miquel.raynal@bootlin.com
Cc: Pengpeng Hou <hppiscas@163.com>,
	richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Andrew Davis <afd@ti.com>
Subject: [PATCH v2] mtd: nand: realtek: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:31:33 +0800
Message-ID: <20261203033133.56889-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCnQzeX4hBrAbUEMA--.33804S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry5AF47Ww1fGryDJF43Wrg_yoW8Cr1Upr
	Wvka4j9r4xGrWrG3yY93WUCFWrGwsxtryUuan5J34Ivas8Za45Ca90qay2q3WDA393u3yj
	qryrWFnY9a1DA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR-zVUUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Ri9hmsQ4phnRwAA3v
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_193151_976272_2E6E319C 
X-CRM114-Status: UNSURE (   9.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Realtek ECC engine uses devm_regmap_init_mmio() but does not select
REGMAP_MMIO. Select the backend so the driver can link without depending
on another driver to enable it.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3148d0e5b1c5 ("mtd: nand: realtek-ecc: Add Realtek external ECC engine support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Use Kconfig tab indentation throughout the affected entry, as Andrew
Davis suggested.
Previous version: https://lore.kernel.org/r/20261130130844.79829-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/mtd/nand/Kconfig | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/Kconfig b/drivers/mtd/nand/Kconfig
index 1e57c8de857825d7ff87519b5b0d9a768aa293cc..7a7e8854a2bf7ec0120eaf56e23252e863344aac 100644
--- a/drivers/mtd/nand/Kconfig
+++ b/drivers/mtd/nand/Kconfig
@@ -62,12 +62,13 @@ config MTD_NAND_ECC_MEDIATEK
 	  This enables support for the hardware ECC engine from Mediatek.
 
 config MTD_NAND_ECC_REALTEK
-        tristate "Realtek RTL93xx hardware ECC engine"
-        depends on HAS_IOMEM && HAS_DMA
-        depends on MACH_REALTEK_RTL || COMPILE_TEST
-        select MTD_NAND_ECC
-        help
-          This enables support for the hardware ECC engine from Realtek.
+	tristate "Realtek RTL93xx hardware ECC engine"
+	depends on HAS_IOMEM && HAS_DMA
+	depends on MACH_REALTEK_RTL || COMPILE_TEST
+	select MTD_NAND_ECC
+	select REGMAP_MMIO
+	help
+	  This enables support for the hardware ECC engine from Realtek.
 
 endmenu
 

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
