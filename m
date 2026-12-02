Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26F1606A6A1
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDevbEQb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/b++H0I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WzL+DteWrJSlkjqyrMGpS0quvgeUhx5qoF2zoh1siQA=; b=BDevbEQbCNxU65OyQb9h2XcYJJ
	KusDQHXAZGMkFl83TrOdxCeMSbwGmRfG0CSiS20X3w7zsHMpKlTF7bxVvdQ5oJTxWufyfR6xSFSHa
	cXMJbHcDu5S1cJEkfX5cfDtAwuatGPdwWPpcpie/P3/qEOCF2FEiSMX6iXO7maU+FkGr8Ylo0x//B
	pnUBp6HS6P+PlkFgVYpue0Et3q85yt1Sc/odE+zakeFLOyle3oGircqEiktRZvACtT/MZjqnT7Bd0
	N05+MkuJcEkdE3UmxEETsR9zFLz1VVqA2JYoPo2gnRtGyo7waHBEYlQoc7edFjhjRf4Js0VXOmdXh
	WyUa6pNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8N-0000000Ckya-1l2V;
	Wed, 02 Dec 2026 20:40:59 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8K-0000000Ckve-33tQ
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:40:58 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so69544865e9.3
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244055; x=1796848855; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
        b=H/b++H0IWfjkP4acrhotStdDPTdLvopxMRmAXK0QNm++GvM2FFBFn3k4f974AWDRKL
         U8JxOQjUabVL5z7vojkPjhzu8IhiuZ+s1WJhS3KBaMVM5PJ1skUiVtSmcC3L8cPBChpS
         P4N3h9OuRN4XXGXiUOB8YGu5Crje+MqsJMcPFfaO+4ToFuDfBbk8r5tsq88U1uEh6FoE
         0VmVSr5Isfi2ySFQxrvBndWFnj9CCgRrXI/e0IxiyB0krTks9iNmKxKpoHYDyJggxdWR
         g/FqMtd7V+/R/k679HmkeKTGFrx0zS+WmLMq3fLdzA/v2oXkPDSRLqkHAQ2O5EX4TUUy
         4PTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244055; x=1796848855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Oglk1V1GFWh3KPafhTITwboDxd2u2EzKO2XvTRR128=;
        b=KduHp9Sct8pksXOWnmrCO93vJCa2Kaz7dEKt3YltztkD5EapdcwdxoTz1xtjO5mfRT
         QUSi4JjqwKyUZcSUm+OVo1lqRN+yREKxsERhmdkGNVwg6JN5AlOUAW2mtXErIsQdOjff
         adNRFZOSq0h1jDdq5WIj1uEVRI65/O8IHTt1UU/W4X7ZmZgA41jmMiANKd/37XXiQ2+b
         EpNeGaqTfy6sQosPtDRHX9QEdxzcqfsdKjpgExJT93kIaoVvE72sNEoZZK3k4Wq9C8Jv
         ArYDru+WG7krSZ/GbAfY/VkiSKS/dMU59qmloRyKDcHheMu5W7dLptLUzJGIobdpWZjv
         sp3A==
X-Forwarded-Encrypted: i=1; AL+hErE/+NriuuaBHqz8MnA+EdF6CJLAv6Tu78YGm0624DQx7IZKXPH/zHshcxiNpecmjf6BSKjxPnJeQPg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/7EsZkMdYYX0+db0z6fe0Yg5z36D0wbxAorO/JwuygY6tA4Cb8
	qU8a6XK5k9UxANp2+njFA/5IIhnlBhvIv+ylXDVqQAr/SrYytHJWm1Fx
X-Gm-Gg: AZFdTZdlaIfIW8jWVImeZbgrcC7XeQdg3LWkcL8OYiosQlBj33n5Gey/XdqnCfa42jC
	fBwYGJVoGtLgx/WC8gJpb2gxea2w5/XEuY2Krwx2R01+bt+3N+LGi7TpPH0mjSUMIDKVLwJN0Ab
	2rQfJw9f5rSz6VP1cR3rKyTR3YQCx+XrNcTC0Z+A9gR05+nYERp5ditHMD+MDsOYZdwjf6viwSW
	qj3b5gJvhdpyy8gCQCTWviprMlYikKn4KGz+og6awklZG6QvZABikZXzZqOY29BF9uzElGAVqvK
	8teBhGopYKCPA/si9GSSyx+KzncdniWMh3bfwx8hEzAp/grDHnTWKr+CiaRYk1nOls+3eLFWiXQ
	t8fdb9CHhVi95muq4mS0OdWLM7Z1S5Iu2Xz+n83AeRTorecF9fsZDpMWtVAYN1wGU4AFhvGRnYO
	aZa16kL1ntIt6lZuk4Mb3vIY4AScD8R7Z9ySC65PPnkvkjtQEJqmFpoOAeepTVtULnZMfyrvw9B
	1rQdt+sS/gV1CVa098/+fa0gIktSS7kZnSN1Ig7grL2J9AzZ4afc9pz0qXyEZa4y9CbLpqH+s5/
	/vHoH6A/YIL1pOMwSAnlS+u+WpYDmH4MwMysdurej6ARnaN+Clt2+IeaRRfU
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr874597615e9.12.1796244054725;
        Wed, 02 Dec 2026 12:40:54 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:54 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:38 +0100
Subject: [PATCH v2 3/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_page_write() function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-qpic-snand-use-common-functions-v2-3-5dab26aeb815@gmail.com>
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
X-CRM114-CacheID: sfid-20261202_124056_819166_315D9F6E 
X-CRM114-Status: GOOD (  14.16  )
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

Note: in comparison to the local version, the generic function runs
additional code when the 'nandc->props->qpic_version2' flag is not
set, but that does not affect the behaviour of the current driver,
because the respective flag is set since commit 52efc89ccf66 ("spi:
spi-qpic-snand: set 'qpic_version2' flag").

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Changes in v2:
- No change.
---
 drivers/spi/spi-qpic-snand.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 23bf86396445f..a3c921f4ff146 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -1074,12 +1074,6 @@ static int qcom_spi_read_page(struct qcom_nand_controller *snandc,
 	return 0;
 }
 
-static void qcom_spi_config_page_write(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->addr0, NAND_ADDR0, 2, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->cfg0, NAND_DEV0_CFG0, 3, 0);
-}
-
 static void qcom_spi_config_cw_write(struct qcom_nand_controller *snandc)
 {
 	qcom_write_reg_dma(snandc, &snandc->regs->cmd, NAND_FLASH_CMD, 1, NAND_BAM_NEXT_SGL);
@@ -1124,7 +1118,7 @@ static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size1, data_size2, oob_size1, oob_size2;
@@ -1205,7 +1199,7 @@ static int qcom_spi_program_ecc(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;
@@ -1286,7 +1280,7 @@ static int qcom_spi_program_oob(struct qcom_nand_controller *snandc,
 	/* override new oob content to last codeword */
 	mtd_ooblayout_get_databytes(snandc->qspi->mtd, snandc->data_buffer + data_size,
 				    oob_buf, 0, snandc->qspi->mtd->oobavail);
-	qcom_spi_config_page_write(snandc);
+	qcom_nandc_config_page_write(snandc);
 	qcom_write_data_dma(snandc, FLASH_BUF_ACC, snandc->data_buffer, data_size + oob_size, 0);
 	qcom_spi_config_cw_write(snandc);
 

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
