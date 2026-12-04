Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1114D606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rtbQvSzl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qBDItTcy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BV29iuVovHGrvFMzNmo3hxBz2YM7mC2o/ajMeUUQfNs=; b=rtbQvSzlk8DTDXtc0kUe9Mv25x
	CdWuD7WNZUMZt8S3TdLcayOZJApJAO7T4PVMInPRo3AgHsMnOejpJpWdLmSb8om6017zEmm+g7Xx1
	mU/wXm9vQP3VzyJlPq9vKq6F2p906waT70Ot/MKfaNaMLXi+VkmYaCfCFYyBTTojQBm0nib95Xu9d
	kGR80Yd/fGsSLMqZxFQPG+aKQxIyJqT6LuTWMXZ6y6/0SmPm0WsWtYAmgkGs2S7Ki3saOPrTeYI1V
	ECgJT0mZ4ZZdEaQ0qo9Dqp6xnx/YKnzRrEHuCCP4AXHtccdTEfo8fOiLL3/fJLsWRKKbZ8zdVxAaq
	pmbmpNVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPKK-0000000HIxK-0U8z;
	Fri, 04 Dec 2026 09:11:36 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPJw-0000000HItr-0sMQ
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:11:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=13
	9rvD5awK24oNEMmmcWXIchAjzHDzYWT7mfaDd3zkU=; b=qBDItTcyuf3JF8vyef
	oysySS5NXCjIBLc0WBob78ZhcJ8XVk4gcv7dc46yhfVkF0W4mNOt+l2STfwP2Pnv
	DWn7YV1RCCyaZHAM49fa87GjRgtm12QJYNhiEdrBhY7o7BJxNToO698k3+rRaXTM
	RXw8NpiihGiBSS2dIQrSb2LKM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAHDTyXgxJrhejUJw--.16973S2;
	Fri, 04 Dec 2026 17:10:48 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: stable@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: nand: ecc: release OF node reference when platform device is not ready
Date: Fri,  4 Dec 2026 17:10:47 +0800
Message-ID: <20261204091047.1768390-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgAHDTyXgxJrhejUJw--.16973S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1DAw17Gw13GryxXF1xAFb_yoW8GFyrpr
	WUCa4YkryUGw4093W8urW5urW2y3ZFkrWF9as7tryF9wn3Jw15Ar1jga4jqF15AFWrJayj
	qw4Dt3WFvr18ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZ9N-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RhmtmsSg5jeDwAA3W
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_011124_773480_19E40838 
X-CRM114-Status: GOOD (  10.01  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nand_ecc_get_on_host_hw_engine(), of_parse_phandle() acquires a
reference on the nand-ecc-engine device_node. If of_find_device_by_node()
returns NULL, the function returns ERR_PTR(-EPROBE_DEFER) without calling
of_node_put(np), leaking a device_node reference on every deferred probe.

Call of_node_put(np) right after of_find_device_by_node(np).

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 96489c1c0b53 ("mtd: nand: ecc: Add infrastructure to support hardware engines")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/mtd/nand/ecc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/ecc.c b/drivers/mtd/nand/ecc.c
index 1d809cbd4..11a3c98aa 100644
--- a/drivers/mtd/nand/ecc.c
+++ b/drivers/mtd/nand/ecc.c
@@ -682,12 +682,12 @@ struct nand_ecc_engine *nand_ecc_get_on_host_hw_engine(struct nand_device *nand)
 	np = of_parse_phandle(dev->of_node, "nand-ecc-engine", 0);
 	if (np) {
 		pdev = of_find_device_by_node(np);
+		of_node_put(np);
 		if (!pdev)
 			return ERR_PTR(-EPROBE_DEFER);
 
 		engine = nand_ecc_match_on_host_hw_engine(&pdev->dev);
 		platform_device_put(pdev);
-		of_node_put(np);
 
 		if (!engine)
 			return ERR_PTR(-EPROBE_DEFER);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
