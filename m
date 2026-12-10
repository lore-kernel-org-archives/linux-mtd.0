Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D434606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ibMSk04w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YsJHXxXv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KTFfFXHADDK2iPdj7Rb+5JGFCvO4qB8flH7+1+J+EKA=; b=ibMSk04wKdX8TxdFWiwUWygUGL
	PGk7LQQSOCTrdc3BRwz6PdFRyVWWkF/UfiwPXdsmGEDC2yOqURKb/jIBrI4+G/cbDNVdUMmN+IzNW
	PnEZ9DRC2xz2fw4pKoCGy+KwJbXMN52lb6Wuw+sHLpkh50NhWxQBDNX4AXpkFAk0jspjYuxArsa1y
	1+0RLHQoNyExoqsuMn5x3AV12NbLY96x0c+/bSArR4Xs2I6s7h4U0Hlpz3Fx7LbTT2QPK+xwG/J4F
	fSjUBy0OA+IW2N96BpncQLGW066zPzkMTS4puh10xIbk3A7lICchAYFH4b5txRc2qFYktirzSp+OT
	lqDLXSyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbIu-0000000EXvA-0LYh;
	Thu, 10 Dec 2026 10:23:12 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbIr-0000000EXuI-2xMt
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:23:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 72AA3C08CB7;
	Thu, 10 Dec 2026 10:23:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFFAF604ED;
	Thu, 10 Dec 2026 10:23:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2259A11ED156D;
	Thu, 10 Dec 2026 11:22:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898184; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=WcXpPWtpqV3CuqxQ4zugLjQN+Yl8XoeKAPNvR2gMTsg=;
	b=YsJHXxXvsNR1FuQl1TEcLIY03Er3jFww3eEwZy2dS0JhaiKlBQ1gQoRh5XAYsUL9EIK+Kg
	sFve5jiNQVlpqzkswhuuMxrkPrAJho7kJVo6EQ+DZ2k/Nqivz/r6+7BsprVb4igCRrr2g3
	n2cVSxqPlFW5IsFvSFXz4sW/Cs2eNQytQEp+LQJlU+kUFGAacTa5T3T5BzBbBHmX3ySuRP
	9YrUqZ61X4haPLOpfjxYklCovQAfv7xFCVnNjppSguNgYaaEfe7Zi4NZjHkiJs6FAN9ikr
	4dLIyX2zyKYQ8gv6uK4eKYCjBiB87ReIeIX3nMm4l2z3ZUCtYdJgYvFRVO/3Lw==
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
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Cheng Ming Lin <linchengming884@gmail.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
Date: Thu, 10 Dec 2026 11:22:50 +0100
Message-ID: <20261210102250.53510-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_022309_889163_B9C44475 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Octal page program support was added in JESD216C. Before that, the bits
were marked as reserved. Some chips like the Winbond W25Q256JW have some
of these bits set, which caused octal PP support to be incorrectly
detected.

Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v3:
- The octal PP bits appeared in JESD216C and not JESD216F.

v2:
- Skip these bits when parsing the 4BAIT.
- Check the top-level SFDP header version rather than the BFPT header
- Added Fixes: tag
---
 drivers/mtd/spi-nor/sfdp.c | 8 ++++++++
 drivers/mtd/spi-nor/sfdp.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee1b2..39b0c530ad4c 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1103,6 +1103,7 @@ static int spi_nor_parse_4bait(struct spi_nor *nor,
 	struct spi_nor_pp_command *params_pp = params->page_programs;
 	struct spi_nor_erase_map *map = &params->erase_map;
 	struct spi_nor_erase_type *erase_type = map->erase_type;
+	struct sfdp_header *sfdp_header = spi_nor_sfdp_get_header(nor);
 	u32 *dwords;
 	size_t len;
 	u32 addr, discard_hwcaps, read_hwcaps, pp_hwcaps, erase_mask;
@@ -1156,7 +1157,14 @@ static int spi_nor_parse_4bait(struct spi_nor *nor,
 		 * SFDP table that indicates support for Page Program Commands.
 		 * Bypass the params->hwcaps.mask and consider 4BAIT the biggest
 		 * authority for specifying Page Program support.
+		 *
+		 * The octal page program bits are reserved before JESD216C,
+		 * so skip them entirely.
 		 */
+		if ((program->hwcaps & (SNOR_HWCAPS_PP_1_1_8 | SNOR_HWCAPS_PP_1_8_8)) &&
+		    sfdp_header->minor < SFDP_JESD216C_MINOR)
+			continue;
+
 		discard_hwcaps |= program->hwcaps;
 		if (dwords[SFDP_DWORD(1)] & program->supported_bit)
 			pp_hwcaps |= program->hwcaps;
diff --git a/drivers/mtd/spi-nor/sfdp.h b/drivers/mtd/spi-nor/sfdp.h
index 1e49ed548a7e..a6f35d80a4a2 100644
--- a/drivers/mtd/spi-nor/sfdp.h
+++ b/drivers/mtd/spi-nor/sfdp.h
@@ -12,6 +12,7 @@
 #define SFDP_JESD216_MINOR	0
 #define SFDP_JESD216A_MINOR	5
 #define SFDP_JESD216B_MINOR	6
+#define SFDP_JESD216C_MINOR	7
 #define SFDP_JESD216F_MINOR	10
 
 /* SFDP DWORDS are indexed from 1 but C arrays are indexed from 0. */
-- 
2.47.3


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
