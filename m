Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC1F606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SuqK4Dbb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mcTm75DI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eA+NH+WKb8uL3439bXd6tBeo1YQ5jtC88ZDdR6vHFh4=; b=SuqK4DbbG2O96Zklpy5lsKfxg4
	pAijVShm8D7CrLIAttJNdxeLZHAr0/NEcawiaE7AP40dpO5wItxNTySZBWUXCEku+nALkFAyUoYIg
	Vc+gHbgdS4qAXa7oayvLlNSBLglhgO9JeqSaVOFlqs96z2ab+uNqADw9cnNK6pwM+rG0RfF4n0+FH
	wWonYsE0IP3L10MfXMoRtw7lNkiU0lsVQYreNlg9hBDuhPP+2mS/QxSJmbjCZoi5KrHCIcZ6VXScS
	eNCu2ha6yyiqfj/pPug7wbAvd2bnU4uTJHs9Xt8s/TNpCBFqjbuBKBO45voSjAnmsWV9X4Nf8AINr
	S3pdxGBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlnF-0000000DGmp-0FJI;
	Wed, 16 Dec 2026 09:59:29 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlml-0000000DGIb-3q41;
	Wed, 16 Dec 2026 09:59:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4283C1A1ADE;
	Wed, 16 Dec 2026 09:58:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 17EF460887;
	Wed, 16 Dec 2026 09:58:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 20AAA103C1EEE;
	Wed, 16 Dec 2026 10:58:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415136; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3dKIWvF6lEnt4W4QGSzfxKWRHjb911pG2No7oqEA/Yw=;
	b=mcTm75DIvdoM3h9JAqRzPgtK22n0vD2UB944ey7V43zJ//wEuPKlRjNmMaHfZI/ZZTNaqa
	9BbmLv2KOOp8JGC9VFHQQhN4O4uHPjRFhZOFz/fBhuYuuwZPkfvTUaZIVU/VkaXLM/bny8
	0hX2Itbdux5oIPawIKs2XK++NIQHzMY6l9E4CoaYgrVLc8PeiAU1Ax0zimGUAJ3zHsWOMn
	5M6d9cZUKuFLao+waKM2XA1OBBD4QpNgv8GES54d4l9NQc5H05G03SE247osN2OsubkRuu
	MqTxw3ZTC0wp7puBU+ouIthFIjfiHLPIOMG9PlOqQn0zUeuI9FCI3uGLIGJZ0w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:30 +0100
Subject: [PATCH v5 5/5] mtd: rawnand: nuvoton: Scan all chips before
 registering them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-5-bf3743f7ce32@bootlin.com>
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
X-CRM114-CacheID: sfid-20261216_015900_114106_D24DB34A 
X-CRM114-Status: GOOD (  14.63  )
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
main buffer for page data, which may, in a very tiny window become UAF
bugs.

Scan all chips first and register them in a second loop.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 24 ++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a36b227ddeb..0fb83ef66c0c 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -86,6 +86,7 @@
 struct ma35_nand_chip {
 	struct list_head node;
 	struct nand_chip chip;
+	bool registered;
 
 	u32 eccstatus;
 	u8 nsels;
@@ -906,12 +907,6 @@ static int ma35_nand_chip_init(struct device *dev, struct ma35_nand_info *nand,
 	if (ret)
 		return ret;
 
-	ret = mtd_device_register(mtd, NULL, 0);
-	if (ret) {
-		nand_cleanup(chip);
-		return ret;
-	}
-
 	list_add_tail(&nvtnand->node, &nand->chips);
 
 	return 0;
@@ -925,8 +920,10 @@ static void ma35_chips_cleanup(struct ma35_nand_info *nand)
 
 	list_for_each_entry_safe(nvtnand, tmp, &nand->chips, node) {
 		chip = &nvtnand->chip;
-		ret = mtd_device_unregister(nand_to_mtd(chip));
-		WARN_ON(ret);
+		if (nvtnand->registered) {
+			ret = mtd_device_unregister(nand_to_mtd(chip));
+			WARN_ON(ret);
+		}
 		nand_cleanup(chip);
 		list_del(&nvtnand->node);
 	}
@@ -934,6 +931,7 @@ static void ma35_chips_cleanup(struct ma35_nand_info *nand)
 
 static int ma35_nand_chips_init(struct device *dev, struct ma35_nand_info *nand)
 {
+	struct ma35_nand_chip *nvtnand;
 	struct device_node *np = dev->of_node;
 	int ret;
 
@@ -944,6 +942,16 @@ static int ma35_nand_chips_init(struct device *dev, struct ma35_nand_info *nand)
 			return ret;
 		}
 	}
+
+	list_for_each_entry(nvtnand, &nand->chips, node) {
+		ret = mtd_device_register(nand_to_mtd(&nvtnand->chip), NULL, 0);
+		if (ret) {
+			ma35_chips_cleanup(nand);
+			return ret;
+		}
+		nvtnand->registered = true;
+	}
+
 	return 0;
 }
 

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
