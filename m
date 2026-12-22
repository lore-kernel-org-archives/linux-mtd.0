Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29180606A336
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fn1yG7br;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=r+QrKBHw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CS2Q2rh9RkycIAaQhakCpqn01O+WaVZNRO0j6k6FoDI=; b=Fn1yG7brCkbpG4R+RlzbvYkgSk
	XQTj5Y/ztbymBu4iTbVgIGRzw64GLI0MsMaIIE1QDROLBTiWcgwkKs2cV2wZQQen+SqiOpgDWq3K5
	CCrkhCRFKrCfoPOjBhtBEPUb+YZJA9/eVzLAKwYqXIpt+c4HY141GUYLFwmJrFnTQi7cVUprPWj8g
	qaShIbduBciIGnAtAP1zF/+kUA+0WF8K/WpP2jqp1B106Xz+4037gkI8EpoZopF8AmoH9XJzL3pus
	VDcstiozCqGZrNpyLdw+ilp3knhK+N3lNN1oyy+3RG+dLaKKV+wrmahAceolEd9iXhZp2hfBjBJWW
	VAY5bYLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgV-0000000AKnP-2sKO;
	Tue, 22 Dec 2026 10:01:31 +0000
Received: from out28-123.mail.aliyun.com ([115.124.28.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgQ-0000000AKig-2mXJ
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:01:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933679; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=VeeXCmTczco91YSPvTG2DBNMkZgh0y619n2S7H0ksaQ=;
	b=r+QrKBHwC4YHfylIGBV6bN9yt8jitFlnfU/y/5ypBmdCrKeiy0VlBzEvgaITY2QCdfNMGqjq0yLackB25Nr94TLUvIkb4/JJflY4oJ7nNVeVpk11TgrBW4r6goFNmaSaNai+cjnabQ1tlJdmC36w7B8jK4pyufmXLnniKP3WxBQ=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04436263|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.002428-0.000156568-0.997415;FP=13693030280377926887|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTWGPUP_1797933678;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTWGPUP_1797933678 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:01:19 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH 1/2] mtd: rawnand: nuvoton: reject invalid BCH error counts
Date: Tue, 22 Dec 2026 18:01:15 +0800
Message-ID: <20261222100116.76262-2-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222100116.76262-1-fangxy@xiaopeng.com>
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_020127_063555_51D0DE5E 
X-CRM114-Status: GOOD (  13.33  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ma35_nfi_ecc_check() takes the error count from the controller status
register, masks it with ECC_ERR_CNT_MASK (GENMASK(4, 0), so it reaches
31) and passes it to ma35_nfi_correct() unchecked:

	cnt = (status >> 2) & ECC_ERR_CNT_MASK;
	ma35_nfi_correct(chip, j * 4 + i, cnt, addr);
	maxbitflips = max_t(u32, maxbitflips, cnt);
	mtd->ecc_stats.corrected += cnt;

ma35_nfi_correct() fills temp_data[] and temp_addr[], 24 entries each,
from that count and then walks err_cnt of them, so a count above 24
reads both arrays past the end and uses uninitialized stack words as
correction offsets and values; the count is also recorded as corrected
bitflips, although the driver only supports BCH strengths of 8, 12 and
24.

Make ma35_nfi_correct() return -EBADMSG when err_cnt exceeds
chip->ecc.strength, and in ma35_nfi_ecc_check() count the page as
failed and return -EBADMSG instead of recording the bits as corrected.
The largest supported strength is 24, the size of the correction
tables, so an accepted count stays within the entries filled by the
register parsing.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 .../nand/raw/nuvoton-ma35d1-nand-controller.c   | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a285cd8fad6..5a4952a494e5 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -280,8 +280,8 @@ static int ma35_nand_hwecc_init(struct nand_chip *chip, struct ma35_nand_info *n
 }
 
 /* Correct data by BCH alrogithm */
-static void ma35_nfi_correct(struct nand_chip *chip, u8 index,
-			     u8 err_cnt, u8 *addr)
+static int ma35_nfi_correct(struct nand_chip *chip, u8 index,
+			    u8 err_cnt, u8 *addr)
 {
 	struct ma35_nand_info *nand = nand_get_controller_data(chip);
 	u32 temp_data[24], temp_addr[24];
@@ -303,9 +303,12 @@ static void ma35_nfi_correct(struct nand_chip *chip, u8 index,
 	} else {
 		dev_err(nand->dev, "Invalid BCH_TSEL = 0x%lx\n",
 			readl(nand->regs + MA35_NFI_REG_NANDCTL) & BCH_MASK);
-		return;
+		return -EINVAL;
 	}
 
+	if (err_cnt > chip->ecc.strength)
+		return -EBADMSG;
+
 	/*
 	 * got valid BCH_ECC_DATAx and parse them to temp_data[]
 	 * got the valid register number of BCH_ECC_DATAx since
@@ -382,6 +385,8 @@ static void ma35_nfi_correct(struct nand_chip *chip, u8 index,
 			writel(value, nand->regs + MA35_NFI_REG_NANDRA0 + offset - remain);
 		}
 	}
+
+	return 0;
 }
 
 static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
@@ -403,7 +408,11 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 			if ((status & ECC_STATUS_MASK) == 0x01) {
 				/* Correctable error */
 				cnt = (status >> 2) & ECC_ERR_CNT_MASK;
-				ma35_nfi_correct(chip, j * 4 + i, cnt, addr);
+				if (ma35_nfi_correct(chip, j * 4 + i,
+						     cnt, addr)) {
+					mtd->ecc_stats.failed++;
+					return -EBADMSG;
+				}
 				maxbitflips = max_t(u32, maxbitflips, cnt);
 				mtd->ecc_stats.corrected += cnt;
 			} else {
-- 
2.50.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
