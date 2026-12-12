Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C3F606A31D
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 13:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l+ESHILh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hB77DGDt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-ID:MIME-Version:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ENLPq6cl+D5hExrW5CTj7YaY65/vCQngEJIPPkON9uM=; b=l+ESHILhjPYkU/2ma3kE7KzAgt
	U3KBOEjX6BYigXAFPyHnyNHeVExuNQwnzY8yjLRdhllyGuZh1i+DTfuLKFspKLEgdoD6cZthLvHXh
	hB+qxIJ8Y7DT4L5Wg8WExwXWiRy6arwQ+PpvrrVoiyH2HKIj2G1GP8TcdByZveva6zVY6yZRZOXDD
	9otNA1pU33ZrnAFugFofzs12vhTd5kpmnLHkRR7NMG+jvRRS180JgnmnaPmbPYtCz9QMo3sIBk3Kw
	jiV+O2QxF7KCR5XHc7OgYJeh33dISBR3Nk9+sB/6Yjg0Z7BPidQ+kOQbv4R+VAKoUnNqbhinEwygt
	RFSzLWyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN8H-000000036v6-0Mds;
	Sat, 12 Dec 2026 13:27:25 +0000
Received: from mx17.pku.edu.cn ([162.105.129.180] helo=pku.edu.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN8E-000000036uj-01Hb
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 13:27:24 +0000
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwxT20Sx1renoDAA--.4331S3;
	Sat, 12 Dec 2026 21:27:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=Aaa1ZaNAB6TMn53QWdbGDpyXSxbUMQ8+uslHw4G3MWw=; b=hB77DGDtxwDiX
	Gs/IhfjdlnsL55vhtSJQ6Vcs81T0gyG4iK/7fvoUSsP2jtNz7ni5CYPYnfKksdY9
	yjvUYXsK18EOxOLq1iilsL3MLUQtWA/gX3hDMYjLNrQGPqJSfrPYMlfFKRi34+NC
	D9Ele8QS6x9mTKO2CJ1Eh1PQBo85Vc=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:26:09 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:26:09 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>,
	"Richard Weinberger" <richard@nod.at>,
	"Vignesh Raghavendra" <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] mtd: rawnand: marvell: free the IRQ before disabling the
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?HKxW3TiH6nJ5xwDR7hwMki1N8jM=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <1338efe9.412d9.1a26a6eb1d8.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: 5oFpogDnJy1xSx1r2X9wAQ--.18370W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigADsQ
X-CM-DELIVERINFO: =?B?zR0Z1aaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074syNwv7NypJ/3hwu/vtwM/8noN/drggIc0Qps/Ohe7nNU0Fm
	C7QhYSPPO2TQWhLHjogDLWtRcIO1iSvHv+KZWLZ88ErQGxfZKoTiNuz6A7762w==
X-Coremail-Antispam: 1Uk129KBj93XoW7trWDAw4kCrWUXw43Kw4kAFc_yoW8tw43pr
	WUCa4Ykr4jqF40vanrCa1IvFy5Ca1rGay2yrykta4Uuwn8Cr92yry8Za40vFWDA3y8Zw1Y
	vrn8t348uFyDZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOf7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2Wl
	Yx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvY0x0EwIxGrwACY4xI67k04243AVAYr7xKoxWlFcxC0VAYjxAxZF0E
	w4CEw7xC0wACY4xI67k04243AVC20s07MxkIecxEwVAFwVW5GwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxAIcVC0I7IYx2IY67AKxVW8JVW5Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJwCE64
	xvF2IEb7IF0Fy7YxBIdaVFxhVjvjDU0xZFpf9x07jwUUbUUUUU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_052722_784159_C13000DA 
X-CRM114-Status: UNSURE (   5.99  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

marvell_nfc_remove() disables the register and core clocks while the interrupt
requested by devm_request_irq() in marvell_nfc_probe() is still installed.
The devres action runs only after remove() returns; an interrupt in that
window enters marvell_nfc_isr() and reads the NAND controller registers with
the clocks gated.

On a real SoC the gated block aborts the access.  In the test environment the
clock gate is modelled by making the driver's ioremap()ed register window
non-present while the clock is disabled; the access then faults in the driver:

  BUG: unable to handle page fault for address: ffffc900001b3014
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:marvell_nfc_isr+0x2d/0x90 [marvell_nand]
  Call Trace:
   <IRQ>
   __handle_irq_event_percpu+0x133/0x570
   handle_irq_event+0xa4/0x1b0
   handle_simple_irq+0x1c6/0x240
   ? __pfx_virq_fn+0x10/0x10 [gate_stub]
   handle_irq_desc+0x9d/0xd0
   virq_fn+0x1e/0x50 [gate_stub]

Free the interrupt before the clock is disabled, so the handler cannot run once
the register window is gated.

Fixes: ec185b18c223 ("mtd: nand: Convert to platform remove callback returning void")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Xinyu Wang <xywang2018@pku.edu.cn>
---
 
Tested on v7.4-rc6 with CONFIG_KASAN=y and CONFIG_DEBUG_OBJECTS=y in QEMU.
The test module models the clock gate by marking the driver's ioremap()ed
register window non-present when the clock is disabled and restoring it after
a widened window.  Without this patch the page fault above appears in 3 of 3
runs; with it applied the same trigger produces no fault (1 run).  The driver
is unmodified.  The test module and reproducer can be provided privately.

diff --git a/drivers/mtd/nand/raw/marvell_nand.c b/drivers/mtd/nand/raw/marvell_nand.c
--- a/drivers/mtd/nand/raw/marvell_nand.c
+++ b/drivers/mtd/nand/raw/marvell_nand.c
@@ -3036,6 +3036,7 @@
 		dma_release_channel(nfc->dma_chan);
 	}
 
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), nfc);
 	clk_disable_unprepare(nfc->reg_clk);
 	clk_disable_unprepare(nfc->core_clk);
 }


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
