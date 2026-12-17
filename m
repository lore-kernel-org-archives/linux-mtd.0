Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F089D606A320
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 02:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YT0uRES6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLhrlYjf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IEkQeUX8Yxr486PzjIF/YITPAoONHThP9t9Rh8e46rs=; b=YT0uRES6VbeWFyb79NcY75tToU
	LbWkvVaslZczc9wobbk5g2UD5BaZxmJefh63/7cjHcQ6cMg0F7vpNqAVd89gKyxDERZovmgB05M0V
	KDScC6jgC19+RIeiHrjR+Bc4h3psilcuGsNDm3v7c1m9EArriEu/03c1iwsVTwAvRTcmyEDWrWvO0
	j5alkDnPDD7mmCzHRQvwbE5GAaaqTxlJVHNgr69LgX9po5tR4Vq1av1zPQxLPkYBUHaZvfyh+uOf/
	ithY8qKg1JjufLl0PY+irNusXlemJJSMBgTRpVWJ8wx6vhkfh/xTPMdRAzeElbBOqae4+Z6X4+bUm
	jDdnVIwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe13a-0000000FXf1-2xIC;
	Thu, 17 Dec 2026 02:17:22 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe13Y-0000000FXeT-13iz
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 02:17:21 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso91786a91.2
        for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 18:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473839; x=1798078639; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=iLhrlYjfHcXN1Lx1TXuiFSY1vZbI8sBy33PcmzyVC9xcZ4ZgDxrGnhBNjXDBCNGoNe
         I9MPFG7GFqq+rssJJweEv2oenlu9VmilSQys3mnzcN9yvGNMpR7lqjSX6oKlDske066a
         u6pSUzzhd+5izf0IhugYVXvvrJaM7p1D3+EeACZWQTXJzzTRnfpuqWE4eyoGZiAA7y5m
         lhwk0LXuIgSNCApxmhoOjYM6rVd9Z6jAiFyPToiQ6rq8yGMSu9k9kT6gm6lfRnQ/cV3n
         GcPZEXQ3pxBRmil68QJMIFFoAHtegP8lRpOsadfZNNEnfmQFKZ5jpC8ekFi3GiJ/ZEgq
         aNtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473839; x=1798078639;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WA2SFcDDWF9PKpqHyHDGOXCUhFfdVx8omt+C3n5U/I8=;
        b=udNfDdDMQx+d2DsdIqg9TTVjBq+ff7iq8CDaWeypnJGRunBd5Z2wnygwHrY47pYkvZ
         /wpLjdrP4IpyNs+pVW8rsGi7TgrYzP4aUCb7WwEXNwHI31c6FAxGpKZixPS6+3e2Cvkw
         idVtqWqWNrsYwa9K+ewIT/YGtAjznOpfKaTmbcMZ6i2QabOF6Gg4jUvU7J0XQ66/vhs+
         23/c8E4Off952XSfy+AAN3F5yh+R0rvrhSj1Q1MNft1MBaAmjyxp6dKgmmLxGxpBnZrf
         Kfo8X6MVGcOmX25WqePsiQrrxemIE0fmhxkLWDVOiEMJvyh5P1O6Zq8hpo6rckDVwhm6
         Q5UQ==
X-Gm-Message-State: AB4q+uHg8eDHUoXxYk851ynqZtmdNlFBXGbDUxFIPYMJOM8pISVc/RLj
	l4aIaF8CM/6K7vq3qP2tmqlhYuk09qlN7JAyLIsAQv0JEupz1mXiZRht
X-Gm-Gg: AZFdTZfbXe/WR9eIeI519RIZ1DhbzHs1IzOtNdF2jXHQfnpEXbAYLRSg5dm21enwHOV
	Gy/HkCqpk/n1dZxB0ivGJoljcHHX7aq2f4Df+XFBR6AYl1XBwZ12eGshyep7xern/C/ng30Ukx4
	jOORshx2dRNxihTxYzHbCXKNyy7+sdGfEGBl1rLcO7bVwJOuHoAZBJ1P6TEJhTT+86k7jee6mwr
	KpvWEQNsoSPP4Tf7Tm5YVWZ1yd/BP5ayk6r054SdWdAsP+ZTwHDQ+PAfEF4CdnUSdMQ+YRXHIt4
	CF/vhDgX9oi9nURaan8QommfUsBOCJD7FvdUaO1lR1d3Yvbx0tuWE9DPGZyPrgTt5qYh+asu5cq
	dmRlMM+f84wTwPx++WjzU+rivMJ2mHt2JPuHg00scUm8yVTgb6lxxecnIZ8x8uJHhnaddVr53X/
	TX6SktbSBQD4ssJVPionhlICDO8zAjWbgjiUnd3o4BF5PfSDSwBoBfQiHG5bxXBicHiE498Q88U
	2Pu4f32Fsp+YbYz1Ng/SM+gCkKECWP9oiYMQ1Ax6IF1ytvynTq69fPTVL8y6QaMW0bk7fdN7KWN
	bt1IEaTldMYSIIEc4QGAPihGIqJaU5xT76L43Dt/BLkBrpNVpxxZQMM=
X-Received: by 2002:a17:90b:39ab:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b970238f93mr152163a91.31.1797473839268;
        Wed, 16 Dec 2026 18:17:19 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm4215032a91.4.2026.12.16.18.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:17:18 -0800 (PST)
Date: Thu, 17 Dec 2026 10:17:14 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 1/4] mtd: spinand: gigadevice: fix GD5F1GM9 ECC status
 handling
Message-ID: <ayNGKnRGmC2vAy2T@gigadevice>
References: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_181720_320770_7FFCE0E7 
X-CRM114-Status: GOOD (  16.72  )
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
