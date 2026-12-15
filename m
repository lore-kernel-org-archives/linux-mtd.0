Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A7F606A321
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HmmhdyqX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSq5BG+v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IEkQeUX8Yxr486PzjIF/YITPAoONHThP9t9Rh8e46rs=; b=HmmhdyqXsUmJrrUH9Uub8YBrXB
	JV0pQy1m8h1GDXb6xeXP0Mtnx03OD3hyNQq/eCEud9/0rjYS2g3FdNAUNLrEQZqpKq8/qBWs/RwUM
	+ZXVJc0oXPAioOY+NAinsGSy5Mv+eXkTVrRmsQnIq3hJvRo/GR+kJtyw7DI6TQgmVF7m+fvZUtbcE
	Q/VgNfFm3TC+vFv9XvnEAfkni0JPLIGJLlnBu/jKEoW/OwWOOkQnm0uWCdDoGL04Ly1DEW1BYrksT
	wqLDZC6kkey2jF5Z3xyBJryQKm8Uq2bmN0DDOWgVRCtOZoIZVZonybVmVyh5kJa9IRPI66OjQV5NI
	TFuSxjAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO8F-00000009w6A-1QRM;
	Tue, 15 Dec 2026 08:43:35 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO8C-00000009w5S-2Mxu
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:43:33 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cded3aee68bso236335a12.0
        for <linux-mtd@lists.infradead.org>; Tue, 15 Dec 2026 00:43:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324212; x=1797929012; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=pSq5BG+vx+4kkge+ho0Ifiu31yrVALId2tnfJRqhPBFlF6K1GQd8VuBJUAN5B6g/D8
         brtt+vodlMF6r5JzaLPNeun/3rToz0f6R+4MC7wQThiJsA8Jv4iOLu+XMvwAQNyH1tLP
         kdRn46Ifc3P1eAlxnbWA844W7INAb0Bj2Vyu5eBFaFbe/9rEzl9p2Lpvu1IqemJCHomY
         GZGJj4mbpDDHDcaqgJa5OP/DqyZUOM29tSV8PK4jb1AluO96q5iULKLOBhbfe5sYaOAH
         8sXJZz+GoXHwCIGxQAE7lP7alCv6p2LCrwRB1jsQ0fH6F+67LcNmcNAfTToOArqV4Ufh
         pLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324212; x=1797929012;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=Ee7f1/QsuN9QbIv3RkhBO5DhLOi/GbXELqjUUyPi2WEqJb4Pld+gpH/efNJk4s+9BP
         ipVjslf1sWk9XhHax4nQz54EisrdidkT4wEE8OCmOwf7HHwWBMyjPo3zW+1lSk+YA9aF
         eGCIPQlp6S690+ZaoFZ0oxjczaeuuWKeSytCeuRHyuU3Xw7BsQ7dndrdbYiUlDkda5ab
         AZmPAN8UFLljCaKwDVcMEsmsCs8JilMiUbMaSgFx155LvIzLxEyTCV10adtqr99hdEh7
         Zlu9VymimSAlDnz+ratB2S7zJ5FoBJ4yxcOFQy235W/Rlb/b0vrCe4M2vOIBW5M7pMr3
         uuGA==
X-Gm-Message-State: AB4q+uGmTxPIPfuoEq0KEBefPZvE7lMUsoFAnxW6p3fZiWmwv/EMWA4B
	BJej5D4h3I4JCIPZad/Lf7eGP4Kqi4i0+zr/boEpOSnWbAjs2DyjGt8Y
X-Gm-Gg: AZFdTZeMagy4ZxCaoJ7rSVZE7jsWSw90jlR1/zX0J4S2aGFCyogwQHs8gXfeMqNO0OL
	2uloyEzCIV/J2jeMrbOOfhLcpg+WTT6XlhKh2hoiIJV2Qy9gG4kkYGAOhckoL/YbPEP8l7acejV
	0NfhbnkEV0ezNE/0cvfs/fqElAbepc4ih7t5E0ZI0xIBbPby4K4ZYEAXiqnhF0jfiYEcG/hR4/M
	Ro9xuN4DQ5egqnxJ+ELjK1mnaIH4FLyCIwIXpt+aH3Pjgxkx9y3SElGu3rLdh+TYjfynQI6XPOx
	N53ZTDEp1B5SuArt0+0W547ZV5XP2y7z4on9DOuTuPJYgOTRBO1mzU417J4iFQGAx5tMjXPE/2x
	KcAIv01BYvSq4Nu1HF5p7cQQ3MUiNdgMpekmQSp1zR61UTeeBvh6G2dz1u44GH6204M2eEJD2AF
	OSnsW6KFlUvQxCyVsCv/6dksb1k7m6J3pFGIAZK87ahkRb393fgf1XrsGMSDnt7Fz4b3D9z4MwD
	rBGfJp9gD7c+bnneNUK3hPQ2oftou0J0lJUkIu+9dGAMZx695sLRbP8T4IU2i4IIKTi8UqDoYaM
	Vl0ehYi7QW3ODeu7jf2d+TkzVsL4+p6XdA==
