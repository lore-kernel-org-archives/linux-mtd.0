Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8435606A334
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 00:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2Jal3zH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhoL68ax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kR8RnVKo6SJ8z0zn9LQ8wYg4g/bIfinS5A4zKdFOBdI=; b=u2Jal3zHh8y45DRFXjAAdoFu9O
	DObFQd6MPfuU/lyEFGADznoIlZaZowYoIAFk8fr1ru5sbNSqLM3KKRsXpGSOnvXjTcyKrfePL3gZe
	kcIQrUqCsbLU5WA1nWw0EXMd4dsk5fmHHVOUorKzX/MI+xEPvW40Em5hCmnAuRhJbm9Eq3odTwdir
	eFobdmOJbWn8kYEnys6M7FXHyvlyPI9wYuLAcdDJAXmsv6bGPsBUZSi0NBFTUoWw+cSM68v3vRvsQ
	/TLQz7+1Mji4gO4Ne0ggo2Uz7OCZuBy+fUnB9bEluq7P2EBphsz1L7BRFbQbti2j3/Eglwnrsn0Rk
	cdElAKyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodc-0000000GwN7-06qW;
	Fri, 11 Dec 2026 00:37:28 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbodI-0000000GwJX-0hth
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 00:37:09 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f046b0adc0so589105ad.1
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 16:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949427; x=1797554227; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dK6ZZLw9oKCoDbF6aPCy3o7bYVbcknaJWPraVl5xagM=;
        b=qhoL68axyOT4gldQDeBr9iJHb/buF/czz6+3ewDI1K+i3ifWmFGHU1KXVN7cDFoexm
         0tGWHYLiVQEnPNyA2nca0VcK5zhCOKl9f6IV1DQl8moKZPtbzeeyZOBi3ZF8YU0AP+co
         aE9zOcKw+NG4GlvsOuoevAORGK/zaz9OylN0gTOiEhdDHPIBVz0Q3HcuX6+T9Nvf7znF
         SdKyEuZ5CqE9hzyjunwRUcwWijvur/BGYqF26tAZYC0TcFLIZAE4wpNPDCbKEg1qrN/D
         u2iWIQG4gz+RGdh6KSiEfkPVK17kzUTIADNa8FvA4Sc4pcyjaRHAGzNXSoj1GqA4oML1
         znOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949427; x=1797554227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dK6ZZLw9oKCoDbF6aPCy3o7bYVbcknaJWPraVl5xagM=;
        b=NeZxNKbKjhbyjx3FmWmdtEeJ1cZWvPqGaAoWUeq52uvu99lRNFzNTXIZmZNJOun6YN
         N8t5keoCe8NDx57C1+KD/e8X/UJfCKOzqGki0Fo1XkuMxtQQ/svQKJ0hrzbrKzx0aw50
         AEIUC4DEN0h1OStdjqYxwN112CYDDFMcEi37hrPEgeEmCfq5XgssmobfuQyx8CHTldLr
         5rJLveINVAHjOYAGja9yXtOspxaDfAs12PereR+C7GlCPgeyN+thPwxL3xbgsdg8i/Gg
         MScPA0d5VNV7KaXYy8ekYxoowW38GNkSp1xrKNB/7kiuiofRfuE3L99cA/YAZCCxORiH
         sk1A==
X-Forwarded-Encrypted: i=1; AL+hErHSBpkmmHBXZoJLf64VquADSBgyqAKyOzN2ykKftOXxZ4nZh0miIe7+kpw/tp1zf+gN6zy6/4FaMfc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEJ2ViY4sPAw/PSrMAuhi5XgfJksD5fP5t02BZeu87fBzYL3Gb2
	uYzQnfcUNyRqOO6MKk5zNXbbplPu4irgRxifVBgV3YV3Jy8xMENJeTou
X-Gm-Gg: AZFdTZfBUYiCtuT56GIBpc+mYYL6lUF4uCDkxoCQ6sK+kA5ubJk+cyEPFZezuRgZKJ9
	oDC/P0luTKyZ5NnNr2A3GXIO0UYPgZX8TJpGvW+fq4QSl8PhArtGJmtO5FuzEeLx0mfT5im5Jca
	8euEqCFw2rGoIb+s7P25kfTVqKo/NiPvVsleG27g7a6LwwB1DolXhRC4desXPC6/PXH416NgGtw
	wJNmBpShHj9nMLAC9ARz3by3oJ+ljAqlWop05nzHoR39+SETmKYQxy7DzrqyDQlkA+xwVncw6va
	3nxBJM3c/HHZhaHJ0OUy12z1lZmI3jnnA4rMw6XkhWsb+DmSEZWeJR8WmBIB9v6RIQs4RX8I3Ue
	C7z5fRzecVy6AZAjnoogIL0vxhYGBsKM7RH+CP+XNdjcDgJnx5gZ6O5WZ2Yy8DGU0Z6Y9uZY6h9
	2178I3wPNeGmdVnbEsLAWiymCnDl3Pelih8+tOZqHuWo6fp1bPZQgpAlyV6m0DtlOuTQHkBP8vq
	DBVztfJURnCY7mdDUCxVx71NeNFLLh8WdC95FWPSwiNswhfVCMN3DaB8UQ79/00SyiO+je2C05M
	P+72ze0ZHJvSXWEfMZQX+ZlpSeIs/TEB5680QOq27xJQGbb55614bvc6/GhqsYCqB9lwNg==
