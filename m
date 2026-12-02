Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303EC606A332
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 20:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rs/2q6hI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzV190/4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y3BtIm/Ld03/1D81NaE+iqKc7T1yVFKCHkBHrjuIATk=; b=Rs/2q6hItUeuXD3xyEeKHmUzcZ
	DbXtU3jXTCgbQnb27Ezx0iSojZOuI7kR7rFwxRVO2p2eVN8hODkJxLOnKBYaE7qM6TSWy2XwV8Cok
	+tdZnJ6reRoR89czev9Fi0eqaa4G+X/5VgBs5t+gSgVIJrM7FSKcJ0MXFyQE+MHE2H9E1FDk24/L+
	4dQfb/GU25mYAmnV55cI5Bmfr2nwIh9hd9SExcfGeicRlMFWdUjtHEwEY0j1WNG5mxScDrS1ld3tG
	J19+ISR7+/SBINhqCRNgOLbBYiUdXEPd7qzxqYg2wiDmjDoMxeJjflteqTJJqwR3hCjhkFcQUPcDc
	jVAfAuBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8O-0000000Ckzl-3jrS;
	Wed, 02 Dec 2026 20:41:00 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYr8M-0000000CkxG-1wqG
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 20:40:59 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso137826155e9.1
        for <linux-mtd@lists.infradead.org>; Wed, 02 Dec 2026 12:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244057; x=1796848857; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
        b=JzV190/4/f1c3R1T7yD2K19eeACdost1QmQFbM55nZZ0kRJRnUGgW+pTOBwmRxwaP4
         UJmOl3EKb/UJvP37tkJ3mNCiHKSxoZJkZ/jSROIb08JUP1KJU3rA3XBJ988ReN8zHqrF
         DfX2UirLrzWM9a/xiaH84R1+pJIUZHV32ZwL+4QXFYE72tTCBgOWW+Gy+nR+beu3xGpq
         QvoC/zsrYWcDLuAKsbe5XLeFRemwEwH7z7S23eU7AyVUGGSNGCsiKd0xJiRzDB34BrkF
         ewdKBk1dum71MxGTigL2hPMZfgKLNfY66T/8KQyjUnS8PegessrvsXGyuw+qr2Gg6TAZ
         aUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244057; x=1796848857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InzdEDuX6T7s7C7NL7eBAzuOyu7K5rLpQUKqCvwbsfE=;
        b=nKV8uRdPw2/JVPXmFZDBXzHwoRgXs+IrC8pvt+pofKrsx3trBDRMaCguuCizH7tPgB
         4XnmHc3ahOwG55QCEuhttk+SWEVRAOTLdTbyV4vNGYJzP04MJtAf6i0TVJoS4VsXCOnA
         UHMkC3o38XUuXdldN3z290w+4m1O2HjDHfwo09k9We3a321S6Imnz9gfr8Bx+RdhJ0yl
         Zsfx4WWnnPmGjuclJumLZ9/nrTP7UrRfJMvs0j2cgcI6Y8G32mWJ3vVsAa0GzQvDk6pk
         BxpMkfgYBq1BxcE+A47qYWnU7iFNp/ifmFBIADuvPWMFCQ+0LU35IMJwHn0M5hrETCGa
         DdGw==
X-Forwarded-Encrypted: i=1; AL+hErFnEs/vn6sKGZV+POVQzpyS9tGvX5VlYf/NSvCh6cX7WLR6Gxx5Jy4t9RWkTxnQI2IG4zGFS0Cfseo=@lists.infradead.org
X-Gm-Message-State: APuU4Z+nQdmFZPl+WLcfNjvr2yYXsJlbTiHiOC02TO9dQr22Th+8jKcV
	6xPYuR/tVNww5kylHHpRI2C89QGyptb5eqB2YUhXwXUTBsykDMslHu22
