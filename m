Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8A0606A339
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iGfYbBL7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNUYemgb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AVSK3hJ/0THxooi1TT4SIVEIpTGLbNQ/5sdUJRZgT4U=; b=iGfYbBL7oi0nXMjurJpayCGvZq
	KrBr/f67072v6l8p9eBbMQth0XDRaJKC/CgHf3jKjlANK2YqUYwrboMILrXtfUtos+jAck4zflT1s
	ZoXzG6EmwSWYA2Zo+sm+OuOnD3jVssS3YSrwH07kOI1DC/YKoUrkKIM/+STW4pWelr8IjXsjHsfVi
	62CL5Itz98ADok+srJigzXWqymLxlwnHCNZfhdFN7nyYQmEzKDpF7M6dmVXJsPswJJggQyMpO9Bcn
	8DC8/gaO95K31HcLdvAD14LHppKbHsfjHrI/d5HEjYi6SrEu/X0Jms9MAhQPKUTtiuE8yPiQIyaYo
	GPd5v/zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctI-0000000Euv5-3RM1;
	Thu, 10 Dec 2026 12:04:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctH-0000000EuuM-1kdL
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:04:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 92B74618F3;
	Thu, 10 Dec 2026 12:04:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B75D1F00936;
	Thu, 10 Dec 2026 12:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904290;
	bh=CayQsdBQaW4JwLN9N1t4mQYuRCS8GD4dBxZqK1B9bgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bNUYemgb7cZI7YNcRlAaMsOpXvkmYkP/nlfYCzjj1v5wsd4Lpvhf+PbzoxcX7r/jA
	 3X8gPFC0emHUvYxsF+Ah6Pjb/RxSUr38Htb+eHT6/MCIzFaG0hnCJDh1SfJ+onffp7
	 yqxB7XTgONoPtoM0Vo0vjnyuj0oDhlG5Wk5wPRQfYK9lF8WJS6gRCmTYSSe2mKgKJH
	 emgP9bsHiYYxVOVU2DcCFXtayY0rv/7aDRxDKitz4jv3LqDRPJ5pFWedOuURJ6nD05
	 9GvFcfnRfjLexphIPnBUOhP3FgYnif378RFVltMPM3ik2sVMRAREE6/+Zu1xIgWiwf
	 gPrjqUpzgmtzw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Archit Taneja <architt@codeaurora.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 04/10] mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
Date: Thu, 10 Dec 2026 12:03:28 +0000
Message-ID: <20261210120417.2190495-5-lee@kernel.org>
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

On QPIC v2 controllers, qcom_nandc_read_cw_raw() overrides raw_cw to
ecc->steps - 1 and passes raw_cw to update_rw_regs() and
config_nand_cw_read() so the BAM DMA engine reads from
NAND_READ_LOCATION_LAST_CW_0..3.  However, nandc_set_read_loc() is still
called with cw, populating read_location0..3 instead of
read_location_last0..3 for non-last codewords and leaving stale last-CW
location registers programmed for BAM DMA.

Pass raw_cw to all four nandc_set_read_loc() calls in
qcom_nandc_read_cw_raw().

Fixes: f60f5741002b ("mtd: rawnand: qcom: Update code word value for raw read")
Closes: https://sashiko.dev/#/bug/linux-1421b1a7-4ab3-4baa-b487-1c580db141ae
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/qcom_nandc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/qcom_nandc.c b/drivers/mtd/nand/raw/qcom_nandc.c
index ec561fb07d1e..cc8ceb2ed1d9 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -375,16 +375,16 @@ qcom_nandc_read_cw_raw(struct mtd_info *mtd, struct nand_chip *chip,
 	}
 
 	if (nandc->props->supports_bam) {
-		nandc_set_read_loc(chip, cw, 0, read_loc, data_size1, 0);
+		nandc_set_read_loc(chip, raw_cw, 0, read_loc, data_size1, 0);
 		read_loc += data_size1;
 
-		nandc_set_read_loc(chip, cw, 1, read_loc, oob_size1, 0);
+		nandc_set_read_loc(chip, raw_cw, 1, read_loc, oob_size1, 0);
 		read_loc += oob_size1;
 
-		nandc_set_read_loc(chip, cw, 2, read_loc, data_size2, 0);
+		nandc_set_read_loc(chip, raw_cw, 2, read_loc, data_size2, 0);
 		read_loc += data_size2;
 
-		nandc_set_read_loc(chip, cw, 3, read_loc, oob_size2, 1);
+		nandc_set_read_loc(chip, raw_cw, 3, read_loc, oob_size2, 1);
 	}
 
 	config_nand_cw_read(chip, false, raw_cw);
-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
