Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43D0606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 01:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=feYIN552;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RRelZ6j/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2vy4fFj5bB8yRAhXsfcDtUrdZv8nFAplaqehbxynXNI=; b=feYIN552jdp8xg6qXj/SOboGUi
	oXo58vr0+On68L39g5iJfyH0pjhb0MpoEPUhUgx+byKv+QbLF8w5tSq9W8mthDCUhw+iezayLSD4D
	mtus/+DG4N7vM4W9WshocQF1M+yq3t6pJ51JzWjReR4kMYxKQLiiuy3WiQjQdSs7j0bMd+zFbQ736
	mc8XCKi67LQJP1CJdwiphk+eXdGT/HFPVOCKrTfeDw0YcJ4aNc/4BaanXp+88u5PocUBpiwsQvYPp
	z3tiE3XN7tZ/zJUsKmuXPkmjMMVweV04TM4ehphhdqtZYDv6tXdxdx5qhN2MtrZ2YJRAmOcH613+e
	nmRoFKVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIZv-0000000GNpv-3cPp;
	Fri, 04 Dec 2026 01:59:15 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIZr-0000000GNox-08pw
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 01:59:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=P9
	jHVLtdsOzo6x6PkMoPQKOE3GKRCcSDGAKXbbt/sIY=; b=RRelZ6j/eonvlsqX9Y
	k22utb/ZrsfI+tYE3URUNXgGAqwLi3I4Z00VQQVD+PwXdTEqzE1SqJt0feHKccgt
	0pjyFtueQRK83FqG/tDrYNBpaHidW1b5i207QJUdkzq50j0tJG3I4uhyVvPOuNJJ
	ngYE8aUiVV6NSCMTe2aK1hVfM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnA2xQHhJr0ImvMQ--.21421S2;
	Fri, 04 Dec 2026 09:58:41 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Hauke Mehrtens <hauke@hauke-m.de>
Subject: [PATCH] mtd: rawnand: xway: depend on MTD_RAW_NAND=y
Date: Fri,  4 Dec 2026 09:58:38 +0800
Message-ID: <179634951882.74470.11507529546459165045@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCnA2xQHhJr0ImvMQ--.21421S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF48CF4DJF1UZw4DCw4rXwb_yoW8Ar1fpa
	yDJayUCr4DWF4FkwsFqa4fWFyrG3sxJ39093Z8WasY93W3ZFy8Zrs8tr17t3W0yF1xJw47
	ur9Yg3ZYkFy5ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRYjgwUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hL6w2sSHlKTnQAA3+
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_175912_949919_F935A69D 
X-CRM114-Status: GOOD (  11.48  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The XWAY NAND controller uses built-in platform registration and calls
the raw NAND core. A boolean controller selected under a modular raw
NAND core cannot provide a working built-in driver.

Require MTD_RAW_NAND=y for MTD_NAND_XWAY rather than relying on how the
top-level MTD directory happens to be entered.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 73529c872a18 ("mtd: nand: xway: disable module support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Starting from the MIPS XWAY defconfig with MTD=y, Kconfig previously
accepted the driver with MTD_RAW_NAND=m. After the change the driver was
disabled with a modular raw NAND core (also with MTD=m) and remained
selectable with both cores built in. This was a Kconfig test using the
kernel dummy cross tools; no target binary was built.

 drivers/mtd/nand/raw/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/Kconfig b/drivers/mtd/nand/raw/Kconfig
index 1f4053e531fd88e2c25df663e82b122e0dc09bab..64ebd3b7a7134efe3c06c3c1c5f170cc495c070c 100644
--- a/drivers/mtd/nand/raw/Kconfig
+++ b/drivers/mtd/nand/raw/Kconfig
@@ -285,7 +285,7 @@ config MTD_NAND_FSMC
 
 config MTD_NAND_XWAY
 	bool "Lantiq XWAY NAND controller"
-	depends on LANTIQ && SOC_TYPE_XWAY
+	depends on LANTIQ && SOC_TYPE_XWAY && MTD_RAW_NAND=y
 	help
 	  Enables support for NAND Flash chips on Lantiq XWAY SoCs. NAND is attached
 	  to the External Bus Unit (EBU).

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