X-Gm-Gg: AZFdTZc6cKKE5og0xF9icqElOwIZkK++rpNo4z7BhHanZ5fZLmuAdHG5/vJbSo/2ceq
	Dcn324E9tpugWiEz9d1VP2x+08SP9WkLSY57cYC0VzVwJTtyq843im7phatgJJBw3KTVsrTrWxn
	RPtXh5HWMtzxSQ1WpAJo7uGTKQ3FDnZXXMUGvVDzHdDhf80I5Xdb72iCrv6q87ccbRVmiE9ZZv/
	tJQeqk0nq7acEY2y9Dd/7PEbH7D0OeEQ+Ke2pHqC6oAhiz2onqZ+Mu+GzM64fwhXZcM/TfgEomq
	Q5OiyatT1hBKGlgLjEt3E4IF8AlHZsZ7GP3KsQY5+1Py5h52XnE2vwReHf3J8US9KbZPWYqN69k
	9/PVQael5V/mARWeyuTe0VhV3V5sZFeyBzbUyReTZ56hHjooZ9AO4b0djxoWQmjkbwSyVRThJ94
	nGpDBpkFwMYraXrfMv8ODOkrGwzljHecTznFAQ/8OntavyXn8UedZW4BspWAge7lEVAzemuE640
	TILkLysEoYNHywIvdmSQysE8BIBv1s/0qamevZVMsfu4G1JVJ3iXcHmJ688nd7AvBSNUYzSJ4Oc
	1UQM/I0spgWZl3g+yKUsUY6odi9cWop/nVTLBpcB4zJUSygjy7Svz75/ymQ=
X-Received: by 2002:a05:600c:a55:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bb88827db0mr878731725e9.30.1796244056811;
        Wed, 02 Dec 2026 12:40:56 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm803940625e9.1.2026.12.02.12.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:40:55 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Wed, 02 Dec 2026 21:40:39 +0100
Subject: [PATCH v2 4/7] spi: spi-qpic-snand: use the common
 qcom_nandc_config_cw_write() function
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-qpic-snand-use-common-functions-v2-4-5dab26aeb815@gmail.com>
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
X-CRM114-CacheID: sfid-20261202_124058_545663_C9011FE6 
X-CRM114-Status: GOOD (  11.36  )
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
 drivers/spi/spi-qpic-snand.c | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/drivers/spi/spi-qpic-snand.c b/drivers/spi/spi-qpic-snand.c
index a3c921f4ff146..e9c1acc328eff 100644
--- a/drivers/spi/spi-qpic-snand.c
+++ b/drivers/spi/spi-qpic-snand.c
@@ -1074,17 +1074,6 @@ static int qcom_spi_read_page(struct qcom_nand_controller *snandc,
 	return 0;
 }
 
-static void qcom_spi_config_cw_write(struct qcom_nand_controller *snandc)
-{
-	qcom_write_reg_dma(snandc, &snandc->regs->cmd, NAND_FLASH_CMD, 1, NAND_BAM_NEXT_SGL);
-	qcom_write_reg_dma(snandc, &snandc->regs->exec, NAND_EXEC_CMD, 1, NAND_BAM_NEXT_SGL);
-	qcom_read_reg_dma(snandc, NAND_FLASH_STATUS, 1, NAND_BAM_NEXT_SGL);
-
-	qcom_write_reg_dma(snandc, &snandc->regs->clrflashstatus, NAND_FLASH_STATUS, 1, 0);
-	qcom_write_reg_dma(snandc, &snandc->regs->clrreadstatus, NAND_READ_STATUS, 1,
-			   NAND_BAM_NEXT_SGL);
-}
-
 static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 				const struct spi_mem_op *op)
 {
@@ -1155,7 +1144,7 @@ static int qcom_spi_program_raw(struct qcom_nand_controller *snandc,
 		qcom_write_data_dma(snandc, reg_off, oob_buf, oob_size2, 0);
 		oob_buf += oob_size2;
 
-		qcom_spi_config_cw_write(snandc);
+		qcom_nandc_config_cw_write(snandc);
 	}
 
 	ret = qcom_submit_descs(snandc);
@@ -1225,7 +1214,7 @@ static int qcom_spi_program_ecc(struct qcom_nand_controller *snandc,
 			}
 		}
 
-		qcom_spi_config_cw_write(snandc);
+		qcom_nandc_config_cw_write(snandc);
 
 		if (data_buf)
 			data_buf += data_size;
@@ -1282,7 +1271,7 @@ static int qcom_spi_program_oob(struct qcom_nand_controller *snandc,
 				    oob_buf, 0, snandc->qspi->mtd->oobavail);
 	qcom_nandc_config_page_write(snandc);
 	qcom_write_data_dma(snandc, FLASH_BUF_ACC, snandc->data_buffer, data_size + oob_size, 0);
-	qcom_spi_config_cw_write(snandc);
+	qcom_nandc_config_cw_write(snandc);
 
 	ret = qcom_submit_descs(snandc);
 	if (ret) {

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
