Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D62606A334
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZRvSpw13;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ggq1j7hn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rTglOvz+8xpA2tKgnL2TBysBP4WNI2FtoVu4yeYXICI=; b=ZRvSpw136Yan7WxVT4A/cwbRNe
	vmW17sslQ9T4awyUhc2WaZ/0UxLQnE8eDqj0UNLY4fIfE811AYI/ESmuHOyY8YAfxS9Zk1b5RdJbq
	yQmNuMH4+ptri0lbEjrWSbNv2enxOHuz6mEcQ6p1Eos1/QE8PMXKRXngZsMxilql/LzXjNd3c/cRo
	fWX4qs2Vi3LqvRZEdcSB4Uu36tLouPTEp6Bv6t6XM1NmXVx7poTwX2HutuT7Ip0SqXs3qMXiq6KEY
	cVOCovEWYCMfB1dDCcIhcQTct4EDBrHSm3spDmi+mwn1geld1IxGH5FH2j2bgwChPqAJy37kRepjM
	LvnPwPOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgT-0000000AKmI-27Y7;
	Tue, 22 Dec 2026 10:01:29 +0000
Received: from out28-122.mail.aliyun.com ([115.124.28.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwgQ-0000000AKj3-2kdb
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:01:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933680; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=218i03rmUEg5epxDuDVKGOJKTDjTh+Nd/AlwaBDG+gg=;
	b=ggq1j7hnlYDwL/7kdwjV7O4ckj7KQo6Lcfxpsukl8k7esAkJM7V17Fi9qfs2xrWfLF0DXIxw194zK76yVNdiC8eBoC9R8dCrtDtRv+GTxkwaDK9Wg308Naj20a2GH16OKcvtIU0mhEkdFqPv9/3duxuBgBZZHFN/dtT5T3oc2lQ=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04436344|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00435553-6.99049e-05-0.995575;FP=18326245828818175203|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTWGPV4_1797933679;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTWGPV4_1797933679 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:01:20 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH 2/2] mtd: rawnand: nuvoton: reject invalid BCH error addresses
Date: Tue, 22 Dec 2026 18:01:16 +0800
Message-ID: <20261222100116.76262-3-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222100116.76262-1-fangxy@xiaopeng.com>
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_020126_996332_AB2BB239 
X-CRM114-Status: GOOD (  16.16  )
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

ma35_nfi_correct() takes the error byte address straight from the
controller (NANDECCEAx & 0x07ff, up to 2047) and only classifies it by
position.  An address in the padding between the three redundancy bytes
and the parity code, or at or past ecc.size + padding_len, is not a
byte of the codeword, yet the code still folds it into the parity
offset below:

        corrected_index -= (chip->ecc.size + padding_len - parity_len);

        offset = (readl(nand->regs + MA35_NFI_REG_NANDRACTL) & 0x1ff) -
                (parity_len * chip->ecc.steps) +
                (parity_len * index) + corrected_index;

The subtraction underflows for an address in the padding gap.  For BCH
T12 (512-byte field, padding_len 32, parity_len 23), address 515
makes corrected_index wrap to 0xfffffffa.  The subsequent offset
calculation can then wrap to an unrelated OOB offset, causing the
read-modify-write to corrupt a byte outside this field's parity area.

An address past the codeword end remains large: with BCH T8, four
steps and a 64-byte OOB area, address 0x7ff gives offset 0x61f,
past the 0x600 bytes available after NANDRA0 in the 0x1000-byte
register window.

Check all the addresses of the step before applying any correction,
and return -EBADMSG for such an address, so no bit is corrected with a
bogus offset and the read is reported as failed.  Also correct the
comment in the same branch: the last parity code is at field size +
padding size - 1, not at field size + padding size.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 5a4952a494e5..91628fb20ac0 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -343,6 +343,17 @@ static int ma35_nfi_correct(struct nand_chip *chip, u8 index,
 	/* pointer to begin address of field that with data error */
 	addr += index * chip->ecc.size;
 
+	/* validate all error byte addresses before correcting */
+	for (i = 0; i < err_cnt; i++) {
+		u32 corrected_index = temp_addr[i];
+
+		if (corrected_index >= chip->ecc.size + padding_len)
+			return -EBADMSG;
+		if (corrected_index >= chip->ecc.size + 3 &&
+		    corrected_index < chip->ecc.size + padding_len - parity_len)
+			return -EBADMSG;
+	}
+
 	/* correct each error bytes */
 	for (i = 0; i < err_cnt; i++) {
 		u32 corrected_index = temp_addr[i];
@@ -363,7 +374,8 @@ static int ma35_nfi_correct(struct nand_chip *chip, u8 index,
 			 * for wrong parity code in redundancy area
 			 * ERR_ADDRx = [data in field] + [3 bytes] + [xx] + [parity code]
 			 *                               |<--     padding bytes      -->|
-			 * The ERR_ADDRx for last parity code always = field size + padding size.
+			 * The ERR_ADDRx for the last parity code always =
+			 * field size + padding size - 1.
 			 * The first parity code = field size + padding size - parity code length.
 			 * For example, for BCH T12, the first parity code = 512 + 32 - 23 = 521.
 			 * That is, error byte address offset within field is
-- 
2.50.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