X-Received: by 2002:a17:90b:33c4:b0:3b3:fe38:d8d4 with SMTP id 98e67ed59e1d1-3b9319c79b3mr1291557a91.34.1797324211548;
        Tue, 15 Dec 2026 00:43:31 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5970afsm1282313b3a.44.2026.12.15.00.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:43:31 -0800 (PST)
Date: Tue, 15 Dec 2026 16:43:26 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH 1/3] mtd: spinand: gigadevice: fix GD5F1GM9 ECC status
 handling
Message-ID: <ayD9riw5oC2iPZoY@gigadevice>
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004332_612664_6743E049 
X-CRM114-Status: GOOD (  17.57  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GD5F1GM9, status register C0h only reflects the ECC status of the
last page read, while the upper nibble of command 7Ch reports the
accumulated maximum ECC status across all pages in a continuous read.
Filtering on C0h first silently misses errors on earlier pages when the
last page has no bitflips.

In addition, the 4-bit value returned by 7Ch is an encoded status
(ECCS1, ECCS0, ECCSE1, ECCSE0) rather than a raw bitflip count
(00xx=0, 0100=1..4, 0101..0111=5..7, 11xx=8, 10xx=uncorrectable).
Treating it as a raw count misreported uncorrectable errors as 8
corrected bitflips.

Always query 7Ch in continuous read mode and decode the 4-bit ECC
status code according to the datasheet.

Fixes: 49b925421704 ("mtd: spinand: gigadevice: Add continuous read support")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 54 ++++++++++++++++++++++++++-----
 1 file changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index 990f2d271d78..ed0243abac98 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -32,6 +32,12 @@
 #define GD_ECCSR_LAST_PAGE(eccsr)	FIELD_GET(GENMASK(3, 0), eccsr)
 #define GD_ECCSR_ACCUMULATED(eccsr)	FIELD_GET(GENMASK(7, 4), eccsr)
 
+#define GD_ECCSR_STATUS_MASK		GENMASK(3, 2)
+#define GD_ECCSR_NO_BITFLIPS		0
+#define GD_ECCSR_1_7_BITFLIPS		1
+#define GD_ECCSR_UNCOR_ERROR		2
+#define GD_ECCSR_8_BITFLIPS		3
+
 struct gigadevice_priv {
 	bool continuous_read;
 };
@@ -97,12 +103,48 @@ static int gd5fxgm9_get_eccsr(struct spinand_device *spinand, u8 *eccsr)
 	return 0;
 }
 
+static int gd5fxgm9_decode_eccsr(u8 eccsr)
+{
+	switch (FIELD_GET(GD_ECCSR_STATUS_MASK, eccsr)) {
+	case GD_ECCSR_NO_BITFLIPS:
+		return 0;
+
+	case GD_ECCSR_1_7_BITFLIPS:
+		/*
+		 * 4..7 bits are flipped (1..4 cannot be distinguished, so
+		 * 0100b reports the maximum of 4).
+		 */
+		return eccsr;
+
+	case GD_ECCSR_8_BITFLIPS:
+		return 8;
+
+	case GD_ECCSR_UNCOR_ERROR:
+		return -EBADMSG;
+
+	default:
+		return -EINVAL;
+	}
+}
+
 static int gd5fxgm9_ecc_get_status(struct spinand_device *spinand, u8 status)
 {
-	struct nand_device *nand = spinand_to_nand(spinand);
-	u8 eccsr;
+	struct gigadevice_priv *priv = spinand->priv;
 	int ret;
 
+	/*
+	 * In continuous read mode, status register C0h only reflects the last
+	 * page read. Always query 7Ch to get the accumulated max ECC status
+	 * across all pages read in the continuous transfer.
+	 */
+	if (priv->continuous_read) {
+		ret = gd5fxgm9_get_eccsr(spinand, spinand->scratchbuf);
+		if (ret)
+			return ret;
+
+		return gd5fxgm9_decode_eccsr(*spinand->scratchbuf);
+	}
+
 	switch (status & STATUS_ECC_MASK) {
 	case STATUS_ECC_NO_BITFLIPS:
 		return 0;
@@ -110,13 +152,9 @@ static int gd5fxgm9_ecc_get_status(struct spinand_device *spinand, u8 status)
 	case GD5FXGQ4XA_STATUS_ECC_1_7_BITFLIPS:
 		ret = gd5fxgm9_get_eccsr(spinand, spinand->scratchbuf);
 		if (ret)
-			return nanddev_get_ecc_conf(nand)->strength;
-
-		eccsr = *spinand->scratchbuf;
-		if (WARN_ON(!eccsr || eccsr > nanddev_get_ecc_conf(nand)->strength))
-			return nanddev_get_ecc_conf(nand)->strength;
+			return ret;
 
-		return eccsr;
+		return gd5fxgm9_decode_eccsr(*spinand->scratchbuf);
 
 	case GD5FXGQ4XA_STATUS_ECC_8_BITFLIPS:
 		return 8;
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
