Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D86606A686
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FbgfwrVA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4GpvhL6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZOW/0ivoGr+4ubxT/ixPAcKTxESEj9bP/z717eBIfTQ=; b=FbgfwrVA/f5kkfQxEOR2xjhcR2
	uP8PAUwXSaBtRSCu71s1wHr5Ca2Y569gLgtAO2eWqwi/F5TzcB2h4XaEwMQ4r2pm+Ku9AaQwdn7Zr
	Nayl6ep/Qf+y2N8EXMrdzpFd7r2MVOAHjM4sVp+RIGDvir9fAGv24NZh/1Ugm3HJldaWV94GfSv9L
	gFSaWk5/z85TxJjGvc+NKTfz9RVdcpE0WrKJiHU8Xa9dnArNmADUDrH/x2+fWDvnWbMSSI300Fxcf
	jtxh6oLkpSikihHQRII1tRHFAbbRHE2qDNMpLVIrcsy5/zk8QKjFLQzxJfl6TGimw8DwITmCX4MXy
	j4ICZOEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8N-0000000CkyL-1GWP;
	Wed, 02 Dec 2026 20:40:59 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8J-0000000CkuV-1iqj
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:40:57 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2977970f8f.3
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244053; x=1796848853; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
        b=L4GpvhL6aSipvKHkiX48aFXlcQ10fjIAwQSLWsp0WgHnCfzvu+qfG7YgnynRrHPlRl
         4763cjo4xLkIjgjo2NrAwEWozloMikbK+haJBTAB3EwJk3Ws/PtlBXLaN8O4itWy2i6W
         b+LhaVW9+tAAjJZJ4TcfftLNCX5OH+5RMHAvgM+EZnk9Ev5UW+wnU/qCwQmrbH6MKbL5
         +ItTd+q4CmcmqR4IxC/xIYxOhG9Un6roWyPOp0Z+FSa5uOUZCH7fqVft4xlzT6nBQIpS
         4tWPQETs/L6PViq5lxCbwQ0n7/PMofUqCBQZOLHs2nRnNzpNBzWfqDnlTeN7fARipml1
         e04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244053; x=1796848853;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3ueSKIkS1fzkKvfRJzN1EH5E3kpem6HChkGuRAugJM=;
        b=zOC97Magxw0/hN0PvN60eTPMXqcoEcIrW32m5ZD+9gIZcbFDFeth5NflqJqPdPLfAR
         O3TF0WY5VLKaz4Y1leM2B+50twCzJKVbPlBX449rXEdalRyDuJZTQ/OoMVhyFuS9lWY4
         6koZElXC4D0UVPMpPZZ99Y7YjL7Vbro09GXlHe8uKV7nmhR83svZ010npQdKGQtS38V8
         dXckWvolMbd09Qwy2wASFjJGMJ838h9QzvEbgMn/KUMyh0X6vvAR5hNyu2Nnbpq7qFNG
         bM4eEoit92d/2fN+tkPgd9VyZ2QYLo+ipFVmWADCjCmgLZY+RPRi4gsOsDx6lPMZtABd
         cC2w==
X-Forwarded-Encrypted: i=1; AL+hErFuAnbaG2PRjHbqB3bzXtTUs7Z/USaQnvj+x+BKTWnL7/R0b7fji1+/VqnISytkcSrhW/YcFeb15GU=@lists.infradead.org
X-Gm-Message-State: APuU4Z/FAZylnhc3yZAExYFP4u5rjyCotFAIABFjMiXxzbCXr6fvKNM7
	htukVLymFrSoMwyY/mA0cMEDYPwLq9ao9FBx5pdHBpbJn33CQ0BcXpxI
