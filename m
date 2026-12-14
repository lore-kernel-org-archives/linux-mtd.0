Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9219B606A681
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CEnYsK7l;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Ps+MDRYy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5VaNrcXIoaqjLMKbLXxhYw8c1dwJIvH8llqGSut5WiI=; b=CEnYsK7lJNc7hrzvsMcCWOcYJx
	q0POydTXaVEKeLL6/URV3+E/NIa2xz7DjqWsxqWgWcHcXnE3EZkuu62brZxVVzOezAEdXRGJ3MGsf
	KTxihuH8eFErZxboVe88dI9GiuaOqFe05yvMWA7eDLOCE37FUMzpOJQsj+Fn2f9NjWA4cr+M1ZuVs
	NglJfGSAiml2nqe3jCihIk227lZ4Yff8U88ShO6Cqrol9546fJhksMV2UfhV7lB9L5VgFNjI9bUYi
	iJIGA74gj5Q7XBKdpcE1R9dqKc1zBrzNCNzuT1XdTlNmXjDcB8UqKQt2G4Tw04PvAFwzcko9OrFm+
	exawXubg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5wM-00000007e6O-0sYx;
	Mon, 14 Dec 2026 13:18:06 +0000
Received: from out28-52.mail.aliyun.com ([115.124.28.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5wI-00000007e51-0imj
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:18:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797254278; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=MKQgucD2fFCVipv0NEF5aX+26B9e/rlztXfAk9e588g=;
	b=Ps+MDRYycL9h56QnAvjzFwGi7YEqAPIOBl8qAg98E2K5fOW2SzORkPxQleXXbMLtHpntVc6EqrGOttv51J+exE0iP4bdhWNjf7qJx5VmtzZnY7t1y/t/CToGnTfGwdvJxMbE0lJTACVuquXCEDiv2qoO1lzxUrxy5wUlQqqC9m0=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04685913|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00361987-0.000244829-0.996135;FP=12557833686556958231|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNfrtGc_1797254274;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNfrtGc_1797254274 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 21:17:57 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] mtd: rawnand: diskonchip: size nftl parts[] for the worst-case partition count
Date: Mon, 14 Dec 2026 21:17:46 +0800
Message-ID: <20261214131746.53932-3-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214131746.53932-1-fangxy@xiaopeng.com>
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051802_515272_6FDA6548 
X-CRM114-Status: GOOD (  10.75  )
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

nftl_scan_bbt() declares struct mtd_partition parts[2] on its stack
and passes it to nftl_partscan().  The callee writes parts[numparts]
from three sites: a Firmware / Media Header entry when
show_firmware_partition is set, the BDTL entry, and one Remainder
entry when offs < mtd->size -- a worst case of 3.  The tail entry
writes past the caller's array.

Enlarge parts[] to 3.  The overflow is reachable only when
show_firmware_partition != 0, so the default path is unchanged;
memset(parts, 0, sizeof(parts)) at the call site scales with the
array automatically.

Fixes: 1a78ff6b4114 ("[MTD] Fixups for the DiskOnChip 2001 Millennium driver")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: mainline v7.4-rc5; nftl_partscan() unchanged since
1a78ff6b4114 added show_firmware_partition.

Boundary: Firmware-header + BDTL + Remainder = 3.  New size matches
the maximum.

Testing: compile-tested against v7.4-rc5 with MTD_DOC2000.  No
DiskOnChip NAND flashcard for a runtime reproducer.
---
 drivers/mtd/nand/raw/diskonchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/diskonchip.c b/drivers/mtd/nand/raw/diskonchip.c
index 361e12627..7d01be776 100644
--- a/drivers/mtd/nand/raw/diskonchip.c
+++ b/drivers/mtd/nand/raw/diskonchip.c
@@ -1132,7 +1132,7 @@ static int __init nftl_scan_bbt(struct mtd_info *mtd)
 	int ret, numparts;
 	struct nand_chip *this = mtd_to_nand(mtd);
 	struct doc_priv *doc = nand_get_controller_data(this);
-	struct mtd_partition parts[2];
+	struct mtd_partition parts[3];
 
 	memset((char *)parts, 0, sizeof(parts));
 	/* On NFTL, we have to find the media headers before we can read the
-- 
2.50.1 (Apple Git-155)


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
