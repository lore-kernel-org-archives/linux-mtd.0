Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963DB606A6AF
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3BxMeZQQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6hLffoG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wNNgbw6MRfv1tWeJUzdXD3wfDFUqda30i06jHXeaEvE=; b=3BxMeZQQm/ZQYJ+VTRBxRrwrkP
	W5RyArbYo4iAHYVcP1EWEcR6YOw2WCSAGbRIidNDEAOuLHMSDA0Bp3DJVG2b6I3AxSb/D08ds0Lzy
	UCGoLNU/U1QJwQh9tTcaVK30Hx69zLs6CbeaYzTsqQeropypyb1j+s6SsNnSUChfBdMERf+/it4cT
	pR737X3xR16eYhGpsiaRgmZtjUxJlk2tkaPjQ3j34zcFKS5BOaCqpcJxZmdzxbyc7MqA3IY5AWrQ4
	WOYx/qtI5L2DMZDsLmjxJjRNJFbL3Pg80j7dM2Yzo5CLpdjZ6bjCZrKT7QYddB3u26UqLNVH0heh7
	E+2DuCGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8S-0000000Cl45-1GF1;
	Wed, 02 Dec 2026 20:41:04 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8O-0000000Ckyt-3bdk
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:41:02 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12933678f8f.2
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244059; x=1796848859; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
        b=L6hLffoGig70GQKbyLIsqjn/EuOUTz7A4mHsKSHU1rN+3M0so9CqzxpkNwepFlc+gq
         N/a7Kus/FPi5JAg+F+2DSXtDnwOr46nLDqm4QH1MX8tBWTUeBcDeoEysyPIdw87SdUCM
         NwvX/gqbnsrBeqy1BMZqJFLS2HabQpLsjt5izILb/DGzj5a5B3fCFVBjt1j52qjuGJXp
         D9CUv73S8CD98W4sg6Rnszd0cd1cgYTYr3jOZSiAVU+pCEBHQXOGPrZJlVVUGL4Ml+73
         kQkoMu9LWUDSGc2HzSa2XWRRZRaBXN5gK3eb0P6suifwRgJB8X8kbCTWU1RiqYSHJ+In
         vBnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244059; x=1796848859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbezUSpmJ7fghHIF9sXjUjR+RKHeveRDsWs+9oqIqXk=;
        b=WQWAvoEi1Mw50HYSxsysz2ShtyFIER4BBZgm0siGeZiSmhXsQEvS+n9Mf2Yq+u3xQ5
         Av8KdqJaSHMKAbb9rRJjmigtgbZPqKD7lKsQSn65ADhvIeWyIozVLjG057W7njLBIWpw
         JoWtyHPohjgXgipYNhb6wdwIMYTM67evmfhVVQldSyzXboH6LZvpxa5lflN//kK/9cVY
         sVaEr9Oo0m6AKkhSQVOLiTlR6rrL1XmdN2B0Tb+tRQDoXjMztuYy9WnqvC2+q2ddQWkW
         vlg+ZxEvW2SoH6PYFjklLK2E4ZWYAlsad3rTMxeutiXJVck5/CwytAgMC1mboib2cHhj
         myQQ==
X-Forwarded-Encrypted: i=1; AL+hErFH+x+yyXnPKQptMJgXd4G/dGkd5GNAtVpX1XBzMEfD1JQGnLbS+TO+73DARWNkJZq71lGMP2Ec6Go=@lists.infradead.org
X-Gm-Message-State: APuU4Z9rSDtguZHm2PE2dSxLIm5yiJZnRZTIVzQ28xPCWm6K6NUDDNsV
	HdlhVS89gWmHkA7XFotV1hpJFe9JyN8LoYKMST/L3Y2lXKcJpS1ZL/Rg