X-Received: by 2002:a17:90b:2e46:b0:3a5:c08:4c41 with SMTP id 98e67ed59e1d1-3b8ba85dc07mr615370a91.50.1796949427242;
        Thu, 10 Dec 2026 16:37:07 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:37:06 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH 3/3] mtd: spi-nor: erase by die only when the dice split the flash evenly
Date: Fri, 11 Dec 2026 08:36:19 +0800
Message-ID: <20261211003619.178630-4-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_163708_282415_7D207210 
X-CRM114-Status: GOOD (  18.79  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

spi_nor_erase() uses die erase when the request covers the whole flash,
or when addr and len are multiples of die_size, tested with the mask
die_size - 1. die_size is mtd->size / n_dice. The size comes from the
BFPT density and the die count from the SCCR multi-chip map or a vendor
fixup, and nothing checks that they give equal, power-of-two dice. When
they do not:

- the mask test accepts requests that are not die aligned. With three
  dice on a 128 MiB flash (die_size 0x2aaaaaa), a 64 KiB erase at 0
  passes and becomes an erase of the whole first die;
- spi_nor_erase_dice() subtracts die_size until len is zero, which does
  not happen when len is not a multiple of it, so it keeps issuing die
  erases past the end of the flash (in the test it stopped only because
  the fake controller refused further commands). spi_nor_erase_dice()
  takes len as size_t; on 32-bit builds the subtraction wraps and can
  reach zero: with one die and a 96 MiB density, a 32 MiB erase at 0
  issued 43 whole-chip erases and returned success on ARM32, while on
  x86_64 it ran until the controller refused.

Take the die path only when n_dice divides the size and, for a partial
request, die_size is a power of two. Otherwise fall back to sector
erase. A whole-chip request when n_dice does not divide the size then
uses sector erase too, which is slow, but it only happens with these
tables. All in-tree flash_info sizes are powers of two and the in-tree
vendor die counts divide them, so no supported part changes behaviour.

The problem was found with an AI coding assistant reviewing the SPI NOR
code.

Fixes: 9641423174d0 ("mtd: spi-nor: add erase die (chip) capability")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
 drivers/mtd/spi-nor/core.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index bc9c413df..3396eb014 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -12,6 +12,7 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/log2.h>
 #include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/mtd/mtd.h>
@@ -1713,7 +1714,7 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 	struct spi_nor *nor = mtd_to_spi_nor(mtd);
 	u8 n_dice = nor->params->n_dice;
 	bool multi_die_erase = false;
-	u32 addr, len, rem;
+	u32 addr, len, rem, dice_rem;
 	size_t die_size;
 	int ret;
 
@@ -1729,20 +1730,25 @@ static int spi_nor_erase(struct mtd_info *mtd, struct erase_info *instr)
 	addr = instr->addr;
 	len = instr->len;
 
-	if (n_dice) {
-		die_size = div_u64(mtd->size, n_dice);
-		if (!(len & (die_size - 1)) && !(addr & (die_size - 1)))
-			multi_die_erase = true;
-	} else {
-		die_size = mtd->size;
-	}
+	/*
+	 * Erasing by die needs the flash to split into n_dice equal parts, and
+	 * the alignment test needs a power-of-two die size. Neither is
+	 * guaranteed: the density and the die count may come from SFDP.
+	 */
+	die_size = mtd->size;
+	dice_rem = 0;
+	if (n_dice)
+		die_size = div_u64_rem(mtd->size, n_dice, &dice_rem);
+	if (!dice_rem && is_power_of_2(die_size) &&
+	    !(len & (die_size - 1)) && !(addr & (die_size - 1)))
+		multi_die_erase = true;
 
 	ret = spi_nor_prep_and_lock_pe(nor, instr->addr, instr->len);
 	if (ret)
 		return ret;
 
 	/* chip (die) erase? */
-	if (len == mtd->size || multi_die_erase) {
+	if ((len == mtd->size && !dice_rem) || multi_die_erase) {
 		ret = spi_nor_erase_dice(nor, addr, len, die_size);
 		if (ret)
 			goto erase_err;
-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
