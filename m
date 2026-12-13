Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3E0606A327
	for <linux-mtd@archiver.kernel.org>; Sun, 13 Dec 2026 14:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=15BDgR4s;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LwIPqkKH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jYq5A9mcGxqgPL6CvHpd+l7sRHFPioV3BXSnbP43Hhk=; b=15BDgR4sGE+DAhibj1blEtdTH5
	W1fwH+qMC4DgzObvLyawvhGgSvjsg/fAOW0VWRAO5lvfbjwaZo/CpDJrt46AQx3We/0rnBiL3QdAm
	tGmoOQKzz1ijMQuWkj2xSbdx7N248bWwlSMs8wcI2egSiP1ta9OlIWfr7FjqcfF/s2DWGMNdNvCbl
	B+CqyY/yeoD98O8eWrTrgXWg0c5gkdoCUHrPxP0ySiBKNE19LXHcOFmX6Et8iykMCFJSzO/oFt+Zq
	EU5+eW7KxRaIcsPkal+gb+3fjE/Z2WinnXab1HqZJyd6Z5CJ0XyayaXsOh2K3la1kl5yEhxgxrsol
	mdnI0iYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckhQ-000000058Y0-1gh8;
	Sun, 13 Dec 2026 14:37:16 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckhK-000000058Vy-1JiA
	for linux-mtd@lists.infradead.org;
	Sun, 13 Dec 2026 14:37:13 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb3fd2c;
	Sun, 13 Dec 2026 22:37:01 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: spear_smi: initialize the wait queue before requesting the IRQ
Date: Sun, 13 Dec 2026 22:37:01 +0800
Message-ID: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa26fd5f1d703a1kunm019bc74315d431
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaH0hJVh8YTUNLQkodHUJDTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LwIPqkKHcMdEGWCdbcPgIwkEu0rotoSdXZ3ceYxSyo1z2OXiCbE8+qaszw7jAMRDGs2NN3qwDXqmXcZ2jNhaI55z76oWpqdtHYlDJpkqHkxkVDy6IhH0r6fDHmApvF8N1yic8osk2RvnEsEVveZ9ktavBPG1FBaAA/utFEHryEw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wlBA+g4TFRaxNv5UsqePGEjlpONDf2/h41FEBHtpsrU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_063711_175341_04DF9C85 
X-CRM114-Status: GOOD (  10.07  )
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

devm_request_irq() starts the interrupt before cmd_complete is
initialized, so a pending SMI interrupt left by the bootloader runs
spear_smi_int_handler() and wakes an all-zero wait queue.  Initialize
the mutex, wait queue and hardware before requesting the IRQ.

Fixes: f18dbbb1bfe0 ("mtd: ST SPEAr: Add SMI driver for serial NOR flash")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on an x86_64 v7.3 KASAN+LOCKDEP guest with a synthetic SMI device
(MMIO page + virtual IRQ) and the unmodified driver built out-of-tree:
a pending SMI interrupt in the probe window crashed 3/3; this patch
completed the same probe 2/2 with no report.

Crash signature observed in the window (full log in the private report):

  BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
  Read of size 8 at addr 0000000000000000 by task swapper/1/0
  __wake_up_common+0x62/0x110
  __wake_up+0x36/0x60
  spear_smi_int_handler+0x6e/0x80 [spear_smi]
  Kernel panic - not syncing: Fatal exception in interrupt
 drivers/mtd/devices/spear_smi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/devices/spear_smi.c b/drivers/mtd/devices/spear_smi.c
index dc66ed852d80..2670679463a9 100644
--- a/drivers/mtd/devices/spear_smi.c
+++ b/drivers/mtd/devices/spear_smi.c
@@ -998,6 +998,10 @@ static int spear_smi_probe(struct platform_device *pdev)
 		goto err;
 	}
 
+	mutex_init(&dev->lock);
+	init_waitqueue_head(&dev->cmd_complete);
+	spear_smi_hw_init(dev);
+
 	ret = devm_request_irq(&pdev->dev, irq, spear_smi_int_handler, 0,
 			       pdev->name, dev);
 	if (ret) {
@@ -1005,9 +1009,6 @@ static int spear_smi_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	mutex_init(&dev->lock);
-	init_waitqueue_head(&dev->cmd_complete);
-	spear_smi_hw_init(dev);
 	platform_set_drvdata(pdev, dev);
 
 	/* loop for each serial nor-flash which is connected to smi */
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
