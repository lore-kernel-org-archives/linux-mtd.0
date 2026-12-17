Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78F1606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 02:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gRy72hCJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGB7Dj7a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DuemaXisS53ML8nSdqVAR5Z+olqg+S+R2wLToOliN5A=; b=gRy72hCJ2s6aWJKJOVPyZ0mxtR
	rGkhmw8cr/xLSLPpxIAyhIqt56S82SdIodv01wuHTfwRLBt5mssxrSH12iwSyTBfUWGhlkbRYZuML
	pPcT4q8bE3CLsFPGbuOB3VNV2H6pB3De8XtbhYMEav6So8IBMos1dqt8h3Hv+PzlP4rV6ON1ZglOh
	8BRaRVn5KYd4uENCiHco0e7nT7qMmIA/wLQSU5FjZg9IXNxZrmM5wevZwiVfFrsnH/rbYtNu/uYCo
	eH7s6mG9dEI4K/FyFoxmev/lMDumX9XmUEbmHVMg8DnYfOMF5b+VGLf6VOSIawRXX6YRntaHT1VQL
	h9vREDcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe19Z-0000000FYGU-2fwz;
	Thu, 17 Dec 2026 02:23:33 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe19W-0000000FYFW-1vZw
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 02:23:32 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f47a869962so984215ad.3
        for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 18:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474209; x=1798079009; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MgAHLreJ3Wvyhk5ZzTa+dUzIUdM+t5TEUfzE0kQ5qXw=;
        b=rGB7Dj7aoAfxyKLnzKrzS+85mkbUBGM5t2ks+A+0ahnBsO4spSjumtrVbgsW5mkf3g
         kdg0Eg0Kw1PcUm/ocIaSFcijNJvbcH3m+AvRT+72JVHPsAjEayb6FzHB/u3VSzspO+Oi
         Pk2uQlVHnd+1jEAxCdoH7AL1djsIJuOjdFpgeQePvtSwxRjxY4WYJd+cIbCdDxG/87zY
         c1CH4Cyz8OflGJgg6Km7f86ipV/mz4Vegw6d/A1Y2sUdp0hz+y6wvLXx6bYbHmoLtn9H
         Cg8djMf6TI8tq3y+vk6nYEJEJjuN7pHMQJIE/ShexPCahUilIwxqMTXG4V+mkR9LIdap
         wvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474209; x=1798079009;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MgAHLreJ3Wvyhk5ZzTa+dUzIUdM+t5TEUfzE0kQ5qXw=;
        b=fRca8hDq6ZVV5TuuZt5iPFIfEZQbzmLOKHj5dvnAYR1Pi8pEaXEtnd4B9CQIFLj0fD
         CK7eiReMvJeijoAHm+1phrxOfuUXbq46VOC9r6+f5sbp0wl5NUhzlqi3+IdbQskbcvpq
         dX/Fg99NCrAj0u/Kh6SyAas2eoZVZ67aKf6C+QO3RTgi6E+fcXyR1hayRb45Y+S+adcN
         M28mYIe6R8og6hpIq8Zl+ugcoziok1EQOKYrcE9/xiWvdpnsNPJ7hfm/+w93EInYI3N0
         FEQsi7/Rylga9oNultqgry+lccYAvcB2JrrPZSPVm6loXJCtrLFs/NS7WTOLQNDljHP+
         /tCg==
X-Gm-Message-State: AB4q+uFcOGe7atssT9rIruOQBp0AR4QhBZU/BfAp5HrNvHvipD8vzaNj
	MPXm12qOiG0bVdWMesejGJe9r5HOA2JopoWVGELvcUfTM8vzfO2lPX2V
X-Gm-Gg: AZFdTZfu1yb8t8tl1g2fDnhjqRJT6617gk87sDKw+dnrbpk84xCpMscdx8eK+sEHeND
	/MnOycRrcDD1HcJ0IuLJ5aOi2Qq86SoSQwGWRgOW1bwxPiXlmM8RltALva4dY3kWq90Wbzk7sas
	35VovqVNz2MxznZrpk9IpG5T93Wj//7SU86gTOZjkezKHBVuV1aDJMZ4CDb1EonUYvncFvVb4aG
	KEEtN4cSD7a4crYlW7qs6+gbvvDmqZGufXIxQagBAX2Jye7N33fGTmQgGvwZpVdAP0zK55n3FeS
	/cXX6znoMHIP9CH0orzUoj1DNzqBgDhhhpu95dl5B50hqxd8Y5d/z4P+aS39INKuThTiccNnuUQ
	CN9ku6nmVCHALcUgYV0TGj5HjU+DusZYThKA4LIBfxHzYi8n0e4ZOj1uYietFZXSbqxi6CQKrM/
	GwKmEe4SxTZT2Ht4qKt1xf6cXGKNvW63tHkGIETjS3bbpiglHeu8Evzbu708Ah1C4zke+LJPvnJ
	c7QdqlgIbninB5QZ/RLq8vK/dU2HgyKgYKcV5EZTVj58AQo3sKEP0RkFjJnHLneeOAuX06H3878
	gf2D42QDw8w7JYkk6Sz5NPC0g9xC7/WH+M6K2HILrQMU471UkJaMuac=
