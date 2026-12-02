Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF912606A32E
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 14:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MUvMZ2yv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LCZW4Mgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z2l3HFeuEoU/0GFxr5Bjsi3DPts+y1H52Wt3GyC5Cec=; b=MUvMZ2yvBnWTNnabaKwSJVmt3g
	Wc/2GUqSlyzexGU8HIm1rPz+j/BIAiJcK+mDwFNvRLm+dG1CUS5QuDtYbpFDInH77FUwa2HXV+MJf
	Waa5UQvsRa/n7yfSCJ19m/m9uJrTSSpZcJFPb05DjP19ETSrNXvA6qB3JLt8YLzLr7E1vKoGiW5s3
	1OhmnyYSeSA0Gn8jnHAwWT9ULSU18d0f/IUtYsM51pqLTp1Su7w5LZhmBOTo0N9SCgWDcdZsgjp6s
	emAmA4T1FLbUkLWR55AI/hgBu3/cHC4H7d+mufQ8bMnmvWUNmfEv9E9jbAFIm1evyEviEZ7/X/EtG
	rwKH5ueA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlgS-0000000BoJw-1WVv;
	Wed, 02 Dec 2026 14:51:48 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlgP-0000000BoII-04Jg
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 14:51:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 89FEF4E41849;
	Wed,  2 Dec 2026 14:51:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5E6786075F;
	Wed,  2 Dec 2026 14:51:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3DBDA11EA19BC;
	Wed, 02 Dec 2026 15:51:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223098; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=XxbQDUWSJWRaV7W3bPfid11cjQ9tGnYVPpuM27UcvrA=;
	b=LCZW4Mgg0EjqUwBfVtT/dDO53UFoWk1vloeWs1DP+pEVa3gOfWdhVQuCY8QiY/xRs6SDd5
	UEWL5Ls7zmZxbrPVBE127KkKhX5+RtRDZdPwoB/S0PC2jbkglCzyxvfIW9jYWm9CLUtg3m
	/JGl+NBkRhi2/fO9ub6/t5mByFcvXiPXGwdlqUu7iE6pfQVMUZe1yKkgDcBjsagAyw0Lbl
	uETz798pYJ2GUn2OPR/lU90zC4LlWenpIsGneLaQPj7RctfIdlDsQsXRaumwjMBaQcHGvP
	Pfuf3NidUlOJuVP5icX+VqOXHQ3GeeVEGyYif2uwapQGQlutdqKNpHZrlzKm1A==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	linux-mtd@lists.infradead.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH] mtd: spi-nor: winbond: Drop octal PP support for W25Q256JW
Date: Wed,  2 Dec 2026 15:51:24 +0100
Message-ID: <20261202145124.483873-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_065145_192503_5CEF4BBF 
X-CRM114-Status: GOOD (  10.25  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The W25Q256JW reports support for octal page program in its SFDP but
does not actually support it, according to my own tests as well as the
datasheet.

Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---
 drivers/mtd/spi-nor/winbond.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/mtd/spi-nor/winbond.c b/drivers/mtd/spi-nor/winbond.c
index 51f6bcd3f8e5..5ca88749eaaa 100644
--- a/drivers/mtd/spi-nor/winbond.c
+++ b/drivers/mtd/spi-nor/winbond.c
@@ -147,6 +147,20 @@ static const struct spi_nor_fixups w25q256_fixups = {
 	.post_bfpt = w25q256_post_bfpt_fixups,
 };
 
+static int w25q256jw_post_sfdp_fixups(struct spi_nor *nor)
+{
+	struct spi_nor_flash_parameter *p = nor->params;
+
+	/* W25Q256JW advertises octal page program but doesn't actually support it */
+	p->hwcaps.mask &= ~SNOR_HWCAPS_PP_OCTAL;
+
+	return 0;
+}
+
+static const struct spi_nor_fixups w25q256jw_fixups = {
+	.post_sfdp = w25q256jw_post_sfdp_fixups,
+};
+
 /**
  * winbond_nor_select_die() - Set active die.
  * @nor:	pointer to 'struct spi_nor'.
@@ -667,6 +681,7 @@ static const struct spi_nor_fixup winbond_fixups[] = {
 	{ .fixups = &winbond_nor_fixups },
 	{ .id = SNOR_ID(0xef, 0x40, 0x18), .fixups = &w25q128_fixups },
 	{ .id = SNOR_ID(0xef, 0x40, 0x19), .fixups = &w25q256_fixups },
+	{ .id = SNOR_ID(0xef, 0x60, 0x19), .fixups = &w25q256jw_fixups },
 	{ .id = SNOR_ID(0xef, 0x40), .match = winbond_rv_match,
 	  .fixups = &winbond_nor_partname_fixups },
 	{ .id = SNOR_ID(0xef, 0x40, 0x21), .match = winbond_jv_match,
-- 
2.47.3


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
