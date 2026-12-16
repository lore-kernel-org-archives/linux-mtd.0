Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73307606A32F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 09:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jK5TnOQt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m0KQUCPN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7IsDiYBkz96ZVTou5Oi7xWEWR281iQbej9Mq1y9IrKw=; b=jK5TnOQtdNvDYX9AuedD1djGGb
	KuTG0ePDljcBTYH7bmgUVudJEn6MrnJw/ifjiuARIxw/yA8xnwBdxVGfPuxYbmTUdmLnteYzDowVI
	DAQZicUN5CrC4VzuhRadoJr5zMd8h0Xcb3oy+iWtO4R7darupZrVJdQael7PS8hPv/c7b9PcMcAnL
	ToSaCQL6R9dzmVSSmwex6Q9EaTm1nWLhismL98H7Sz75n8aFuOnAc/oGB9bMR7PGQ7xCyCI6GkPzd
	CbG8sUm+mktEWVTHOQGhBvzNcmUBENu0EqeNh3XNmCA8TrOgSuEP2E5GIPY49sAj9jQgNnFY/hm6R
	pRcc1F1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmy-0000000DGUZ-0gF8;
	Wed, 16 Dec 2026 09:59:12 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmj-0000000DGGL-1CrD
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 09:58:58 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AC029C07291;
	Wed, 16 Dec 2026 09:59:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9F7ED60887;
	Wed, 16 Dec 2026 09:58:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8256F103C1094;
	Wed, 16 Dec 2026 10:58:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yKfuMyjTRivNAjZ7wDOjn64HZLBiCiOwlPT06qLhlMQ=;
	b=m0KQUCPNVg1M/GvbH8cUE1qm6ULcGCVLREng/Cr6UJaSJQZILeKhmrZurgLI19YJAdevLJ
	R516lTJDKAP73IIj0qb7Ruv0ePxXNFtXIi8vavpXhCCGf3IZkJKD5mmRL7UcglIfHE7BT8
	mNdYtpQ+lTUsmHUkYJRONA000qCWnSOvjgNXr9ZNLKztJx2yrWLx+COsMUwTf7Ib4ZYp+d
	C3HV3X8O88jmaIpYpW9OQSd8jRf6vI/uTIbYzEUVZ7Cwm5LhdDHPxYng3JoMe/LEQ4IZEI
	P0HlkK76X5M7huRZYbwz1xvSpp9Dkf41/7L1YCPTcUbsE1awzeJAIDOT3lZiSQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:29 +0100
Subject: [PATCH v5 4/5] mtd: rawnand: cadence: Scan all chips before
 registering them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-4-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015857_496024_AD1C060F 
X-CRM114-Status: GOOD (  14.46  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a situation where the controller drives several chips, the first one
to be attached is exposed while the next one is still being scanned and
attached.

The scan and attach paths modify controller-wide resources such as the
main buffer for page data, which may, in a very tiny window, lead to UAF
bugs.

Scan all chips first and register them in a second loop.

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 27 ++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 49c500118819..40dcb0c4cd49 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -563,6 +563,7 @@ struct cdns_nand_chip {
 	struct nand_chip chip;
 	u8 nsels;
 	struct list_head node;
+	bool registered;
 
 	/*
 	 * part of oob area of NAND flash memory page.
@@ -3074,14 +3075,6 @@ static int cadence_nand_chip_init(struct cdns_nand_ctrl *cdns_ctrl,
 		return ret;
 	}
 
-	ret = mtd_device_register(mtd, NULL, 0);
-	if (ret) {
-		dev_err(cdns_ctrl->dev,
-			"failed to register mtd device: %d\n", ret);
-		nand_cleanup(chip);
-		return ret;
-	}
-
 	list_add_tail(&cdns_chip->node, &cdns_ctrl->chips);
 
 	return 0;
@@ -3095,8 +3088,10 @@ static void cadence_nand_chips_cleanup(struct cdns_nand_ctrl *cdns_ctrl)
 
 	list_for_each_entry_safe(entry, temp, &cdns_ctrl->chips, node) {
 		chip = &entry->chip;
-		ret = mtd_device_unregister(nand_to_mtd(chip));
-		WARN_ON(ret);
+		if (entry->registered) {
+			ret = mtd_device_unregister(nand_to_mtd(chip));
+			WARN_ON(ret);
+		}
 		nand_cleanup(chip);
 		list_del(&entry->node);
 	}
@@ -3105,6 +3100,7 @@ static void cadence_nand_chips_cleanup(struct cdns_nand_ctrl *cdns_ctrl)
 static int cadence_nand_chips_init(struct cdns_nand_ctrl *cdns_ctrl)
 {
 	struct device_node *np = cdns_ctrl->dev->of_node;
+	struct cdns_nand_chip *entry;
 	int max_cs = cdns_ctrl->caps2.max_banks;
 	int nchips, ret;
 
@@ -3125,6 +3121,17 @@ static int cadence_nand_chips_init(struct cdns_nand_ctrl *cdns_ctrl)
 		}
 	}
 
+	list_for_each_entry(entry, &cdns_ctrl->chips, node) {
+		ret = mtd_device_register(nand_to_mtd(&entry->chip), NULL, 0);
+		if (ret) {
+			dev_err(cdns_ctrl->dev,
+				"failed to register mtd device: %d\n", ret);
+			cadence_nand_chips_cleanup(cdns_ctrl);
+			return ret;
+		}
+		entry->registered = true;
+	}
+
 	return 0;
 }
 

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
