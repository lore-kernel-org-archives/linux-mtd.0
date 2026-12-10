Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C190606A336
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WJE3TgxE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvsaRREi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b5YL8XtqpB6Wf3to+Dve+pH2MAVFrrn3UC0eF99O3Zw=; b=WJE3TgxEBLtBeKrVbHOrZ8g5yd
	cL9MLI69iLrJ5JK+DAGvSm9olUNJyavt4ubAzRgMpkxJnpatjYvmYGDAClvv0UKQyM8n7rG4hOR7y
	dqjk93ddSwb6cOVQx7dH9bnl4SqS/0ij+HU2WvdC7BUmb7Kxf+MVLKtiXaH7K1MlxaravMGw64VD3
	c1EMlWYSvNfbAtk386rlzyEpa+prbl9eJbKG1VXxrn+JwbzMObhFQQa78BEkrbw8Fb/qX0eOgSh4Z
	q/zlyUaJa+2NcGtS2pM5QMeQzm/XR15+Hz86bMiYpWSdbZBSVmtQN/HIAEMVsSc0NC96J3zpAnDV9
	AvP7c+/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctO-0000000Euyu-42rM;
	Thu, 10 Dec 2026 12:04:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctO-0000000Euy2-0nMz
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:04:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F5D5627C4;
	Thu, 10 Dec 2026 12:04:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1AD1F00A1B;
	Thu, 10 Dec 2026 12:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904297;
	bh=/FuniZrtfUtUbA45Sc52L3tIJVfhj9YCeQMM6qdpzFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IvsaRREid6axt3fpzS6cDkSygzgPQaUgPDAQJMmM/G4JN8SWJD2hzd9iIglLB7Rpp
	 ZzS59/uvvaR2EHm/zNOhnr5qHnuS7zcslh9EZ3PTzejjadgU6n/sY0QZi58wl4mUWw
	 +X2U0+5ANoppLOyCa2CISIqCvArLdbEPX44Jta0+aVcCUc2LmNw0YSQGfVMiyVJvJC
	 ieMs+07RJFjZj3aWwXO59Vwdc2H7LNXIHtxVClo8Ed8KpuEBft8WEiZEHXGVZin67C
	 vgpTcr7w2kNMIQdJY73Ob5tqEJhdAjO/n4rueJiaoCw6C7FbZ0F9N6Lo68PaPI3tJP
	 aczvXqV6ho7Eg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Archit Taneja <architt@codeaurora.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Brian Norris <computersforpeace@gmail.com>,
	Andy Gross <agross@codeaurora.org>,
	Stephen Boyd <sboyd@codeaurora.org>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 05/10] mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
Date: Thu, 10 Dec 2026 12:03:29 +0000
Message-ID: <20261210120417.2190495-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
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
index cc8ceb2ed1d9..21c8479fb910 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -1032,7 +1032,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 	struct qcom_nand_host *host = to_qcom_nand_host(chip);
 	struct qcom_nand_controller *nandc = get_qcom_nand_controller(chip);
 	struct nand_ecc_ctrl *ecc = &chip->ecc;
-	int page, ret, bbpos, bad = 0;
+	int page, ret, bbpos, bad;
 
 	page = (int)(ofs >> chip->page_shift) & chip->pagemask;
 
@@ -1047,11 +1047,12 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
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
@@ -1060,7 +1061,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 
 	if (chip->options & NAND_BUSWIDTH_16)
 		bad = bad || (nandc->data_buffer[bbpos + 1] != 0xff);
-err:
+
 	return bad;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