X-Gm-Gg: AZFdTZdsKpIFh820x1VoLuWWckZNtSrryUD+XDGfT6sek49d6W8TcGHIhtKCwlNoBdL
	2LQo8C93b8307cLOO41WZiulh63OV/DkkB1sUbLvfYor1o/oiUc3HbxNGtgq6oKB3s//A28V+id
	LtZbPn8GBAUo0XwUb+huGkh7cpnIxg3Q+ivfEf+R/6wN5dETX2Xli/1t3TLtmR9OUQG87/zXSzk
	qo3usGQkyeeUpKHA+tQjD0zyjWcSiXDjOUdqTuv/NxShazlQzeARa2mVVFguPkuupbNXOx+Tbn3
	UNNM5Cgm8p8ACla9g+Eg8q1YJGhksyxcWkhAIiTsFJFRUmY0loPWkzJMA93/g5LChAsLGK3s+Og
	dKI67xtlsaJY+8AkhYu0FiBC5iUrOpVg/c5bwNwj9RUE/RlGK/qgwV/3dXgL04hQIQOxF2QghDZ
	krpFtos2uj8nkpV0lZ6e0HLwJ1FKeLaRG/4+zAZ4gNbx1ZmADXb3tJVuRte76bze04JLhf5OTUo
	55STUcEGdKbY9vcddTRFegLTJ2t+BMCurPxHJkMG37ClJdMT7kuCkP5ZbTzQTuOGgFmQ1V4ruTR
	CffCSujmVAiW+GMcUp6oe9p+swbVMyx+XU6sepEe+GELLR8uOSKvBQ6qTes=
X-Received: by 2002:a05:600d:82c5:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bb88822642mr942740305e9.31.1796244058926;
        Wed, 02 Dec 2026 12:40:58 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:58 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:40 +0100
Subject: [PATCH v2 5/7] spi: spi-qpic-snand: use the common
 qcom_nandc_set_read_loc_first() function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-qpic-snand-use-common-functions-v2-5-5dab26aeb815@gmail.com>
References: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
In-Reply-To: <20261202-qpic-snand-use-common-functions-v2-0-5dab26aeb815@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Md Sadre Alam <md.alam@oss.qualcomm.com>, 
 Sricharan Ramabadhran <quic_srichara@quicinc.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 linux-spi@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_124100_935939_1DDAB56B 
X-CRM114-Status: GOOD (  11.90  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The common function from the 'qpic_common' module provides the same
functionality as the locally implemented counterpart.

Use the common function and remove the local one in order to reduce
code duplication.

No functional changes intended.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 27 ++++-----------------------
 1 file changed, 4 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index e9c1acc328eff..67e8062107a51 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -122,27 +122,6 @@ struct qpic_spi_nand {
 	bool quad_mode;
 };
 
-static void qcom_spi_set_read_loc_first(struct qcom_nand_controller *snandc,
-					int reg, int cw_offset, int read_size,
-					int is_last_read_loc)
-{
-	__le32 locreg_val;
-	u32 val = FIELD_PREP(READ_LOCATION_OFFSET_MASK, cw_offset) |
-		  FIELD_PREP(READ_LOCATION_SIZE_MASK, read_size) |
-		  FIELD_PREP(READ_LOCATION_LAST_MASK, is_last_read_loc);
-
-	locreg_val = cpu_to_le32(val);
-
-	if (reg == NAND_READ_LOCATION_0)
-		snandc->regs->read_location0 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_1)
-		snandc->regs->read_location1 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_2)
-		snandc->regs->read_location2 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_3)
-		snandc->regs->read_location3 = locreg_val;
-}
-
 static void qcom_spi_set_read_loc_last(struct qcom_nand_controller *snandc,
 				       int reg, int cw_offset, int read_size,
 				       int is_last_read_loc)
@@ -514,8 +493,10 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 		return qcom_spi_set_read_loc_last(snandc, reg_base, cw_offset,
 						  read_size, is_last_read_loc);
 	else
-		return qcom_spi_set_read_loc_first(snandc, reg_base, cw_offset,
-						   read_size, is_last_read_loc);
+		return qcom_nandc_set_read_loc_first(snandc, reg_base,
+						     cw_offset,
+						     read_size,
+						     is_last_read_loc);
 }
 
 static void

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
