Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B47606A32F
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 13:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vI3PiNhk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bCsT86sR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MXVkzMrR6eB5uF7PcCOG2R0/oVfbYraGRhIk9C/o9Dw=; b=vI3PiNhk+Y1croIEGGWxlXaMG4
	UYTpFMMxeqXOoVw01c8zsydrtGgbpGeY6b5cmEr53Ku9lkaNT7vZplF/O+R57gK7dLvsjXkYBw3ra
	b8huCdkZrOuBb0h+CNF3nkqwFf73phWIM6ZhfYxmM98RroQadocwjxnYoQFmGJgmKg6FKFoEk7pxI
	fn82nB0DGh0TH6c6D/1LOpwKM7A2u5xmEEEAbezhCN4a9puc1mxXuGWP4w9FjUp1WgomP1WzfM60y
	eLxVW2yeRbUx0F8LCDKbnRnLGo0lIehf1H/QfxwdLdiRjNOkv9jZFPtfaElDu37t9HwK11Zj1Kgeo
	yVzSLDDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI1Z-0000000CAxD-3bhH;
	Wed, 09 Dec 2026 13:48:01 +0000
Received: from out28-217.mail.aliyun.com ([115.124.28.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI1W-0000000CAwH-2p8T
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 13:48:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796824071; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dn3RfDDSwZjwj/u6lPAzMWG1144usY+UTfEurKRo4Hc=;
	b=bCsT86sRA1m6UXfIskAfr4LiGbRtqTlpU2Uh8bQrauhZSH7E+C3WsURZxu1K2yDJiVOIUoI2xVG1+MevfcSpVH8kimqeGH1Ya2BoylBjjgUy7UFv2v8qnUKNTksJ35gsdtTPdgbt7EaXms7RFNl6WuFFB/Fl/oPrN/utXx5I0pI=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04611435|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0171187-0.0027263-0.980155;FP=3261796619831813862|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kK3AyLY_1796824069;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kK3AyLY_1796824069 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 21:47:50 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] mtd: mtdpart: use parent_size consistently in the bounds check
Date: Wed,  9 Dec 2026 21:47:48 +0800
Message-ID: <20261209134748.71300-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054758_924506_E4720C94 
X-CRM114-Status: GOOD (  12.83  )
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
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

allocate_partition() validates a partition against parent->size, but
the surrounding checks and the truncation itself work on parent_size
since commit 9e3307a16953: with SLC emulation, add_mtd_device()
shrinks mtd->size while part.size keeps the original value.  This
leftover condition mixes the two size domains, can fire for a
sub-partition that fits, and its u64 addition can overflow.

Compare the size against parent_size - child->part.offset instead,
which the preceding offset check guarantees not to underflow.  The
practical impact is limited; this is mainly a small fix to keep the
boundary handling consistent.

Link: https://lore.kernel.org/linux-mtd/20261204154447.49925-1-fangxy@xiaopeng.com/
Fixes: 9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC NANDs")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: mtd/next (4e5457fcb); the condition is unchanged since
9e3307a16953.

Changes since v2:
- Rebase onto mtd/next so the patch applies after the printk ->
  pr_warn conversion on mtdpart.c (506282bef).  No code or wording
  change.

Boundary analysis: the preceding check guarantees
child->part.offset < parent_size, so parent_size - child->part.offset
cannot underflow.

Testing: built and booted v7.4-rc5 with and without the patch on a
debug-only harness (fake MLC master, 256 KiB eraseblock, two pairing
groups); a sub-partition of an slc-mode parent partition keeps its
requested size with the fix in place and is resized by the truncation
path without it.
---
 drivers/mtd/mtdpart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index df93f198b..ec31ce643 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -144,7 +144,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *parent,
 			part->name);
 		goto out_register;
 	}
-	if (child->part.offset + child->part.size > parent->size) {
+	if (child->part.size > parent_size - child->part.offset) {
 		child->part.size = parent_size - child->part.offset;
 		pr_warn("partition \"%s\" extends beyond the end of device \"%s\" -- size truncated to %#llx\n",
 			part->name, parent->name, child->part.size);
-- 
2.50.1 (Apple Git-155)


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
