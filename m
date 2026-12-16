Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB46A606A338
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 09:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JpB8guge;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XRWoavPP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n8uaaIXdLnh99HsoYzzWAhLP8dhE5G1yXaTw2xUYFHk=; b=JpB8gugec2vVjQyYo0Ku0OaOeC
	msPIakpLIrGX9lpZtM3wki1JfpamHEQPFp0cd1QBfFNKmJqQfmi+J2bqwqa8dAYJrb5ql/aZRcb68
	mcS00/nLFfLeGWdu/38V9ueqlZznpnuAZBajB7jpo7sVtdb5vSisTZV2YV5s0fa5/U797buYP4b1K
	OjjMeuPidetJq/nL6NjhyuFu1+NOGW7zVu4gUVyd1DIixrV+9Rf/ULth6FUqEB2dV2oK4YqrvquCm
	eBpHLpceEPDCQ8oVmWy/FBKNFAaFUo02D3Pu3EGNO4/QmZ512QR7bdfbtVEwaSwoNaF3MErKsfSEo
	7kYecSbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmn-0000000DGKm-2S02;
	Wed, 16 Dec 2026 09:59:01 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmf-0000000DGEJ-3lVN
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 09:58:55 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 716701A1AE0;
	Wed, 16 Dec 2026 09:58:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3ECDD60887;
	Wed, 16 Dec 2026 09:58:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C248E103C1EE0;
	Wed, 16 Dec 2026 10:58:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415131; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7hb1rB15u7jkZNjdtuuBN+WvBJ8jwagn/VjCC2dqXco=;
	b=XRWoavPPeMGEEUS1miSUTddwOq2fbbxku9pHsPRxEIlGU7feJcdyvblAp0YYSYSVf/lq4Q
	+gmp+ZgE3ezSVExT+dKlQLYnhimgguSuLXW292KLK4v5CgL2Llg8VPgOgXTmoCou83P9hG
	MylRBlYvHF6gzrVDIbzOD7aGng6LI4Ud37Eh2i3gpSmIUuMWi4WkdvtL4S+cFCl7vP33PE
	XLc+vL1Dj2PFBo5nhDsIarcdow/mvAcEEF01Da5qI/A1M5M2+neyB9Gu/ZpLPYxA1lR+3v
	MN+qy4qtdcQtAuQVBnGTBf+3XBJYg73diYXpk5be7Sa1YpFzjkrpKKD9LAZPrA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 16 Dec 2026 10:58:27 +0100
Subject: [PATCH v5 2/5] mtd: rawnand: cadence: Only copy the delivered OOB
 bytes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-2-bf3743f7ce32@bootlin.com>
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
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015854_114248_BDF92DB4 
X-CRM114-Status: GOOD (  10.23  )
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

In the bounce read path, the controller transfers writesize +
avail_oob_size bytes into the scratch buffer, but the driver then
copies mtd->oobsize bytes into oob_poi. The bytes past the transferred
data were never written by the controller. Only copy avail_oob_size
bytes out of the bounce buffer.

Make sure the unwritten bytes remain 0xFF which is the default value for
non programmed bytes, which applies for both path (bounce buffer or not).

Fixes: ec4ba01e894d ("mtd: rawnand: Add new Cadence NAND driver to MTD subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 drivers/mtd/nand/raw/cadence-nand-controller.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/cadence-nand-controller.c b/drivers/mtd/nand/raw/cadence-nand-controller.c
index 6828fced8291..346d4775f6ef 100644
--- a/drivers/mtd/nand/raw/cadence-nand-controller.c
+++ b/drivers/mtd/nand/raw/cadence-nand-controller.c
@@ -1713,11 +1713,14 @@ static int cadence_nand_read_page(struct nand_chip *chip,
 
 		memcpy(buf, cdns_ctrl->buf, mtd->writesize);
 		if (oob_required)
-			memcpy(chip->oob_poi,
-			       cdns_ctrl->buf + mtd->writesize,
-			       mtd->oobsize);
+			memcpy(chip->oob_poi, cdns_ctrl->buf + mtd->writesize,
+			       cdns_chip->avail_oob_size);
 	}
 
+	if (oob_required)
+		memset(chip->oob_poi + cdns_chip->avail_oob_size, 0xFF,
+		       mtd->oobsize - cdns_chip->avail_oob_size);
+
 	switch (status) {
 	case STAT_ECC_UNCORR:
 		mtd->ecc_stats.failed++;

-- 
2.56.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
