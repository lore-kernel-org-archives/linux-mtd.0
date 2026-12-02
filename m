Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFDC606A686
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ni1ETycK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s85LoSGC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2hEsmA5KLuEKo1i9uFgOYTA9nI5kuKPHUvFRof63lWM=; b=Ni1ETycKJDmdZkwEXTEosFH5PK
	JnSZTp6ivEATSlvG/e5LMop/p1JWDxoV5Zn2ekpi7qWtzo02mNXZjydoeBHoE8YaX2j9jbBuc2cSc
	kVpJZRldNERSdw/QT8Z5E0aFqq2zu/2quZD/8wALCa5SwLBAjBy3KSJShmnFXi4RaXD3qvobLmNsD
	x1XuyeBsmy7j04HzhnMO0RTU2RLaQPg/wrrNfmfjEkQa6vyr1BhTkiegoSSPEWk5QEcFIQeWPY6sI
	TA9ZhkxJJzzdjTjGkpoHNDU4aNYvQixggo9H+rWoMp76RkOS+aemWvLAGt75SA9KmgmPiyJwJZge0
	mPHEckrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8M-0000000CkxQ-0CTq;
	Wed, 02 Dec 2026 20:40:58 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8I-0000000CkuM-3eQE
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:40:56 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so70372055e9.2
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244052; x=1796848852; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
        b=s85LoSGCkddGn5JGGhOxrCAy+cnlrCtFajqrFCirStIfVHO/YrJ4Gc4V8e1Q3FD8eG
         Qr4sJO7hi6u9AiNKTSs2t47pIpZbNw2nsUPPE2C279Pi7VjJvckO3u+oBSExwwmE22vj
         2XF3Y2/gLHDz1flby6VTHkQ/4JnSOW/p6ZmR8+lj6tw5NBRMBGEtgbXnCWEaALQJGX1u
         HTEql+D388vUlNiNn5i75PqPmYeg/AHgpQU2QYHbG7cDA90L2ciHn5GDVpoCb0ctIGoZ
         Ukb4Gf8jFdIUifDX4KrpH9AVX6lO3lEsFASL74/ofXftHFwcF7bGPlVkdeTnYY1Mr6Al
         yjkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244052; x=1796848852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KEj23K3Zm/FUcPLxtc7v9hmWP/Fx8LrDIZcE93PRaVo=;
        b=UgyGxVGj9c5pFcfpLx30x06MYtyEc7XWa2WaXJ5NKzixMp7wscffw+4ThVUnGDrmen
         hqmHCZ6M6cQxGmdbuO7svGSYbeN6og7Y4fVUaGkHXin9mPNEFW+KIt7T2UpSSiv4vUhs
         8kD7FC8hWrqn5Quw5Ym5fM+AG/7CBwcU7OeiDKRoN1B84uSbofV5drcXoZe3fQw/Lr1k
         kvLT+l/1lpdWQ3/ufdZBo4p3KA9WfEjgLYtujzgJTjA7Cv9ji8n4ZPfeokBCSEb28tOm
         p8oAQHdJF/+SlV6xSA/l5R6UVax65u879hVfF0umGdmoRxnMIBvH9X8ItNpNIwGrbppJ
         lTUQ==
X-Forwarded-Encrypted: i=1; AL+hErFsCsKx6QQ7VjV66op+lBFu9J6P5j67A7sfuatbYuM2XF2y9IXmhj5F1gFG8bScuFr5uiqoYQSxUIM=@lists.infradead.org
X-Gm-Message-State: APuU4Z9AnLwonhSFaYh1eBZSw5JLRYth5ZsZHyvB0MM8i7OUtkB2EwRK
	BDzDfS9numRTI+dnIu+YYSpKh+LvZvnImiT8jrxnlXNyvk6DJJXpw+HE
X-Gm-Gg: AZFdTZer0yLhDp8nOLDjO8rpxHlx7re3vg8puWPykQ4uk4+srQMq6l5DicgRABm3Vbm
	YbCB+8jrO5QQZBKr1bSDKwxgx4ao98JktmpHW92XsJmLFpWR8mXWu48HqYn/cM/lnSFgacGN6at
	53hr8UY2/FXnmNkcTXM1Ui3VZIE7Y8mTara2FkPRQtCHFIbJUm0UULb03szeu6UmGS0I2wVwYfE
	M4GMpbbPQcddv8oJIoraX2Dh9zEcMSsFNMhTyBog2O2/QCcz/z0xNOIGirOIihR00siOQ1eaH32
	NuXWV+Lss+ATXxtpD8sX0KwoCDdf5bdsodtBiw53tWcm+HyVDcJ2f/ikeBIUYgBDl3+e9hcd3KN
	gFxiGtvEE4AXjJJxwnPrQTYsa+RW/aTo3CFAZ0RuEffBzSYNz7cQoFHpULbqdNfBz0XheDfkC9k
	8LKqXFy6qxOkETju78ojKTLTJUx4zZQTwH6MP26yxuHXi0sB3OId9TGdrkt2z/ETFAWJkWhcaPN
	bAAbI2CT1K77aVHHe0rcIV/xyBWTv3pQotUpON8p1NQJScGT1r45vkWKLB72DU/hQL+/weAh8eB
	XnNavWkoV7wlh842tMZZekM9TbovNQIH6sTHqbkCtyiAsnrfuaZLTlQ9lzxVP3QSc7KdVq+NhR+
	H20as
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id 5b1f17b1804b1-4bb8882677cmr845372235e9.7.1796244052362;
        Wed, 02 Dec 2026 12:40:52 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:51 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:36 +0100
Subject: [PATCH v2 1/7] spi: spi-qpic-snand: use the common
 qcom_nandc_check_flash_errors() function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-qpic-snand-use-common-functions-v2-1-5dab26aeb815@gmail.com>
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
X-CRM114-CacheID: sfid-20261202_124054_986067_3278C407 
X-CRM114-Status: GOOD (  12.92  )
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
 drivers/spi/spi-qpic-snand.c | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index 6cb6e02d2498b..1f5d67c9be36d 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -603,22 +603,6 @@ static void qcom_spi_config_single_cw_page_read(struct qcom_nand_controller *sna
 	qcom_read_reg_dma(snandc, NAND_FLASH_STATUS, 1, 0);
 }
 
-static int qcom_spi_check_raw_flash_errors(struct qcom_nand_controller *snandc, int cw_cnt)
-{
-	int i;
-
-	qcom_nandc_dev_to_mem(snandc, true);
-
-	for (i = 0; i < cw_cnt; i++) {
-		u32 flash = le32_to_cpu(snandc->reg_read_buf[i]);
-
-		if (flash & (FS_OP_ERR | FS_MPU_ERR))
-			return -EIO;
-	}
-
-	return 0;
-}
-
 static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 				 const struct spi_mem_op *op)
 {
@@ -662,7 +646,7 @@ static int qcom_spi_read_last_cw(struct qcom_nand_controller *snandc,
 		return ret;
 	}
 
-	ret = qcom_spi_check_raw_flash_errors(snandc, 1);
+	ret = qcom_nandc_check_flash_errors(snandc, 1);
 	if (ret)
 		return ret;
 
@@ -830,7 +814,7 @@ static int qcom_spi_read_cw_raw(struct qcom_nand_controller *snandc, u8 *data_bu
 		return ret;
 	}
 
-	return qcom_spi_check_raw_flash_errors(snandc, 1);
+	return qcom_nandc_check_flash_errors(snandc, 1);
 }
 
 static int qcom_spi_read_page_raw(struct qcom_nand_controller *snandc,

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