X-Gm-Gg: AZFdTZcO0OFAknnt8SH9tG2iSYHNWtEbxpoRe1jZ+b1/FupYIC5HgfbOOmU8ljTqVsc
	UwbHgKdw6Ej2Xv+LEhcCvolrvOoTCyh29bNdKk66CNjZrPtlooU5L/moV36H45lMxYvHNd3SQZS
	v7FSdGlFoxOxG7pLYo9SvmSoT/Gy9J9NaPm8OCm3SWBHuT+YzN3wH7Hg5OdI6WNIFxjHQNFcmaF
	/gZrKB66wLoM8nTobztV9FeyJDuZL19ysUrLBHvFW3NhHMHQ29W/LilCkbOHj/mlPheN5Mqea3w
	MbwIzz1MqjTXNO3FXx+poLNako9b56iDExSjS5tEgfa2DzbqdWhex0JrhBjKbcuj6pzzbtHfrJN
	PahnlwiM8ZGPGqmN8cBd1ZCGXm0881L8cyWYzMEHQBMESTleHBzjTyDRT20h6cImRydWo3+qJag
	+dHq4zCA4t4vwMScjqeVDm5y79VkDJe0p6pI5xk5axYqRcrQyC07ara/11dQldS8R3T/AwkPEPa
	k4jzFwMcBx5igOCjSR6EtZ8Ks6wQ1M3v+AUMbg8NHpfRS6PfVu2iUuzyBUzqitin9WK2mws6o7l
	3/7YFC4hSXErkFDyChdTKrR3r2Sj+MQMwhbdq/v2/vRfBoDLLSJZdgTmngE=
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr904124265e9.7.1796244053473;
        Wed, 02 Dec 2026 12:40:53 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:53 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:37 +0100
Subject: [PATCH v2 2/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_page_read() function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-qpic-snand-use-common-functions-v2-2-5dab26aeb815@gmail.com>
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
X-CRM114-CacheID: sfid-20261202_124055_507251_274CA2C0 
X-CRM114-Status: GOOD (  13.81  )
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
- rework to avoid depedency of change-id:
  '20260922-qpic-snand-fix-singlecw-readloc-c4c89b4369f5:v2'
---
 drivers/spi/spi-qpic-snand.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 1f5d67c9be36d..23bf86396445f 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -518,17 +518,6 @@ static void qcom_spi_set_read_loc(struct qcom_nand_controller *snandc, int cw, i
 						   read_size, is_last_read_loc);
 }
 
-static void qcom_spi_config_page_read(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->addr0, NAND_ADDR0, 2, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->cfg0, NAND_DEV0_CFG0, 3, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->erased_cw_detect_cfg_clr,
-			   NAND_ERASED_CW_DETECT_CFG, 1, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->erased_cw_detect_cfg_set,
-			   NAND_ERASED_CW_DETECT_CFG, 1,
-			   NAND_ERASED_CW_SET | NAND_BAM_NEXT_SGL);
-}
-
 static void
 qcom_spi_config_cw_read(struct qcom_nand_controller *snandc, bool use_ecc, int cw)
 {
@@ -591,7 +580,7 @@ static void qcom_spi_config_single_cw_page_read(struct qcom_nand_controller *sna
 	__le32 *reg = &snandc->regs->read_location0;
 	int num_cw = snandc->qspi->num_cw;
 
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	if (cw == (num_cw - 1)) {
 		reg = &snandc->regs->read_location_last0;
@@ -769,7 +758,7 @@ static int qcom_spi_read_cw_raw(struct qcom_nand_controller *snandc, u8 *data_bu
 	snandc->regs->exec = cpu_to_le32(1);
 
 	qcom_spi_set_read_loc(snandc, raw_cw, 0, 0, ecc_cfg->cw_size, 1);
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	data_size1 = mtd->writesize - ecc_cfg->cw_size * (num_cw - 1);
 	oob_size1 = ecc_cfg->bbm_size;
@@ -874,7 +863,7 @@ static int qcom_spi_read_page_ecc(struct qcom_nand_controller *snandc,
 	snandc->regs->exec = cpu_to_le32(1);
 
 	qcom_clear_bam_transaction(snandc);
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;
@@ -955,7 +944,7 @@ static int qcom_spi_read_page_oob(struct qcom_nand_controller *snandc,
 	snandc->regs->ecc_bch_cfg = cpu_to_le32(ecc_bch_cfg);
 	snandc->regs->exec = cpu_to_le32(1);
 
-	qcom_spi_config_page_read(snandc);
+	qcom_nandc_config_page_read(snandc);
 
 	for (i = 0; i < num_cw; i++) {
 		int data_size, oob_size;

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
