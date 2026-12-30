Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DE3606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 23:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kcZpMAfl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eoPD4ta9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jlpnahFVXGEJFIVzDlvrNr5Va466gkbMjtLSjS1dt8Q=; b=kcZpMAfljKMnfaaAv/JV5xLLo/
	cGKJjVuNPBqB+H6Mm3v3RJkWU038CxTkLwVBHfxWNcO5ix1BB+7B+NoSY//Q68KMC1YCJm9UiVAdG
	dF3VsRrkZu6QxDbDVWqKZ7qRx3ApVFFxt0gxiEGCrCk4sT1iCB6FuA19A/gQWiZH84NsslP1mVDto
	33MEN4YZ9Qj7+3BrRPtwzpPCabMpDbGCA9Bh5Ppu6k5SKa1xBKCgkKOTqXMTQwSQw7xPodMu3XajE
	xAwt9X3jhCoBhm3E93Ay04/3SW2Q1IYbr3zQ3gFh79ikRLdu7Y2WhfTd2BdYf0OC1zSFuEXF9Abc8
	1LPUON4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2hf-00000006aJK-09mS;
	Wed, 30 Dec 2026 23:03:31 +0000
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.246.77.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2hc-00000006aIm-39CS
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 23:03:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798671808; x=1830207808;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ZvEs93iB7o3y0HCd2xtbS5dU7JH4mAuqQ8HlR3OlU6s=;
  b=eoPD4ta97NxnjiQLdcwRv5ip0WAoJbfBlRAQEgfH55YLzeKeKeJPbU/0
   QZMtL619nsu6qQ+iGW8AasiUtruie7HkB7zjyye2dxppG01HLaQ0xj9NQ
   OrGtgnXT6zXWCWQOxCgwng8Vue+YygfgqpUz0+yp2y7mC8ph9IOhWmgAf
   uQTc0C9tPJ5FmjoqFbWcwWtQG2XBODYiKQh7l+XgCBE8PgRQ/Rh/tc+fy
   ZYAC+lSjRdkU1a7OLzzbfKs+HlhuiGSHfssYcjVb5wfEuR5twmZSAw+2o
   BUpx+0NFJ7fZG+YrbI157pAa/cIxGoEIz44fI0wreQTOShw8xxZyX4xsr
   w==;
X-CSE-ConnectionGUID: q3af16qfRaaMIxCh/pKtoA==
X-CSE-MsgGUID: xrejl9bZRdiq9oHlEJriEw==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38436165"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:03:26 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:22111]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.217:2525] with esmtp (Farcaster)
 id 454d0562-2455-4583-a3c7-8c999f3e392b; Wed, 30 Dec 2026 23:03:25 +0000 (UTC)
X-Farcaster-Flow-ID: 454d0562-2455-4583-a3c7-8c999f3e392b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 23:03:25 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 23:03:25 +0000
From: Jay Wang <wanjay@amazon.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger
	<richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>
Subject: [PATCH] mtd: mtdswap: parse a copy of the partitions parameter
Date: Wed, 30 Dec 2026 23:03:23 +0000
Message-ID: <20261230230323.3316-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_150328_837495_B5E81C9C 
X-CRM114-Status: GOOD (  15.14  )
X-Spam-Score: -11.9 (-----------)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_ALL,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The partitions module parameter lists the MTD devices that mtdswap
should use, for example partitions="1,3,5" as the parameter description
suggests. mtdswap_add_mtd() runs once for every MTD device and parses
the list with strsep() directly on the parameter buffer. strsep()
replaces each ',' it passes with a NUL, so after the first call the
buffer holds only its first entry and every later device is compared
against that entry alone.

As a result mtdswap attaches to at most the first device in the list.
With nandsim parts=64,64,64,64 and partitions=1,2,3 only /dev/mtdswap1
is created; the swap devices for mtd2 and mtd3 are silently missing.

Copy the parameter into a local buffer and parse the copy, so that
every call sees the full list. With the change the same setup creates
/dev/mtdswap1, /dev/mtdswap2 and /dev/mtdswap3.

Fixes: a32159024620 ("mtd: Add mtdswap block driver")
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 drivers/mtd/mtdswap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdswap.c b/drivers/mtd/mtdswap.c
index 92e38ece8931..282707953d6c 100644
--- a/drivers/mtd/mtdswap.c
+++ b/drivers/mtd/mtdswap.c
@@ -1335,6 +1335,7 @@ static void mtdswap_add_mtd(struct mtd_blktrans_ops *tr, struct mtd_info *mtd)
 {
 	struct mtdswap_dev *d;
 	struct mtd_blktrans_dev *mbd_dev;
+	char buf[sizeof(partitions)];
 	char *parts;
 	char *this_opt;
 	unsigned long part;
@@ -1342,10 +1343,16 @@ static void mtdswap_add_mtd(struct mtd_blktrans_ops *tr, struct mtd_info *mtd)
 	uint64_t swap_size, use_size, size_limit;
 	int ret;
 
-	parts = &partitions[0];
-	if (!*parts)
+	if (!partitions[0])
 		return;
 
+	/*
+	 * strsep() writes into the string it parses, and this function runs
+	 * once for every MTD device, so parse a copy of the parameter.
+	 */
+	strscpy(buf, partitions);
+	parts = buf;
+
 	while ((this_opt = strsep(&parts, ",")) != NULL) {
 		if (kstrtoul(this_opt, 0, &part) < 0)
 			return;

base-commit: d9b68b04256078f8918d9f6bfeabcc85f98aa83c
-- 
2.47.3


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
