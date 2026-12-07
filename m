Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B734606A339
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FH5L9Fru;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBAqHfgY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MSCd+OLrnGzHKa/jxlGjiAC15zaAkHtZjqXB05Sa8sY=; b=FH5L9Fru/j8cao+ceXIqyLSTTO
	6us28zP2aJr7YBBiTM8tNqDspOwsQ2m8BJPS11LjCAtfwUzdcOukbmKb/+UoYrFo8Om57iYsPUY2w
	730Jv+0LNl9Ixc9+zXibHUjsAFP6l/deAqTSKaWCvuxVUSXOWvyEED3b7I3SdfaGLIfcAWVZgRtPv
	GW4kiQiA0h/pwJ0BORhDeYV/yGCnTBOCy1MCYplC9x6vMuotvvAOvB20MWG9p2cShpcJPZ6zcko8t
	XtlS8u06YdjCPnO1uLbvCPJFyC3sB+hbhr5IKEsZejaZ91FNJl/9G3dL/VBw482PaLHo1p0jzOhd/
	a/b0xatw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYx8-00000005pim-18Y4;
	Mon, 07 Dec 2026 13:40:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYx4-00000005pfo-1D9C
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E87343091;
	Mon,  7 Dec 2026 13:40:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0492C1F00936;
	Mon,  7 Dec 2026 13:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650821;
	bh=8xQiAaIXWc5qbViBt2lnV4u4gXRwus5TRPtsz/UqnMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fBAqHfgYA+7MlbeQgRCr+aofFJwxVG4gVlB9TOa07WaNFMNfmZxKXtzvwFwRwRfvo
	 fM5r455y1jUtBcENpEEOVBqzzuUxxFhzTTeo4P7zUuyQ9JZONJSpdtMsxcTBhnAKyD
	 XnPnI13WHWlO5w5hvHmMIPfi4GSsvK4j2sAVvypECAY3XS4cX7bRfEHsQSXW6ZdkJW
	 XYF5b5F+5eW8Bc7E3nb21tO2baX47k/o+xv1O6cfs6uQZiKSE9piIvCGXugLOVncz+
	 axwH+9UZkvR+kACtBd7MuZQeDStOJNgHHcpFuZJeg2+cyr/rysexObHX8PYXnqbFVM
	 sk856MbyT8IGA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Archit Taneja <architt@codeaurora.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
Date: Mon,  7 Dec 2026 13:38:57 +0000
Message-ID: <20261207133948.3527519-5-lee@kernel.org>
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
index abca02f54d74..e3e5fcec8166 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -373,16 +373,16 @@ qcom_nandc_read_cw_raw(struct mtd_info *mtd, struct nand_chip *chip,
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
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
