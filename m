Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1201606A68A
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FotJScHc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia6uVAlY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QmR8GphrW6DtTcFns8ijTSqvVF8lp6i2e+uTwSZ86eQ=; b=FotJScHc89v57WXSFF3lmfqQ+G
	hXl0vZPUCm6iaNPZkX6YmzwXHM3lm/zR80T5x6eeDilVONs/zonR3lC4/WlCgHxO330ye9hbO5plC
	w3PrW2qYqiW+EpwJPw9FuxCLVVNmDsI7xMd0AaCjXhUyaUsLaBSSimgJERYuGRxPMGe+CWfd50sgY
	OjTnnC/fboWIvfv2lVXI6w6ET4BuGSgfqU2lU8PuDuh8lLub708TVO21+5dDsgSctNAcmiIYHBpE8
	rpeDh4FMAOlMyNXKHZiF5rtCWezmj5nOI/S4nGuBJSmRVy0ApUIVc72+kJR24GRKFxZTubPnT6gvq
	C3ifkeFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8T-0000000Cl69-1hmT;
	Wed, 02 Dec 2026 20:41:05 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8Q-0000000Ckzo-0v9R
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:41:04 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3096325e9.1
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244060; x=1796848860; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
        b=Ia6uVAlYLzOT4lMSlbDfJI9fXs+iA+Dfrfq8Nv1l4R8lscVrin2KDrG5lOc8RAYr0g
         rmVf/r/GQJ8a/M0uZ1V5J9QQUeowGa7VJH/G2AlgeUO2abL1KOL7I5LzX3hAxJD9RwcY
         WBgu9p5vYvOksbjLprAX2lLvWb2+nsSd1asCsf1Ome39P6sQqeQAJeMiz9jBL6O9Nv+t
         6cr15RF0M/xTLWIfXm+CtxjJVSlsgFUJcBg0ZVVW+juwAyScHgNQSp/P/9oswUvVEBoW
         rfTn4uh9eoRFStavEv4o20/Epfi+mbGeWBSs1zqotsmfPbzih+/d5+tK4A/bq6s7vhTo
         aY4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244060; x=1796848860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2QIGB7RyM1ItL0t7wd3epQPp5qf/UlpAqAOavq34XuY=;
        b=LrHc1GzqMB5iXnZaVQY79pyv9QrVnniKEPNvGdG/i7gw114Lp93tam67Xw+Lq4FsDk
         mY0jqYmmBgA1AuNgsz4CijVIer5mAEFkzDcN8CVUoexDl0HgEgfxZxpKvteVUXWoX/Ru
         9xJRUjlIEHNpjSef+B7K4Ga6el4k81/GmcsmFFZi77kC7H3Tpx7Yydtey0sCgPTWJFN5
         TB4x07kG7d9OE7MWg0oE6iyvg+wDyFF1FR/Z+JcH/cHa/sjcPOgwVzZ3eR1Cth/KjRZN
         dR0paAzd3fWdlLj9h3cANiF64oqLISvaTgbHvgE5gYGVW9L+vk+9MBKEHzUOPvAXE3Px
         qRZg==
X-Forwarded-Encrypted: i=1; AL+hErECOgdBE6eLcHdgTP2Vev8aCwOxzqfRcreJY0UtT1KUr3aOxUSpc/k7wYY9ZUzzwkjEq+v6+Fl/lIk=@lists.infradead.org
X-Gm-Message-State: APuU4Z8w/FrdcVzr2e8j8Ci1MQkMwkWV6M3D7vUhg2+ldwi5kVpQ3rkU
	qRw49Q2L6JlWnwopzYchXUlFh9LBF1Y42m7j8AgLRwFh+hbM6WfIRuwY
