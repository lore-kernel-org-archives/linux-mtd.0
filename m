Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC25606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dbcEDU0a;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=KCnb0PH6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pUfA6onA4bax2gxGLJVu3bdzEFJIZv53JBvtSStdatw=; b=dbcEDU0aQMB/YcGS6KHAGHV3qF
	Nv4juMbV22O/FIP5YzR1/6eyfUim5l8JampX8JpfXQpMiTvxx/aBik9SfLRCvmdHoyZ9yoIDYXRgv
	e8AjV4UpvTO2L37TnWdT1iXx1AJulQ9cAPWiG1fglcleotOazxfB6qZWo+4OvXz9LFQW8uHhZmA9S
	ZjBjZZcNbs4PPtsDICbANgUNvrAlepnGXQ/CdGQGtUegOvsP5wc96C1XypIExguDSnhSBhl6yUUqg
	hQ4AMycXYUiedWzTW+yBjaSgSYZ4X4QFAhRiC/s5eav+iP0YCqHwaJjXDBZfB0pCzApn9goXkerl+
	dmhM04Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxLO-0000000AQjw-2ZTJ;
	Tue, 22 Dec 2026 10:43:46 +0000
Received: from out28-123.mail.aliyun.com ([115.124.28.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxLL-0000000AQjc-0yIl
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:43:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797936220; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tynnXD4lE+LZoEg51ZB5WXBv+SOxbwJhQSa2ydCHctg=;
	b=KCnb0PH6VeZL5pwW5O4t/sDMdELo/VXem5yLDlkVIDFD+fT2rigw/4g5NATSxM3t9RARC/uARJUprMTqYU5i7DQl/QFxOYuo3Z4+T/o36kTceP6HoGAWCEFp2FiTPJUmAjnm8rKlJB7XbiZ0oa/JnvNGxKN9PE3GTi6ZIULOIPs=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.1118331|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00744544-0.000401083-0.992153;FP=12420782588260533319|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kTXYkKx_1797936219;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTXYkKx_1797936219 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:43:40 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH v2] mtd: rawnand: nuvoton: only check BCH status of configured ECC steps
Date: Tue, 22 Dec 2026 18:43:38 +0800
Message-ID: <20261222104338.96842-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_024343_470794_B62E4D4D 
X-CRM114-Status: UNSURE (   9.09  )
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
steps = 2 and a single register.  Only two of its four status fields
then belong to configured ECC steps, but the inner loop in
ma35_nfi_ecc_check() examines all four fields unconditionally.

Stop the inner loop once j * 4 + i reaches chip->ecc.steps.  This
skips the unused status fields and is a small performance improvement
for this uncommon configuration.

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
