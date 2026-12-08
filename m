Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEE0606A32F
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 10:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YsL81fkY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=c2ydcAjb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9rJWEM2q7T3GvzUqktMDQ0yYndRQw8sfSuoTkJ00BF8=; b=YsL81fkYHIN309l+IxnUnSzPGI
	vUIiDhOc6ba9Mz+PmYp53ZHe0NfxF076znPjTF9e9Y+zywPH5rOOWGePFrztsXZyvv77hiOtUWmOD
	yNLY606fhGprYY8F1O7yS3raDMo89igUqOG+3ke/qR6uOZFF+vPaKCuClsC3ErANkXwKHMhW3jOLU
	y5dY5668WuSteYxulcDnouYuQnwWywLFUDt4T+q6STOowqdWRYOlo6R9AE3AWC++PBh5vmPdN75JA
	FNU3efUXagacrZxIepLDHu4hCNOze1fV/iOWCVgFmSM4zkkQc+8mfpVqdENc/PmqKnq/qHzlxQXW+
	kMGnNL+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas4y-00000008iXI-3SsE;
	Tue, 08 Dec 2026 10:05:48 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas4t-00000008iWE-0lXO
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 10:05:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796724343; x=1828260343;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AplxTGk/0nudpijpvfEGnNtXzSEZmXgUVAQcy3rfe1I=;
  b=c2ydcAjbCURs9WAavrNTT/16xI3/CIadBLjqZwgKUb4/vMVwmAlq/Ze9
   48Ons+qnGeaZQw2gZ9NjbHN/7SapCo+BpQ6o4Uib4zGh1N//zVy+pJSQn
   q+4mkPGkXss0gwzVvyQCid9ERxZj0kqKt5ll9vkV1pJkl2HWgit2c1Lyw
   TEgQ1U3fCp2jIUGmFOaD73/2V4WUokgdiakxE2XYYwkp/zQkJezsvKLOV
   sSnfs52rGzICbiXPel/Y2iG7xsUO0XCZZ5uJDLi+aX2QDSly8YL+Apuwj
   MMroCkwFyS6UxnX7amv4KKHSXwUDBBaMwPC7gKZ2x2G/jhtb+gKAv4inF
   g==;
X-CSE-ConnectionGUID: Qs2GVqvsS/qK6SJXzEVbMA==
X-CSE-MsgGUID: O4aLjmh1RfuYKiSialM2jg==
X-IronPort-AV: E=Sophos;i="6.29,85,1794898800"; 
   d="scan'208";a="299017002"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 03:05:42 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 03:05:41 -0700
Received: from archlinux.mchp-main.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Tue, 8 Dec 2026 03:05:39 -0700
From: Mihai Sain <mihai.sain@microchip.com>
To: <pratyush@kernel.org>, <mwalle@kernel.org>,
	<takahiro.kuwano@infineon.com>, <miquel.raynal@bootlin.com>,
	<richard@nod.at>, <vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>, "Mihai
 Sain" <mihai.sain@microchip.com>
Subject: [PATCH] mtd: spi-nor: Use device-specific logging in spi_nor_check()
Date: Tue, 8 Dec 2026 12:05:28 +0200
Message-ID: <20261208100528.1744-1-mihai.sain@microchip.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_020543_448634_2E44B985 
X-CRM114-Status: UNSURE (   9.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace pr_err() with dev_err() when reporting missing SPI-NOR
controller operations.

Using device-specific logging associates the error message with
the corresponding device, providing better context when
diagnosing configuration issues.

Signed-off-by: Mihai Sain <mihai.sain@microchip.com>
---
 drivers/mtd/spi-nor/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index c8aac8da0fea..8af1eab9c9b5 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -2116,7 +2116,7 @@ static int spi_nor_check(struct spi_nor *nor)
 	     !nor->controller_ops->write ||
 	     !nor->controller_ops->read_reg ||
 	     !nor->controller_ops->write_reg))) {
-		pr_err("spi-nor: please fill all the necessary fields!\n");
+		dev_err(nor->dev, "please fill all the necessary fields!\n");
 		return -EINVAL;
 	}
 

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
