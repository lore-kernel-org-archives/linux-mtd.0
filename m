Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1BC606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 11:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HQptvHk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m0kwu/AV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dJZvczdc1uCmW3pByIjkH8vldSWZBX4NeEQUpA7bnw4=; b=2HQptvHksRGuhmnGAhxelO2eMK
	mRmzyQDUsqB0M0QDWvTDV/UhMS6rxE2r+LPT4HBvW0Eo0lzUep5EcJY87gwKZWCft9Il7fZpLKzug
	HqbjC953qZq7uQr8ySDEaC91DBkNTTULvjQpEK+OFQs257kiJW/oBc0IHzsZ94empDbk8+eVkaFSc
	lQjpgu5vmMMdDB56osgfy46VXUJHgd0PGH0noFXL+raSPM7dNiZlYOsUiasyeDT1GkKDChfj0K6zm
	rRzdMBwRjZSoNzmQefvEJ+bGsdkcKEgUNGcZUiOuC7UjJBgHlHv3P2e86vVup19qye4UiNQQzaiDo
	5C/S4mtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4nI-0000000EMYe-0wLN;
	Thu, 03 Dec 2026 11:16:08 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4nE-0000000EMVq-2FbT
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 11:16:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A76BAC0133E
	for <linux-mtd@lists.infradead.org>; Thu,  3 Dec 2026 11:16:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 180D6604ED;
	Thu,  3 Dec 2026 11:16:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2056811EA04BD;
	Thu, 03 Dec 2026 12:15:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796296561; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Fe5Tml8OLHYzZTSZlVItwAKvXzLeef8yKgRTEhRhxoA=;
	b=m0kwu/AVCyYu3lvDNY56gfdXnRY2IaFRagfzH+GjuIhEW0eL+ZYaiuu/i8VpDvKpchH+5+
	mQzuqYxqJIad9bZuopoDWj+eBA79oecc9kXXk6l990M1i7KfInxmaFIo6g3cBXXwg8eHjj
	ag0qSlQdiAXFycyPzwKtDy5lDUUtLQdY1deZryL5IHqNe72F12/kik3/DOxsCAqNagrUGD
	2/rMoujwod/YgQjLHMt+5KRs0jcR0cwdbXMrFl0evKHvHpM7Paw7PX/9XRf3gDLcONV2TN
	CADXqC+v+er/78ZGgjcuTz4yiTUjs+H1v+OFOiwiw+vQArgDLTQrN513Xsd+oQ==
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
Subject: [PATCH] mtd: spi-nor: Ignore octal PP bits on < JESD216F
Date: Thu,  3 Dec 2026 12:15:45 +0100
Message-ID: <20261203111545.55678-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_031604_887754_1DAC43F8 
X-CRM114-Status: GOOD (  12.92  )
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

Octal page program support was added in JESD216F. Before that, the bits
were marked as reserved. Some chips like the Winbond W25Q256JW have some
of these bits set, which caused octal PP support to be incorrectly
detected.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

This replaces my other patch sent recently:
"[PATCH] mtd: spi-nor: winbond: Drop octal PP support for W25Q256JW"
---
 drivers/mtd/spi-nor/sfdp.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee1b2..a7b3fdb8f24e 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1065,12 +1065,15 @@ static int spi_nor_parse_smpt(struct spi_nor *nor,
 /**
  * spi_nor_parse_4bait() - parse the 4-Byte Address Instruction Table
  * @nor:		pointer to a 'struct spi_nor'.
+ * @bfpt_header:	pointer to the 'struct sfdp_parameter_header' describing
+ *			the Basic Flash Parameter Table length and version.
  * @param_header:	pointer to the 'struct sfdp_parameter_header' describing
  *			the 4-Byte Address Instruction Table length and version.
  *
  * Return: 0 on success, -errno otherwise.
  */
 static int spi_nor_parse_4bait(struct spi_nor *nor,
+			       const struct sfdp_parameter_header *bfpt_header,
 			       const struct sfdp_parameter_header *param_header)
 {
 	static const struct sfdp_4bait reads[] = {
@@ -1162,6 +1165,12 @@ static int spi_nor_parse_4bait(struct spi_nor *nor,
 			pp_hwcaps |= program->hwcaps;
 	}
 
+	/* The octal page program bits are reserved before JESD216F. */
+	if (bfpt_header->minor < SFDP_JESD216F_MINOR) {
+		discard_hwcaps |= SNOR_HWCAPS_PP_OCTAL;
+		pp_hwcaps &= ~SNOR_HWCAPS_PP_OCTAL;
+	}
+
 	/*
 	 * Compute the subset of Sector Erase commands for which the 4-byte
 	 * version is supported.
@@ -1683,7 +1692,7 @@ int spi_nor_parse_sfdp(struct spi_nor *nor)
 			break;
 
 		case SFDP_4BAIT_ID:
-			err = spi_nor_parse_4bait(nor, param_header);
+			err = spi_nor_parse_4bait(nor, bfpt_header, param_header);
 			break;
 
 		case SFDP_PROFILE1_ID:
-- 
2.47.3


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
