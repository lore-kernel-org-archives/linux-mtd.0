Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33377606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 04:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C9a8I0vg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Y84yphty
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zS3FeXMMaiH7Uxe69pFgwWD1Wspq9g7bkH4xisxpv10=; b=C9a8I0vg0QIa9YGB9nKcn1w0Yx
	RqwvKjGsrwzaEvH8mjeeu5IlHiCQtGNQuT30G9dQqZVkmJNUaXavAqFifos994Lbvf3rE1AcOLadh
	gIYTAPJ4opzLrbLdY19riQyOxaG3PT6wcuB0oBflvIpcW0n9OBJwd5EURMea9F71lo40dTHzk3ZR5
	M/ooqd5OLvFPsRJaU0qm8Z650s1zbtDpKNwA2/Sw0tj4PmF9P2nomfIE05kijPXrwBG1tMWXt2rOu
	XZ32JTbt1Q0uT4fOX5cL+Xs4F4qnLW4TWC5PD+Lq1AY42cpF3tCSpCfQIxywEtd9hMIg07/y3uU7u
	tEjvItOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEwI-00000002Uqg-3tCC;
	Sat, 12 Dec 2026 04:42:30 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEwE-00000002Upd-1EHg
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 04:42:27 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa21d74;
	Sat, 12 Dec 2026 12:42:23 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: rawnand: sh_flctl: fix NULL pdev deref in flste IRQ handler
Date: Sat, 12 Dec 2026 12:42:21 +0800
Message-ID: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2688f2cb703a1kunmc6668b41103552
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx4ZVhpLTxlDHUoYHU4aHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Y84yphtyJIYXmmboneT7bGBL4yv+lE8LlIGCzaoUglXFUMqq6PfcupwQiTEl0jfEp94wkxV3WuzIQWf7jBr0yfa9YVMS0o51dWaJ9F9Em3Ezaq3D12JKWCley3F+DpIVRPI7o4s23ia+JAqeTBZjva0JfrOJx/i+0RhTxOPkaKM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=QYt7zyXt7dYrpZNcCOf+GAreAuUwb5hqO+YKfSRfFbg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_204226_532613_5B14A683 
X-CRM114-Status: GOOD (  11.83  )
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

flctl_probe() registers flctl_handle_flste() as a shared interrupt
handler before flctl->pdev has been assigned.  The handler dereferences
flctl->pdev on its first line:

    dev_err(&flctl->pdev->dev, "flste irq: %x\n",
            readl(FLINTDMACR(flctl)));

flctl comes from a zero-initialized devm allocation, so flctl->pdev is
NULL until the assignment near the end of the probe function.  If an
interrupt arrives on the shared line during that window, or if probe
fails before the assignment and devm tears the IRQ action down
(CONFIG_DEBUG_SHIRQ=y makes __free_irq() invoke shared handlers once
unconditionally), the handler passes &NULL->dev (0x10) to dev_err(),
and dev_name() then reads dev->init_name at offset 0x60, causing a
kernel oops:

    BUG: kernel NULL pointer dereference, address: 0000000000000060
    RIP: 0010:__dev_printk+0x2a/0xf0
    Call Trace:
     _dev_err+0xd1/0x110
     flctl_handle_flste+0x50/0x90 [sh_flctl]
     free_irq+0x34e/0x4c0
     release_nodes+0x5a/0x90
     devres_release_all+0xec/0x140
     really_probe+0x234/0x3b0

Move the flctl->pdev assignment before devm_request_irq().  The
assignment only uses the function argument pdev and has no dependency
on the pdata/nand setup done later in the probe, so no other failure
path needs adjusting.

Fixes: 3c7ea4eccfd2 ("mtd: sh_flctl: Add support for error IRQ")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mtd/nand/raw/sh_flctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested on the shared forensic kernel (Linux 7.3.0, KASAN + LOCKDEP,
CONFIG_DEBUG_SHIRQ=y).  Trigger: a stub module registers a platform
device named "sh_flctl" (4K MMIO at 0x10000000, IRQ 5) with no
platform_data, so flctl_probe() fails with -EINVAL and devm tears the
requested IRQ down; the DEBUG_SHIRQ self-test then invokes the handler.
With the unmodified driver this oopsed in 3/3 runs; with this patch
applied the same trigger ran 2/2 with no crash, the handler being
invoked safely both times.  On torvalds/master b83b037f934ea2bc the
patch was only git-am'ed and run through scripts/checkpatch.pl
--strict; no build or run was done there.

diff --git a/drivers/mtd/nand/raw/sh_flctl.c b/drivers/mtd/nand/raw/sh_flctl.c
index 7d7bbf764555..0ba33ab6e2c2 100644
--- a/drivers/mtd/nand/raw/sh_flctl.c
+++ b/drivers/mtd/nand/raw/sh_flctl.c
@@ -1133,6 +1133,8 @@ static int flctl_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	flctl->pdev = pdev;
+
 	ret = devm_request_irq(&pdev->dev, irq, flctl_handle_flste, IRQF_SHARED,
 			       "flste", flctl);
 	if (ret) {
@@ -1155,7 +1157,6 @@ static int flctl_probe(struct platform_device *pdev)
 	flctl_mtd = nand_to_mtd(nand);
 	nand_set_flash_node(nand, pdev->dev.of_node);
 	flctl_mtd->dev.parent = &pdev->dev;
-	flctl->pdev = pdev;
 	flctl->hwecc = pdata->has_hwecc;
 	flctl->holden = pdata->use_holden;
 	flctl->flcmncr_base = pdata->flcmncr_val;
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