X-Received: by 2002:a17:902:f789:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f5488df80emr4184135ad.6.1797474209451;
        Wed, 16 Dec 2026 18:23:29 -0800 (PST)
Received: from gigadevice ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm61132095ad.9.2026.12.16.18.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:23:29 -0800 (PST)
Date: Thu, 17 Dec 2026 10:23:23 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org,
	Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
Subject: [PATCH v2 4/4] mtd: spinand: gigadevice: place GD5F1GM9 entries
 before GD5F1GM7
Message-ID: <ayNHm+CRl9BZtAYa@gigadevice>
References: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_182330_503770_FD61CC17 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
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

GD5F1GM7 uses a 1-byte device ID (0x91 / 0x81), whereas GD5F1GM9 uses a
2-byte device ID sharing the same first byte (0x91 0x01 / 0x81 0x01).
Because spinand_match_and_init() matches table entries in order using
each entry's devid length, GD5F1GM7 shadowed GD5F1GM9 and prevented
continuous read from being enabled.

Move GD5F1GM9UExxG and GD5F1GM9RExxG before GD5F1GM7UExxG so the longer
2-byte IDs are matched first, and add a comment noting why the ordering
matters.

Fixes: fdfb040d0bc5 ("mtd: spinand: gigadevice: Add support for GD5F1GM9 chips")
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/nand/spi/gigadevice.c | 49 ++++++++++++++++---------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/drivers/mtd/nand/spi/gigadevice.c b/drivers/mtd/nand/spi/gigadevice.c
index c38b08b31c3a..fe2f3be21fd2 100644
--- a/drivers/mtd/nand/spi/gigadevice.c
+++ b/drivers/mtd/nand/spi/gigadevice.c
@@ -568,6 +568,31 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgq5xexxg_ecc_get_status)),
+	/* Keep 2-byte devid GD5F1GM9 entries before 1-byte devid GD5F1GM7 */
+	SPINAND_INFO("GD5F1GM9UExxG",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(8, 512),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
+				     gd5fxgm9_ecc_get_status),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
+	SPINAND_INFO("GD5F1GM9RExxG",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
+		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
+		     NAND_ECCREQ(8, 512),
+		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
+							&write_cache_variants,
+							&update_cache_variants,
+							&cont_read_cache_variants_gm9),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
+				     gd5fxgm9_ecc_get_status),
+		     SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 	SPINAND_INFO("GD5F1GM7UExxG",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91),
 		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
@@ -668,30 +693,6 @@ static const struct spinand_info gigadevice_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
 				     gd5fxgq4uexxg_ecc_get_status)),
-	SPINAND_INFO("GD5F1GM9UExxG",
-		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x91, 0x01),
-		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
-		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
-							&write_cache_variants,
-							&update_cache_variants,
-							&cont_read_cache_variants_gm9),
-		     SPINAND_HAS_QE_BIT,
-		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
-				     gd5fxgm9_ecc_get_status),
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
-	SPINAND_INFO("GD5F1GM9RExxG",
-		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x81, 0x01),
-		     NAND_MEMORG(1, 2048, 128, 64, 1024, 20, 1, 1, 1),
-		     NAND_ECCREQ(8, 512),
-		     SPINAND_INFO_OP_VARIANTS_WITH_CONT(&read_cache_variants_1gq5,
-							&write_cache_variants,
-							&update_cache_variants,
-							&cont_read_cache_variants_gm9),
-		     SPINAND_HAS_QE_BIT,
-		     SPINAND_ECCINFO(&gd5fxgqx_variant2_ooblayout,
-				     gd5fxgm9_ecc_get_status),
-			SPINAND_CONT_READ(gd5fxgm9_set_continuous_read)),
 };
 
 static int gd5fxgm9_spinand_init(struct spinand_device *spinand)
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
