Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C7E606A6AF
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbEXjLz1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kOssdeQD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sSfgtSTXhMH0YU+TKklWgqIcmGoTrJ4U7lgjm+VqzMs=; b=hbEXjLz15Y3Gd3GwmHsPL1SjBk
	OZB1qq5aFl5Vd8HMUkoxXUdW0xJjJqG6AgONd6ikBhNc1wwo4gyt521doxwqYnVXiNJ8BbTsxQGWH
	/DaMOsHytA6dVEafa4lh624Rp8M2BNkH4/OrMUGDL3SfWXgtLNq+tf2x/HatBkgvfogRgD+v9WU3Z
	kfy4osjKgOeLniTEykldFaVfwoYfHfOrBcL4FEN1kWnnET4jMgxL3/Vrz9g7V4IKH7qxQG7rL5WBL
	volJxOeOVcHU2JLhshBgoloIYtPfGYGt3ekaLiBsS0D8wkS8h1SKadb9Cbv76N4VGAn9fs1CMey2T
	vH8dcB3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5wK-00000007e62-4AGi;
	Mon, 14 Dec 2026 13:18:04 +0000
Received: from out28-218.mail.aliyun.com ([115.124.28.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5wI-00000007e4Y-09Ig
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:18:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797254274; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=jXHgEjWymTbV4CmiYx4b8giT+QKWzNkxId7HpwM/510=;
	b=kOssdeQDCefnE2WJW3841uVwq16xMfy7ZKn+yE3KfgS1dm8Fsa7pWifAixy6JzvjO0B3pLR/kv+R2Z0J7FcQwRxbvqL/lmjF63Z7lmOjHbrEC0IcvwDJFmmo3CYjk2sgpKrQRc9Kan20UumxYJK3pfyvHj380wDxRIIY57ZmrrU=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04822898|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00387515-0.000198205-0.995927;FP=12415970336949492293|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNfrtDg_1797254271;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNfrtDg_1797254271 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 21:17:54 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] mtd: rawnand: diskonchip: size inftl parts[] for the worst-case partition count
Date: Mon, 14 Dec 2026 21:17:45 +0800
Message-ID: <20261214131746.53932-2-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214131746.53932-1-fangxy@xiaopeng.com>
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051802_399614_3D6A3D2C 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

inftl_scan_bbt() declares struct mtd_partition parts[5] on its stack
and passes it to inftl_partscan().  The callee writes parts[numparts]
from three sites: an IPL entry when show_firmware_partition is set,
up to four BDK/BDTL entries from the i < 4 loop, and one Remainder
entry after the loop -- a worst case of 6.  The tail entry writes
past the caller's array.

Enlarge parts[] to 6.  The overflow is reachable only when
show_firmware_partition != 0, so the default path is unchanged;
memset(parts, 0, sizeof(parts)) at the call site scales with the
array automatically.

Fixes: 1a78ff6b4114 ("[MTD] Fixups for the DiskOnChip 2001 Millennium driver")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: mainline v7.4-rc5; inftl_partscan() unchanged since
1a78ff6b4114 added show_firmware_partition.

Boundary: one IPL entry (only at i == 0) + up to four BDK/BDTL
writes from the i < 4 loop + one Remainder = 6.  New size matches
the maximum.

Testing: compile-tested against v7.4-rc5 with MTD_DOC2001.  No
DiskOnChip Millennium board for a runtime reproducer.
---
 drivers/mtd/nand/raw/diskonchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/diskonchip.c b/drivers/mtd/nand/raw/diskonchip.c
index 540b6baf8..361e12627 100644
--- a/drivers/mtd/nand/raw/diskonchip.c
+++ b/drivers/mtd/nand/raw/diskonchip.c
@@ -1167,7 +1167,7 @@ static int __init inftl_scan_bbt(struct mtd_info *mtd)
 	int ret, numparts;
 	struct nand_chip *this = mtd_to_nand(mtd);
 	struct doc_priv *doc = nand_get_controller_data(this);
-	struct mtd_partition parts[5];
+	struct mtd_partition parts[6];
 
 	if (nanddev_ntargets(&this->base) > doc->chips_per_floor) {
 		pr_err("Multi-floor INFTL devices not yet supported.\n");
-- 
2.50.1 (Apple Git-155)


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
