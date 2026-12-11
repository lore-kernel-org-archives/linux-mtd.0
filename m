Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BD8606A697
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 08:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hyPkfm0t;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FqYAvSdf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=L8M3ncLKSdSwqQaIzuXFx01eZIsAmzB/MQIb97KQFgM=; b=hyPkfm0t+/uPFUSE9nOlVQlqw3
	4tsC1mUJ4SU9fGUyADYiwhY0lReA5ugFlzdS0WCekwG2wRJl6lyccXIKECeGI7xGmO9M6k9fPv0OD
	6tzxPMy27ZilvBhBfDlER6TOqCF79jvoGDqpcxGjmkShcgEYIPQma/KLqUYpBVnifCPlX9OoX1456
	NNVv1Ltj9D+i12wgbnPJxmCrblGswrd0VGjk4G1TIJ/D2auU1ZWc6S5qFJB6BPNl9C3Hc5bj9XAz+
	nyQEg8f4B4DqL/rRkFnAO+4IDiRdr8okX7BcW4WvteykfJYf+aFLgITHtwMnX92gL9dtsws/dnfVi
	F1t3ZFfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwBY-000000005ga-0bw3;
	Fri, 11 Dec 2026 08:41:00 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwBT-000000005eH-1tcw
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 08:40:59 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70948888c;
	Fri, 11 Dec 2026 16:40:48 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org
Cc: Vignesh Raghavendra <vigneshr@ti.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: rawnand: omap_elm: initialize completion before requesting IRQ
Date: Fri, 11 Dec 2026 16:40:42 +0800
Message-ID: <20261211084043.434604-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa2644318c703a1kunmf96e0583cd2a3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTRofVksdGEhKGR8YHx1OGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FqYAvSdf3tp+LZn/TP3+s+ueDWEjMNMqQkEzjGaA2rtavrBQToG/5nt5EVv/OdbKt2SOy9972FfDbt0AEk7Ol/tpjrKDZmU9OC1PT1zecwVIGp5OLScXdaXdZIue4OFk5tAM0s1lF5z+j9pRmqRUzBk7LJP0pitHNlLbeF2bKCk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=A0Av/P+jJjgpKNv8nDoiISI53xPlt0Kte0Sny5O/XrM=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_004056_309046_F5E90854 
X-CRM114-Status: GOOD (  10.47  )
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

elm_probe() calls devm_request_irq() before initializing
info->elm_completion.  The interrupt is unmasked when
devm_request_irq() returns, and probe() then enables runtime PM for
the ELM block, so an interrupt status bit already latched in
ELM_IRQSTATUS (for example by a bootloader) can run elm_isr() while
info->elm_completion is still all zero.  elm_isr() then calls
complete() on the zero-initialized completion and swake_up_locked()
walks an uninitialized wait list:

    BUG: KASAN: out-of-bounds in complete+0x5f/0xe0
    Read of size 8 at addr fffffffffffffff8 by task repro/86
    Call Trace:
     <IRQ>
     complete+0x5f/0xe0
     elm_isr+0x5d/0x70 [omap_elm]
     __handle_irq_event_percpu+0x115/0x430
     handle_irq_event+0x59/0xc0
     handle_simple_irq+0xdf/0x100

Initialize the completion before the handler can be invoked.

Fixes: bf22433575ef30a4807f0620498017df0f27df67 ("mtd: devices: elm: Add support for ELM error correction")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mtd/nand/raw/omap_elm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested on a QEMU x86_64 guest running a v7.3-based debug kernel
(KASAN and lockdep enabled) with the unmodified omap_elm driver: a
stub module provides a platform device whose ELM_IRQSTATUS reads back
the page-valid bit and injects one interrupt right after
devm_request_irq() returns, with probe held by a kprobe on
request_threaded_irq().  Without this change the guest reports
"BUG: KASAN: out-of-bounds in complete" with elm_isr() in the trace
(3/3 runs); with it the same input runs without any report.
omap_elm.ko builds without new warnings with W=1 on x86_64 with
CONFIG_MTD_NAND_OMAP_BCH=y (gcc 11.4), and checkpatch.pl --strict is
clean.

diff --git a/drivers/mtd/nand/raw/omap_elm.c b/drivers/mtd/nand/raw/omap_elm.c
index 6736dac26b2d..b1925c2c1124 100644
--- a/drivers/mtd/nand/raw/omap_elm.c
+++ b/drivers/mtd/nand/raw/omap_elm.c
@@ -399,6 +399,7 @@ static int elm_probe(struct platform_device *pdev)
 	if (IS_ERR(info->elm_base))
 		return PTR_ERR(info->elm_base);
 
+	init_completion(&info->elm_completion);
 	ret = devm_request_irq(&pdev->dev, irq, elm_isr, 0,
 			       pdev->name, info);
 	if (ret) {
@@ -415,7 +416,6 @@ static int elm_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	init_completion(&info->elm_completion);
 	INIT_LIST_HEAD(&info->list);
 	list_add(&info->list, &elm_devices);
 	platform_set_drvdata(pdev, info);
-- 
2.43.0

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
