Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0350606A31F
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 05:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LPX5/cHN;
	dkim=temperror header.d=stu.xidian.edu.cn header.i=@stu.xidian.edu.cn header.a=rsa-sha256 header.s=dkim header.b=42SVW/5j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n7kwRCfla8RhBtPAgBggH5zVTZuZmiiFmOkM1UOKaSM=; b=LPX5/cHNoX4xh+R3zm19sRTUZ8
	AUwRTkb6IU3d75mJUCWfKeK5iIReAx8rDcVuoCVXrEWI2bRjPywtAoGXi6DJIWA3o6NAysc5LhVlj
	FB2YS9wRCougLh/b6V2UDXi7V92sOTnSxF+jN/TMegGG3LI0kPQwcuqCuvvYl+xF9mJlnQsCAMM1+
	hXYvM2b8WN6ura59Go6O02tKSA2v3pLq+lGNYmExy8gnkGcMf4XOEKzHm6tX8jbW8ecU6UPwGKJVD
	+k1MupkVnh2zg0zWUU62h6PMUHUzjatWBq+TtG5Z7VTZ+m19UXnan1UIJpkSvE486ZOYFpWUkmoPR
	DnMuvSuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdL3N-00000009fXy-02eo;
	Tue, 15 Dec 2026 05:26:21 +0000
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdL3G-00000009fVv-2ZpN
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 05:26:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=JM5KU+m8dL
	qQ+3vw/dvBVlztQzsF6eRLeT5WuOACakM=; b=42SVW/5ji1WKlEp65csumm6d4f
	z7N0Ed0uMMTjXFNMbdARrLUbL71qDYmKNSEMJ6+jnEMaOmCDh1cJwpt9dz54anYx
	a02pxUU6BQSnk1TQxJ9/k8e+9sG5ckgcECgTMWeIbh6kDce7nwi7eRCzJEyRHn9q
	ZvTSsMeiREWWrNsBY=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkCmbMZqzyBrtA5LAA--.2472S2;
	Tue, 15 Dec 2026 13:26:03 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: Richard Weinberger <richard@nod.at>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] mtd: rawnand: cafe: drop redundant DMA buffer free
Date: Tue, 15 Dec 2026 13:26:01 +0800
Message-Id: <20261215052602.37189-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: BrQMCkCmbMZqzyBrtA5LAA--.2472S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF48Ww4rXryDJry5GFW7urg_yoW8Wr1Dpa
	98Xay7CryUJw40vwsxua1akry5Aan7J3y5Kryvv397uwnxZFZ3C3sIyF9F9F45G34vkr4I
	qFZxXFyrCrn8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJV
	W8JbIYCTnIWIevJa73UjIFyTuYvjxUcmL9UUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUIBWsgAYBe7wAAsy
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_212615_413107_ED0D8634 
X-CRM114-Status: GOOD (  10.28  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nand_cleanup() calls nand_detach(), which invokes the controller's
cafe_nand_detach_chip() callback. That callback already frees the
coherent DMA buffer. Freeing it again in cafe_nand_remove() led to
the following report during driver teardown:

  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1846!
  Call Trace:
   ___free_pages+0xfc/0x120
   dma_direct_free+0x48a/0x630
   dma_free_attrs+0x2e1/0x440
   cafe_nand_remove+0x1f4/0x2a0

Remove the second dma_free_coherent() call and leave the buffer
cleanup to cafe_nand_detach_chip().

The fix was compile-tested on x86-64 with W=1 on Linux 7.3.1.
No runtime test of the fix was performed.

Fixes: 73a27db86581 ("mtd: rawnand: cafe: convert driver to nand_scan()")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/mtd/nand/raw/cafe_nand.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/cafe_nand.c b/drivers/mtd/nand/raw/cafe_nand.c
index f3117b031..e700f45d0 100644
--- a/drivers/mtd/nand/raw/cafe_nand.c
+++ b/drivers/mtd/nand/raw/cafe_nand.c
@@ -824,7 +824,6 @@ static void cafe_nand_remove(struct pci_dev *pdev)
 	nand_cleanup(chip);
 	free_rs(cafe->rs);
 	pci_iounmap(pdev, cafe->mmio);
-	dma_free_coherent(&cafe->pdev->dev, 2112, cafe->dmabuf, cafe->dmaaddr);
 	kfree(cafe);
 	pci_disable_device(pdev);
 }
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
