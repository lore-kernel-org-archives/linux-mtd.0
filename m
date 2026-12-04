Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03F8606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 15:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nl//XV0G;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kwsypIZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j4cKwnZifFOiZADmOiSmQZmiqpV2cKXcPAV/DPngRFw=; b=nl//XV0G2hj4RWari71iPbuj+v
	HDdbn4mew98DgOJkqK6WlO8d4S2UQDPTGRf5LFoE/ievzsL9n3q1+sOnk/kOP+3bX1X4N675k1UxG
	dWEOQwC03k3DLjeONgAFwlRumqLLARnN6ZnnBffnQb2UwOBgFPb160f3hbhy4JIkvik+Dj2q0Qyut
	OASdI4uFcR09rbrKtoORbQdoHrcv66vtSS7RVU7N9lJwOd0z5IzweFB0b8zPrIKmQ5r7lu1pFvZJZ
	lqVB2fuivfhL/Bz5zFjxG2ge1XhaJgRlwzTZ93/G1NFPNNGVwP8YlL0z981CnLCAt+PVgMOZt/i/Q
	1jd1wlYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVT6-00000000oVD-1IX8;
	Fri, 04 Dec 2026 15:45:04 +0000
Received: from out28-173.mail.aliyun.com ([115.124.28.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVT0-00000000oSP-24at
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 15:45:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796399094; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ITrzKtclfIfl5zX4+1+Bctx+VFwz5c4/FmQFSDgV8SY=;
	b=kwsypIZUB09DM0uWZ9gGLCX4HJQ53p9TFP2DANEh0dPB6LeqEbMfMzTN7z5Sz6Pu+7B7tJ8oIkIO+AisdZ+Z/bWD6TjIj4Vdl9IvCWk5mPPB3ShAdfndlyRYQrULO/d6TrkyQ1MgVMnCDCPemFkzvHzecxXmbxv9XQSIZKB+54U=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04549905|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00983952-0.00372105-0.986439;FP=3311335940794098405|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kGpnOng_1796399093;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kGpnOng_1796399093 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 23:44:54 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] mtd: mtdpart: use parent_size consistently in the bounds check
Date: Fri,  4 Dec 2026 23:44:47 +0800
Message-ID: <20261204154447.49925-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_074500_371175_25FEDE07 
X-CRM114-Status: GOOD (  13.83  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Link: https://lore.kernel.org/linux-mtd/20261203080547.15619-1-fangxy@xiaopeng.com/
Fixes: 9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC NANDs")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

Base: v7.4-rc5 (fe6ff8d5d675); the condition is unchanged since
9e3307a16953.

Changes since v1:
- Reworked the commit message following Miquel's review: the primary
  point is the mixed size domains left by 9e3307a16953, the overflow
  is a secondary observation, impact wording downgraded.
- Fixes tag now points at 9e3307a16953 instead of the initial import.

Boundary analysis: the preceding check guarantees
child->part.offset < parent_size, so parent_size - child->part.offset
cannot underflow.

Testing: built and booted v7.4-rc5 with and without the patch on a
debug-only harness (fake MLC master, 256 KiB eraseblock, two pairing
groups); a sub-partition of an slc-mode parent partition keeps its
requested size with the fix in place and is resized by the truncation
path without it.

 drivers/mtd/mtdpart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index ddded0dbe77e..1b396f3bd928 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -143,7 +143,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *parent,
 			part->name);
 		goto out_register;
 	}
-	if (child->part.offset + child->part.size > parent->size) {
+	if (child->part.size > parent_size - child->part.offset) {
 		child->part.size = parent_size - child->part.offset;
 		printk(KERN_WARNING"mtd: partition \"%s\" extends beyond the end of device \"%s\" -- size truncated to %#llx\n",
 			part->name, parent->name, child->part.size);
-- 
2.50.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
