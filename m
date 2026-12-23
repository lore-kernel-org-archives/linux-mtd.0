Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DEC606A31A
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 06:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0sQgDAq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XPOrtfg0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fTIMLXNilSBuPHwPO0VLYEXRuez584sgW6uUGpZjMSQ=; b=k0sQgDAqhBKmf+NgGKsBt5PCrR
	l1payvY+v/rYYJrtW6yyKRjRwTyurDqA/+rCzZ28valCpVDw3TK9SsuqJVuwbwBp/SkU1kldW19ok
	1sOFIoTFjGA1gvz10q9xGUxtrvyYHKG3tOoDvUcsfczIYqtmvRMBacnmerTM/2BaxrPhItjMEqyg7
	Sb7DyuEOw+iAgO0bvvCtarxCfED02CC+Prs41JlKyfFaDuaVeB5S4kI5I6M7gMvV4F96kEheJyS4p
	EsdiIP65gHkyGTtnHIf0EULW7eM/Uxj+UYMaDDS5oNYAHX8yUXra67wCp4scwM6ArSR6bRlVmOtoV
	kuplgo0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFXk-0000000CXjV-2p9K;
	Wed, 23 Dec 2026 06:09:44 +0000
Received: from out28-221.mail.aliyun.com ([115.124.28.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFXe-0000000CXiw-1iy9
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 06:09:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798006175; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8x80d9HgMxy2QNMoXlJcon+/cTIa0jkLzIi4hf6/X78=;
	b=XPOrtfg022nMCjfSnZ+plQPqKg54RI3OdNl8j8a80MhMhBChNwdm25Ptek9WCHPHeZBvmDtM2HRT0brh/s1hl5Dtw8FhRWDrt+4pBxUr7shFSJemxWdxsamvdMRQhlpT/kSBfTB1lwaGzY59B38MwGeZda/2L0pXJ14cWK3veoE=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.05487569|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00350752-0.00266493-0.993828;FP=12429929459316452551|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kUGrhgG_1798006173;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kUGrhgG_1798006173 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:09:34 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH v3] mtd: rawnand: nuvoton: skip error-free and unconfigured BCH status fields
Date: Wed, 23 Dec 2026 14:09:32 +0800
Message-ID: <20261223060932.31883-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_220939_961690_BF9B6350 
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ma35_nfi_ecc_check() only skips a NANDECCESx register when all of its
status fields are zero.  Within a non-zero register, every field that
is not 0x01 is treated as an uncorrectable error, including 0x00.
A field of 0x00 means that the corresponding ECC step is error-free.
As a result, a correctable error in one configured step is reported as
uncorrectable as soon as any other field examined in the same register
is 0x00: another error-free configured step, or an unused field when
the register holds fewer than four steps.

The inner loop always iterates over all four fields of a register,
regardless of chip->ecc.steps.  For a 2 KiB page with 1024-byte ECC
steps, chip->ecc.steps is 2 and only one register is used; the remaining
two fields do not belong to a configured step.

Skip 0x00 status fields, and stop the loop once j * 4 + i reaches
chip->ecc.steps.  Correctable errors on configured steps are then
handled without the zero fields aborting the read, while genuine
uncorrectable errors are still reported.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a285cd8fad6..504a7381ad9e 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -399,7 +399,13 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 		if (!status)
 			continue;
 
-		for (i = 0; i < 4; i++) {
+		for (i = 0; i < 4; i++, status >>= 8) {
+			if (j * 4 + i >= chip->ecc.steps)
+				break;
+
+			if ((status & ECC_STATUS_MASK) == 0x00)
+				continue;
+
 			if ((status & ECC_STATUS_MASK) == 0x01) {
 				/* Correctable error */
 				cnt = (status >> 2) & ECC_ERR_CNT_MASK;
@@ -412,7 +418,6 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 				dev_err(nand->dev, "uncorrectable error! 0x%4x\n", status);
 				return -EBADMSG;
 			}
-			status >>= 8;
 		}
 	}
 	return maxbitflips;
-- 
2.50.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
