Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9C1606A327
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 11:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M2LGYjH2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BkaNnDPb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NVV904DjuVWmWoroF4eoN7uJNbbAzDUSYCsqI/Z9dts=; b=M2LGYjH2D4quSkuSka9/6znbKk
	o2+eeczHUKLw8zaORqnSdZ1mqC4ZvAoBZM6ONh5ZnI71UMMK4LjlNbXTJjX+ndrztR5x6NPe38a3Y
	AZ9I4u4PzveKh+SfllimSFG80IircotwmMniVvZgot1/uuFeFRL0B2OZBPDbONHqOsEjL7GXY8ijS
	jw1GVmxJC0d5+QOCErsuPxuWH5dxVeE6PzahQb/ONo0ehF8XXW4k14shrQvvunj/dhi9vbCxItGUO
	VlM+FPEEbHf1BeGjU6jlFiX0tL8RTAtHuTT8GcgGlLKfP5MVWb2C2cZAu8RZj0dg+Otwb0eI2hOlj
	1CRRXo6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcT8-0000000EoWX-27T5;
	Thu, 10 Dec 2026 11:37:50 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcT3-0000000EoPs-1J4T
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 11:37:46 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CA1724E4194C
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 11:37:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9F875604ED;
	Thu, 10 Dec 2026 11:37:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 45A0411ED1F9B;
	Thu, 10 Dec 2026 12:37:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=gSbquskPr2xnl5LHMoYgUCPaLe0pbEOItLQXRXsn1y8=;
	b=BkaNnDPbxuceBjCwj/S/Xp3+/jvrDZjOPqpQviZ83CFY9yHLG3LN5nTdXOfnUAYDQx1bok
	MUJxKz0o7pDqhNQV0GyrOwq6/sPSOkQFVLez3zWKDnZ2aG6e4x84e1YBzlZatgc88OQIOF
	Ql8m33u0aiA97pncOSQWojPmG7yCnlvffyEK5UpuDlK9COpNjft3hq1m5DH6X4uRVENPR8
	jNecJi+24u4GXwNI47fiFnXaKU+qgvH5Yowfa4PIgC7rhbSuVWoAyHAqqPWUkvbkGxAQed
	4c31hFoRgJQE7kdSouBR/dbbEgqgwY4qJ34WkNI03PQyPapyWekXtffYFb6kdg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 12:37:24 +0100
Subject: [PATCH v4 4/4] mtd: rawnand: cadence: Serialize the bounce buffer
 resize
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-perso-upstreaming-rawnand-fixes-v4-4-242fb5974d29@bootlin.com>
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
In-Reply-To: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033745_519186_8CFF7F24 
X-CRM114-Status: GOOD (  11.60  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ->attach_chip() hook may replace the controller driver buffer. This
has always been done without any paricular care (now with krealloc(),
formerly using kfree() and kmalloc()). On a multi-chip controller, chips
are registered as soon as they are scanned, offering an access to the
driver's buffer while a second chip could be attached and force resizing
of the buffer. In case the former chip is already in use, an UAF may
happen.

Serialize the resize with cdns_ctrl->controller.lock, which is already
taken around every data transfer.

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 49c500118819..3e49a1ccdfd0 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -2976,13 +2976,17 @@ static int cadence_nand_attach_chip(struct nand_chip *chip)
 	if ((mtd->writesize + mtd->oobsize) > cdns_ctrl->buf_size) {
 		u8 *buf;
 
+		mutex_lock(&cdns_ctrl->controller.lock);
 		buf = krealloc(cdns_ctrl->buf, mtd->writesize + mtd->oobsize,
 			       GFP_KERNEL);
+		if (buf) {
+			cdns_ctrl->buf = buf;
+			cdns_ctrl->buf_size = mtd->writesize + mtd->oobsize;
+		}
+		mutex_unlock(&cdns_ctrl->controller.lock);
+
 		if (!buf)
 			return -ENOMEM;
-
-		cdns_ctrl->buf = buf;
-		cdns_ctrl->buf_size = mtd->writesize + mtd->oobsize;
 	}
 
 	/* Is 32-bit DMA supported? */

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
