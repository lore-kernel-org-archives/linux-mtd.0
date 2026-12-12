Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529A5606A31D
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 13:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KcLdOyDJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HVfCk6Dx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-ID:MIME-Version:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TkpaDPT1+JsNW+4GcAkutI6QrC/s+adJw3tgPmkd12w=; b=KcLdOyDJRKzPu2WUgvDgiJNqEW
	2vOqXG+KC6HEItQL/hwZT8AKINf/fcc5gbIfqfDe9S5ZnY884sGfxpotDjk/PPy8/cfkCPojJ6kTK
	uvQh/iZwhiuUqCKYNDQUL76ZP8xSMJH1IRpKbjVHIytLXItzk08r5ieqLpIbZp5aOqG9//dHmubFm
	MKsBy1Mc7kUOCUEeg7BL011KA72fAQLqc4Ro6oKcvSoKfyzauPHB7Ep7UpnfyMOWKpikD5Me7ClPS
	2fwrd9CRNQYnUlRpewZz5AIjDgxVrxdbXHSYjjS6ulK/iH7x891GkLgVU2tVgmNfp5tuB2cK2pJgW
	CwMmePrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN7N-000000036p2-07vj;
	Sat, 12 Dec 2026 13:26:29 +0000
Received: from mx17.pku.edu.cn ([162.105.129.180] helo=pku.edu.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcN7J-000000036ni-07RF
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 13:26:27 +0000
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7Dwmt54Sx1rI9sCAA--.4231S3;
	Sat, 12 Dec 2026 21:26:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=ocnBSuuZmnovcTGglprpkWkygies77ZPbkax6dTcBjk=; b=HVfCk6Dx8h496
	vM5o66K0GFIiaDTjCa03Fx7PdkOiXGpcWbBanQxqFr1KxJaeMmXjFKklaTJcEeFM
	zez6iir/KzkZghZI5ZtSF3T0Tm++2FiEJ4zYvX0jrKqAaO12JxOI/iydQsJXIJ1x
	At7exILX+rihaM9xZGewGw9qKB/AGs=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:24:58 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:24:58 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>,
	"Richard Weinberger" <richard@nod.at>,
	"Vignesh Raghavendra" <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] mtd: nand: mtk-ecc: disable the IRQ before gating the clock
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?uvzXRDiH6nJ5xwDR7hwMki1N8jM=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <7a9fd12a.412d4.1a26a6d9c34.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: 5oFpogD3Ny0qSx1rSH9wAQ--.19994W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigACsR
X-CM-DELIVERINFO: =?B?DqKbgKaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074swivfVkH02ku4KMu4u/eVAoyl+zKZqZXdSD6FxYXzKh3h/C
	vD62ebcOWT/cFDsy99Y7LdAfQt8h4KSLzqJCFiF6iEcmj1tQelkK41QttrUybg==
X-Coremail-Antispam: 1Uk129KBj93XoWxAF15Zry5JryDGF1xKFWfWFX_yoW5XrW3pr
	y7GayvyFWDGFW093Zrua18uFy8Aa18JFZ2ywn8Jw17uas8GrySkFy8Za45ZF42qw43Z3WS
	y390q34Uua4DZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOT7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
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
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UMVCEFc
	xC0VAYjxAxZFUvcSsGvfC2KfnxnUUI43ZEXa7IU8tUU5UUUUU==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_052625_810280_4A6E4757 
X-CRM114-Status: UNSURE (   9.61  )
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

mtk_ecc_release() disables the ECC clock without disabling or synchronizing
the interrupt that the ECC platform device requested in mtk_ecc_probe().
A pending ECC interrupt from the last operation can therefore run
mtk_ecc_irq() after the clock has been gated and read the ECC registers.

In the test environment the clock gate is modelled by making the driver's
ioremap()ed register window non-present while the clock is disabled; a pending
interrupt is injected in the window and the access faults in the driver:

  BUG: unable to handle page fault for address: ffffc90000195204
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:mtk_ecc_irq+0xb1/0x440 [ecc_mtk]
  Call Trace:
   <IRQ>
   ? handle_irq_event+0x9c/0x1b0
   ? __pfx_mtk_ecc_irq+0x10/0x10 [ecc_mtk]
   __handle_irq_event_percpu+0x133/0x570
   handle_irq_event+0xa4/0x1b0
   handle_simple_irq+0x1c6/0x240
   ? __pfx_virq_fn+0x10/0x10 [gate_stub]

Disable and synchronize the interrupt before disabling the clock, and
re-enable it when a new client gets the ECC engine in mtk_ecc_get().  This
keeps the shared ECC device usable; freeing the IRQ here would break the next
client.

Fixes: 1d6b1e464950 ("mtd: mediatek: driver for MTK Smart Device")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Xinyu Wang <xywang2018@pku.edu.cn>
---
Tested on v7.4-rc6 with CONFIG_KASAN=y and CONFIG_DEBUG_OBJECTS=y in QEMU.
The test pre-enables the ECC clock (as mtk_ecc_get() does for a client) and
models the clock gate by marking the driver's ioremap()ed register window
non-present when the clock is disabled.  A hrtimer injects the pending ECC
interrupt.  Without this patch the page fault appears in 3 of 3 runs; with it
applied the same trigger produces no fault (1 run).  The driver is unmodified.
The test module and reproducer can be provided privately.

diff --git a/drivers/mtd/nand/ecc-mtk.c b/drivers/mtd/nand/ecc-mtk.c
--- a/drivers/mtd/nand/ecc-mtk.c
+++ b/drivers/mtd/nand/ecc-mtk.c
@@ -249,6 +249,13 @@
 
 void mtk_ecc_release(struct mtk_ecc *ecc)
 {
+	int irq = platform_get_irq(to_platform_device(ecc->dev), 0);
+
+	if (irq > 0) {
+		disable_irq(irq);
+		synchronize_irq(irq);
+	}
+
 	clk_disable_unprepare(ecc->clk);
 	put_device(ecc->dev);
 }
@@ -267,6 +274,7 @@
 {
 	struct platform_device *pdev;
 	struct mtk_ecc *ecc;
+	int irq;
 	int ret;
 
 	pdev = of_find_device_by_node(np);
@@ -285,6 +293,10 @@
 		return ERR_PTR(ret);
 	}
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		enable_irq(irq);
+
 	mtk_ecc_hw_init(ecc);
 
 	return ecc;


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
