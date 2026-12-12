Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1F6606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 13:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UwoudG0a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=s8U04aM1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-ID:MIME-Version:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PijaJaaJN8hoBLSuGKE+BsKk35Pwm9ohXpVrjyqxVqU=; b=UwoudG0awSldYObAnltFKr3P4V
	7tu8ibK3Oneo0o7usyhl5ctM9Y085GMNwfrMSowhEHKa8HWMB1JJssNZU/zwc14ttGN94K0NiBPw8
	syp6NIbRWVqrj2YxP/RJfqsxluGC3camCySV6aSinrPfeJYneoUIabEfLHYwD2GENkGNb9seQT3pt
	96Z0p1ad0Uj43jO5mrgY6TPZLCtIMVq8ep16wy5NN9lPrErousw/KEIJQynHobvATHc0Mb5FLBZz3
	y6blQDsQIXBr/80sqPS4lHLz+uQB2kY1F5AheGFySuxdZJhY5uFTJLVIQSY4eatvwuz6iXV3hMIS0
	jW0PGLcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNAC-000000037AH-1JbY;
	Sat, 12 Dec 2026 13:29:24 +0000
Received: from mx17.pku.edu.cn ([162.105.129.180] helo=pku.edu.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNA8-0000000379u-23LP
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 13:29:22 +0000
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwgDUsTB1rPtwCAA--.4241S3;
	Sat, 12 Dec 2026 21:29:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=IH9Mbxg/ow4Ej+xfTQjl/y7674F0MHfH39Aj8Qr0XcY=; b=s8U04aM1YQEZd
	BabktS2bBvbIil8BEI41ceZ468EpbXEqIRra5NhxDGogxGBMrNKJh0nHHrQfydUl
	mgnCrTd4dQQ/YX0vXEnLsRd3C3qBdYbEeNzLkU0T8B42heyYJt2So9kk3IbrLoSa
	mooERE3PNWX1bHb8ovXm6u9mfjssqc=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:27:51 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:27:51 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Liang Yang" <liang.yang@amlogic.com>,
	"Miquel Raynal" <miquel.raynal@bootlin.com>,
	"Richard Weinberger" <richard@nod.at>,
	"Vignesh Raghavendra" <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	"Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] mtd: rawnand: meson: free the IRQ before disabling the
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?Tcd5zTiH6nJ5xwDR7hwMki1N8jM=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <2a853fc9.412dd.1a26a7041f6.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: 5oFpogBHii_XSx1ry4BwAQ--.18895W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigAEsX
X-CM-DELIVERINFO: =?B?hSNNAKaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074syzUhehYe9tew+OGrizDU7pomCj3DuO7kirP4OahLX8mdD/
	Qx1cp448RE7I/SqNO6jDqJmrT2HEePY7L27CRBHN3bfzEYRxQkW9kYzYfqhVUA==
X-Coremail-Antispam: 1Uk129KBj93XoW7WF4kCry5uF4DtF13ZF4kZrc_yoW8trykpr
	WUGas0yr4kJF4Iva12ka1SvF45Aa1rJw42yrykJFykuwn8urZFyryxuFW0vFW7X348Can2
	yr90q34DuFWUZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOY7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2Wl
	Yx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvY0x0EwIxGrwACY4xI67k04243AVAKzVAKj4xxM4xvF2IEb7IF0Fy2
	6I8I3I1lc2xSY4AK67AK6ry8MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVWUtVW8ZwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j
	6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UMVCEFcxC0VAYjxAxZFUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU8LXo3UUUUU==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_052921_051144_091445F0 
X-CRM114-Status: UNSURE (   5.52  )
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

meson_nfc_remove() calls meson_nfc_disable_clk() while the interrupt requested
by devm_request_irq() in meson_nfc_probe() is still installed.  The devres
action runs only after remove() returns; an interrupt in that window enters
meson_nfc_irq() and reads NFC_REG_CFG with the clocks gated.

On a real SoC the gated block aborts the access.  In the test environment the
clock gate is modelled by making the driver's ioremap()ed register window
non-present while the clock is disabled; the access then faults in the driver:

  BUG: unable to handle page fault for address: ffffc900001a6004
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  Workqueue: events do_np [gate_stub]
  RIP: 0010:meson_nfc_irq+0x32/0xc0 [meson_nand]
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

Fixes: 9ab52d9800b0 ("mtd: rawnand: meson: Fix typo in function name")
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

diff --git a/drivers/mtd/nand/raw/meson_nand.c b/drivers/mtd/nand/raw/meson_nand.c
--- a/drivers/mtd/nand/raw/meson_nand.c
+++ b/drivers/mtd/nand/raw/meson_nand.c
@@ -1615,6 +1615,7 @@
 
 	meson_nfc_nand_chips_cleanup(nfc);
 
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), nfc);
 	meson_nfc_disable_clk(nfc);
 }
 


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
