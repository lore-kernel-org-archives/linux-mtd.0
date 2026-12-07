Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8F6606A69C
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cA77thEF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaJcgjHC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uqmxSdN6TASXGp+NaYTuvtC/YMpE6nWnakGiioX4jGw=; b=cA77thEFAJolchzk17zXV0Iw3E
	dsW6WXs3JTEMRMRhUl1mznGjnq2yQKBM2JlFbyQOvzNLvAKhAWPLNQ9Jp9ebCkjU8HXsp6eWWtvdy
	tRQcGtT2B3GC9AcCMsOwa5qPlkcvFs49Q3K2QirzS0yuEz39OxvG7Z8o/b3B5JEcNiM0mlWPbRiHV
	R3jQUvVuu/k28bsD1F+SUfoa275unLAjE/Kd8H7rgik7CRYBiZ3cVrFmh2neqHjyaxE65knIv1Fmx
	YB+bRUQTZVDwPeAwkXw869hEeOBBhEp1EpXbuCr0+LfT4AsV+30IAfx8mGSnlZfEoLW6Rs9EX7m2V
	HfwAcjIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxE-00000005pm9-1WEN;
	Mon, 07 Dec 2026 13:40:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxC-00000005pl4-2r7J
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BE3EC62148;
	Mon,  7 Dec 2026 13:40:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DE31F00A11;
	Mon,  7 Dec 2026 13:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650829;
	bh=+GMLPyjeThfcOStxVHQR7j1NXBarNlf60btdGutVz9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VaJcgjHCwL0XlXMFrrEe35aodeQqO9nl+3Ff8k0iFuqWJe8G3ei0y/IMgiTdiz2CL
	 zUVXZ00cwm+NOh9dMNY8vvnPT/XKLNZvI8XFwjmB65MV4//HP+La+0pHwKlngH4YzH
	 pACk2yZsBkSBF1gAyZ0TYlRHqqSwe2YzE0vvAQaozmpbdgGZvkLNUGhgWh44+u93eL
	 7bibRFXoBvGUDvm8fXzT/bi/5TT6CYDFGxO+R2bjInikMjZbeMdZstohAOZezHt1AT
	 ZS3iuAVyCbAWIFVpyZF+L8YJXsI6FWmljjO596X9tRGEZlkFEAUpwV9nbZwsQCEAf/
	 YZn6D0GKjFkOg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Archit Taneja <architt@codeaurora.org>,
	Brian Norris <computersforpeace@gmail.com>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Andy Gross <agross@codeaurora.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
Date: Mon,  7 Dec 2026 13:38:58 +0000
Message-ID: <20261207133948.3527519-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When copy_last_cw() or qcom_nandc_check_flash_errors() fails in
qcom_nandc_block_bad(), the error path jumps to err and returns bad
(initialised to 0), silently masking I/O failures and reporting
unreadable blocks as good.

Return the error code directly from both failure paths.

Fixes: c76b78d8ec05 ("mtd: nand: Qualcomm NAND controller driver")
Closes: https://sashiko.dev/#/bug/linux-5c98cd9b-9ee0-4378-82b8-df32f8eeaf66
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/qcom_nandc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/qcom_nandc.c b/drivers/mtd/nand/raw/qcom_nandc.c
index e3e5fcec8166..cf6409280f6a 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -1030,7 +1030,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 	struct qcom_nand_host *host = to_qcom_nand_host(chip);
 	struct qcom_nand_controller *nandc = get_qcom_nand_controller(chip);
 	struct nand_ecc_ctrl *ecc = &chip->ecc;
-	int page, ret, bbpos, bad = 0;
+	int page, ret, bbpos, bad;
 
 	page = (int)(ofs >> chip->page_shift) & chip->pagemask;
 
@@ -1045,11 +1045,12 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 	qcom_clear_bam_transaction(nandc);
 	ret = copy_last_cw(host, page);
 	if (ret)
-		goto err;
+		return ret;
 
-	if (qcom_nandc_check_flash_errors(nandc, 1)) {
+	ret = qcom_nandc_check_flash_errors(nandc, 1);
+	if (ret) {
 		dev_warn(nandc->dev, "error when trying to read BBM\n");
-		goto err;
+		return ret;
 	}
 
 	bbpos = mtd->writesize - host->cw_size * (ecc->steps - 1);
@@ -1058,7 +1059,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 
 	if (chip->options & NAND_BUSWIDTH_16)
 		bad = bad || (nandc->data_buffer[bbpos + 1] != 0xff);
-err:
+
 	return bad;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
