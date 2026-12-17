Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98605606A682
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 05:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gZtOvwbA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=emECWb/G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IzAQ38rL57Xx2YBSsra+XVqNlR+v4AKH35vSMJwqeWw=; b=gZtOvwbAKOZKv3ifGXCeNk5WsH
	PIs4z7YuTDu6OuWyOSdTQZQRsRJ20rmDNsN2CE8NYKbBKRwtQjC8NJXvkt2tDEziDf8/c9lpWr8vy
	47DDLyqLi+ha2xmWu51bklyAtWRD9owR7UGvcxBUYhgQOV7iv8pqs1Mw9yToB58mivYgxIWK6aeyQ
	7yq1lgRZcGvy277E8wQth8cePrV3HN3wDlHFB75LC/uknPd/pFTUhqlo3k10uPNO39CznG/0HNCnB
	rNuQ3xC/T+wVLFe9QEfx13Cpf/0V1RX4llObkgozor6Jh3CdOmGcLjPWFTxKdXiKi9aU21GXUVQyf
	D5S8NgCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3jM-0000000FiJT-2H4u;
	Thu, 17 Dec 2026 05:08:40 +0000
Received: from out28-123.mail.aliyun.com ([115.124.28.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3jI-0000000FiI5-43Mk
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 05:08:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797484112; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HwavGkB1UtwMXDiXTQscyAK5uP7NQU/+sU22xQR2tI8=;
	b=emECWb/GGnSlMb7sD5P+/oH8Rz1h2YH5a4Paw++m9Ge3J6O5fjlrVEGjk39ijmw4T9M0Mo9p+TS87FX8fd3mV6e/d0L4ZRhvIj/CbYXK6qCrBPEKW1OfrMRMYnT7xJxohij6+eU3lVBhrGDZVMEzJSSiYB4QbOQwoCEeNBwCWYQ=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04510648|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00317526-0.000289814-0.996535;FP=12451999683725319749|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPmiE.x_1797484107;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kPmiE.x_1797484107 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 13:08:29 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] mtd: rawnand: diskonchip: size inftl parts[] for the worst-case partition count
Date: Thu, 17 Dec 2026 13:08:22 +0800
Message-ID: <20261217050823.22738-2-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217050823.22738-1-fangxy@xiaopeng.com>
References: <20261217050823.22738-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_210837_228457_799CE65A 
X-CRM114-Status: GOOD (  11.54  )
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

Link: https://lore.kernel.org/linux-mtd/20261214131746.53932-2-fangxy@xiaopeng.com/
Fixes: 1a78ff6b4114 ("[MTD] DiskOnChip: Scan the entire device for Media Headers.")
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