X-Gm-Gg: AZFdTZfmnrUA5ugS9XfU1DBnmUr4tolyeoBIVE8rElAhvrrnEiRF12hpDq0xiL4EA1e
	Ml8RY8EnEAXpYVcGaEyNZoVmNO+qQaCGJM9kz/q+Kn9Ao6lJ+G5VvGr/x/4BKy/zkJa0/zTfKOo
	VeQF+D1aUTmvPdgbZopPtKBm0xW6w3bjIzIwWmq6H0WqguYJEluLZdlCtNKZv0lbwY2gGja13HC
	/+lQqAIIv8SprIW2OwDVIz8Cpvn6dkCu9jBVAIDuDF0cEgzJ8B2rU786p281Oc8SSPCk5nhGdZv
	/g2CjW5FkxooN1i312gnGvkDqNn1zvXQGJRfTcQk/l6yuBdpXwizp0rJqxQXDO3uM4yuUaGi/eu
	6Bp71KFj1TLhypZgabIOLiol0K2iPy16J5qTH6tFCCc7BWmRAvnTPxhZeAvMtClCMmxifSAC8jf
	rPRkEQanMFfzWskjXGQtlRuE2nphP1cfj7Y/nY/xkIO/oTFKrJcTla6zBVaasNkaymsVywOEyVV
	DZLn0fkdZKgBh5Su0VkEmS6nCIVTjgnii8W+GAD+WgSSjEdkyBYLvVhY6RQbTqK7mzs3UEQFa0Y
	1sA2KUvXbE7NHAy/SVUqEhWqXzrSKkFxnRI1ohBMlomCNzBKM/pUnxf7pPaACYLCMKcSlP5fCbj
	obWY3
X-Received: by 2002:a05:600c:828e:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bb88785898mr829415235e9.0.1796244060276;
        Wed, 02 Dec 2026 12:41:00 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:59 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:41 +0100
Subject: [PATCH v2 6/7] spi: spi-qpic-snand: use the common
 qcom_nandc_set_read_loc_last() function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-qpic-snand-use-common-functions-v2-6-5dab26aeb815@gmail.com>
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
X-CRM114-CacheID: sfid-20261202_124102_650189_CAEB726C 
X-CRM114-Status: GOOD (  12.20  )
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
 drivers/spi/spi-qpic-snand.c | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 67e8062107a51..12a0f0bdcfdf6 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -122,27 +122,6 @@ struct qpic_spi_nand {
 	bool quad_mode;
 };
 
-static void qcom_spi_set_read_loc_last(struct qcom_nand_controller *snandc,
-				       int reg, int cw_offset, int read_size,
-				       int is_last_read_loc)
-{
-	__le32 locreg_val;
-	u32 val = FIELD_PREP(READ_LOCATION_OFFSET_MASK, cw_offset) |
-		  FIELD_PREP(READ_LOCATION_SIZE_MASK, read_size) |
-		  FIELD_PREP(READ_LOCATION_LAST_MASK, is_last_read_loc);
-
-	locreg_val = cpu_to_le32(val);
-
-	if (reg == NAND_READ_LOCATION_LAST_CW_0)
-		snandc->regs->read_location_last0 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_1)
-		snandc->regs->read_location_last1 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_2)
-		snandc->regs->read_location_last2 = locreg_val;
-	else if (reg == NAND_READ_LOCATION_LAST_CW_3)
-		snandc->regs->read_location_last3 = locreg_val;
-}
-
 static struct qcom_nand_controller *nand_to_qcom_snand(struct nand_device *nand)
 {
 	struct nand_ecc_engine *eng = nand->ecc.engine;
@@ -490,8 +469,9 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 	reg_base += reg * 4;
 
 	if (cw == (num_cw - 1))
-		return qcom_spi_set_read_loc_last(snandc, reg_base, cw_offset,
-						  read_size, is_last_read_loc);
+		return qcom_nandc_set_read_loc_last(snandc, reg_base, cw_offset,
+						    read_size,
+						    is_last_read_loc);
 	else
 		return qcom_nandc_set_read_loc_first(snandc, reg_base,
 						     cw_offset,

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
