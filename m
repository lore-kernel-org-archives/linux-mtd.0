Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2716E606A338
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rYO2eZBJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=vhplOyj6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qhCU101RykTdxR9GjI1riCIKpfPw/f/q1Q/yLVQ+jIo=; b=rYO2eZBJ0mmQ4TsVik/qTEXwrA
	7dUAL3YleZM4xjlaGTaqY6mhvOxOdDDdS7HmAx/ZlSD0KacEpb1leKii3DezWYNBWJMgRlsTbTk9p
	lcyuPotCETsuDWau8nhhqER/00T+RuALu5fmmtQOkd3VJXtOvRc4iuNWna1gDiI6Cnbck1DVzjyiz
	9CvAPGv3mf6KGtSE5jvKJ8AETibVJu6iLH5Icgq/iwz674Cscbq9u3oc1Xc+8SOOMUBieLZ8gKDt6
	k8dkwvJJXn7b0h6i3BnzHNJXNBMiK42G/GOnH+JhEom7NcEliApsJfaT+Z6IgcfiB7g2Ht6gkE2Id
	yt37qSFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwh6-0000000AL3V-3epM;
	Tue, 22 Dec 2026 10:02:08 +0000
Received: from out28-193.mail.aliyun.com ([115.124.28.193])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwh2-0000000AL1w-0Qtk
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:02:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933721; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Cl7BD+sAVsRYhJuHSe8CGOhbODdqbGlT/KyTT0+q0QY=;
	b=vhplOyj62iFpwhF2T1ohYe0hOztjPiWz3ClsF4xoNJAX+5I1XhxfZbuISRAk5rhiLyOaik5n5YEPDQ+z0lwTUnjFI3NUfHE7ob12MWaHsLIdacwYTKnPDVgXmQF8hQ1JP66FN1WeoSOFj0RAIuKIvvakfCfhCbV5r3LNe85kdbU=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.06620047|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00221049-0.000679208-0.99711;FP=13607479473000705223|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTdpwC-_1797933720;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTdpwC-_1797933720 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:02:01 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH] mtd: rawnand: nuvoton: only check BCH status of configured ECC steps
Date: Tue, 22 Dec 2026 18:01:59 +0800
Message-ID: <20261222100159.78793-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_020205_056831_7640E527 
X-CRM114-Status: GOOD (  10.92  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NANDECCESx registers hold four 8-bit status fields each, one per
ECC step.  The number of registers examined (nvtnand->eccstatus) comes
from chip->ecc.steps, so a 2 KiB page with 1024-byte sectors gives
steps = 2 and a single register.  The spare status fields of the
register do not correspond to configured ECC steps.  However, the loop
examines all four fields unconditionally.

The spare fields get index 2 and 3 from j * 4 + i.  A correctable status
in one of them calls ma35_nfi_correct() with index >= chip->ecc.steps:
addr += index * chip->ecc.size points to or past the end of the page
buffer, and the parity offset lands past the OOB area, so the
correction is written out of bounds.  A non-0x01 value in a spare
field aborts the read as uncorrectable.

Stop the inner loop when j * 4 + i reaches chip->ecc.steps, so only
fields that belong to a configured ECC step are examined.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a285cd8fad6..b8b9314773bb 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -400,6 +400,9 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 			continue;
 
 		for (i = 0; i < 4; i++) {
+			if (j * 4 + i >= chip->ecc.steps)
+				break;
+
 			if ((status & ECC_STATUS_MASK) == 0x01) {
 				/* Correctable error */
 				cnt = (status >> 2) & ECC_ERR_CNT_MASK;
-- 
2.50.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
