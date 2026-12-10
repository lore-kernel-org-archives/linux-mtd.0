Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED92606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 21:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CFvBTFm6;
	dkim=fail reason="signature verification failed" header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ejvuoxwT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=HL/Tiace
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2vLIcjgkxlv+vLS/SX2LDSSy6WBy0RNn6MOPy0hJdKo=; b=CFvBTFm6bAlipv/UUfS7+4Tg+B
	CFIEJ+RPoepiPLNvHXVzvwWdBRxz6OzeWGxeabL/4z3gCDRwDqK2AH0JyNPlTg9aaeQA26686VxRu
	dMPJzTayKwb6FDSLIi6026+T0Z1DusqLV6R12NuTB0vMQb8GeumG/YcVgEd5aALBbUKAzgkv8EZrR
	KqzJ5QYnzbFqIrLMUsNPX4BLS6cF80+X5wqlzJxHW8+x4LNPN2BkgmD/nu9dgr7Nhr1+1kcq3dM9y
	Ec3e0S2Ty+MJznpJRF+JaUXj/d73mDXv4tiPnXDYVELqpD1Qu3SNU19CmsueKgmGEelHqpQWeQEiR
	4Qorm5Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblSm-0000000Gf3v-1ySi;
	Thu, 10 Dec 2026 21:14:04 +0000
Received: from mail.mainlining.org ([5.75.144.95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblSi-0000000Gf20-1pDm
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 21:14:02 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937191; bh=WvrdbEdRJNRS2pY0kOlYbW+
	do9vV46lMA1sx20+bFSg=; b=ejvuoxwTgVcZfSoSPgHmiMAukxTnV7Q6IR+i4w+aDpGdMFqjRe
	SmXgkcsDXKc2v5LdG33rX8RsRh1CAkdTr2BA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937191; bh=WvrdbEdRJNRS2pY0kOlYbW+
	do9vV46lMA1sx20+bFSg=; b=HL/TiaceFOBUXIm7aLRmnfd+j+B8eHPzyg6IoZ5xa9YkLZKnCT
	G0aRDw0ujnSvSpLODQsxnHeO6YxCoS1dM1Z/N+6azOsVazsUJJlwCwMnyU45EWs1ZdFqFXpuVOu
	mkfuK0aKKsE/6jq69wmFEFsqUz/TA1qFvWNbZp7iR1p/Be4fUvrbBM4bWlf3mcSYhYLR9ikp+P3
	oIOW1AMTicqxZizycwkfhTyTltzOqcb2CUNIl1lHqC6719/UEFgHrQlNpSROuxHdSRjna/2NTij
	Vyg5LMR5eR3RcR1K17AcqaktNt8m7lD92469zvqZT1xSzpoOJ3KiCcdogfCrUCqwZ+Q==;
Message-Instance: m=1; h=sha256:6Wf05uiWLrLIGkzPVDJwItbshrzMhWHJVtGCnQlB
	lt0=:CDbsYECVPhUuJ55dCsrySAJarlEPNSwsoFMsGKMpsy0=;
DKIM2-Signature: i=1; m=1; t=1796937191; d=mainlining.org; mf=PHNldG90YXVA bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHJkdW5sYXBA aW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+, PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+,PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQu b3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHJpY2hh cmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRpLmNvbT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5v cmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtl cm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s= v2-ed25519-20261206:ed25519-sha256:INcN2Q3++LdJ3r0jbq0jpVLcAsJvyp5SmHAHWSZ5 nUJ4fTAST8lJlzoZCS9M66CmjTnk08wiGOa8q9RM3QXaDw==|v2-mldsa44-20261206: mldsa44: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| v2-rsa-20261206:rsa-sha256:LGzLkPVh9mFrXAXPWP+coJQopHzWFzkDxNhhEwk3UXiu0LRv
 viPCZvtxMh/+wxh44RNkwB6zpaJ/LyV/u+/8xE2TZMnbgCzs70Ms0oTwd3S1oD5LQ3i4/cRs cGFWK9eZEwDfr/jEc2/QZRgf1onJd6FmL8zhjvVyv4xo8c2serOKecQX3+pY5cMtRJoih998 vVHDyep5TgJEJDz+dVhW43shmMKLYCQGzsGyqqhmQpExjGuadKSjNshAF197meCdBAoaCfc2 dtlzs3k5oH6yxdYxzgJPrgMe1numOX9OnciM+i8VIpebMiO7Vtnj4iVBPTq3u/C7K9yvE+0M WCuihw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:13:06 +0300
Subject: [PATCH v3 1/3] dmaengine: bam_dma: move the control-word flag into
 a vendor range
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-qcom-bam-dma-immediate-v3-1-16e37f15a672@mainlining.org>
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nickolay Goppen <setotau@mainlining.org>, dmaengine@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937189; l=4250;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=CDbsYECVPhUuJ55dCsrySAJarlEPNSwsoFMsGKMpsy0=;
 b=sCfa70TRPWrIeKGKNmskG1lc6KJAfOdN+PINxg6T1Hej59KvEKJRohMpf9LwK/X5FKKLqTlg8
 WOJpNmMdXwaBJjJQFpPfLQMe2l4xpXlGZyULLKahUlhekrdWVJ98GU7
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_131400_484234_B7008E06 
X-CRM114-Status: GOOD (  18.88  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bam_dma driver takes preparation flags telling it that the buffers
passed to the DMA engine API carry control words - BAM command elements
used for register reads and writes - instead of data to move.  This is
currently signalled with the generic DMA_PREP_CMD flag, which has a
single user in the tree (the qpic NAND driver), forcing the whole
dmaengine API to be aware of a Qualcomm-specific concept.

Add DMA_PREP_VENDOR to enum dma_ctrl_flags to mark the start of the bit
range reserved for vendor-specific preparation flags, and define the bam
flag there as BAM_DMA_PREP_CMD in the driver-private header
include/linux/dma/qcom_bam_dma.h, following the approach used by mxs-dma
(see include/linux/dma/mxs-dma.h): private control flags are passed
through dmaengine_prep_slave_sg(), which forwards them unchanged, and
are interpreted by the controller driver only.

Accept both DMA_PREP_CMD and BAM_DMA_PREP_CMD for now: the qpic NAND
driver is switched to the new flag next, and the generic flag is dropped
after that.

No functional change.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/dma/qcom/bam_dma.c       |  3 ++-
 include/linux/dma/qcom_bam_dma.h | 13 +++++++++++++
 include/linux/dmaengine.h        |  7 +++++++
 3 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..470a6c1e555f 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -28,6 +28,7 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
+#include <linux/dma/qcom_bam_dma.h>
 #include <linux/dmaengine.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
@@ -712,7 +713,7 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		unsigned int curr_offset = 0;
 
 		do {
-			if (flags & DMA_PREP_CMD)
+			if (flags & (DMA_PREP_CMD | BAM_DMA_PREP_CMD))
 				desc->flags |= cpu_to_le16(DESC_FLAG_CMD);
 
 			desc->addr = cpu_to_le32(sg_dma_address(sg) +
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index d9d07a9ab313..97e136a8d59a 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -7,6 +7,8 @@
 #define _QCOM_BAM_DMA_H
 
 #include <asm/byteorder.h>
+#include <linux/bits.h>
+#include <linux/dmaengine.h>
 
 /*
  * This data type corresponds to the native Command Element
@@ -79,4 +81,15 @@ bam_prep_ce(struct bam_cmd_element *bam_ce, u32 addr,
 {
 	bam_prep_ce_le32(bam_ce, addr, cmd, cpu_to_le32(data));
 }
+
+/*
+ * The BAM DMA engine, like the mxs DMA engine (see include/linux/dma/
+ * mxs-dma.h), can pass control words to a peripheral instead of moving
+ * data.  These control-word preparation flags are private to the bam_dma
+ * driver: clients pass them to dmaengine_prep_slave_sg(), which forwards
+ * them unchanged, and only the bam_dma driver interprets them.  They are
+ * defined starting from DMA_PREP_VENDOR, the bit at which the generic API
+ * reserves space for controller-specific preparation flags.
+ */
+#define BAM_DMA_PREP_CMD	DMA_PREP_VENDOR
 #endif
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 805668fbe437..74166a8bb289 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -200,6 +200,11 @@ struct dma_vec {
  *  transaction is marked with DMA_PREP_REPEAT will cause the new transaction
  *  to never be processed and stay in the issued queue forever. The flag is
  *  ignored if the previous transaction is not a repeated transaction.
+ * @DMA_PREP_VENDOR: marks the start of the bit range reserved for
+ *  vendor-specific preparation flags.  A controller driver that needs
+ *  flags interpreted only by itself should define them in its own header,
+ *  starting from this bit; they are passed through
+ *  dmaengine_prep_slave_sg() and friends like the generic flags.
  */
 enum dma_ctrl_flags {
 	DMA_PREP_INTERRUPT = (1 << 0),
@@ -212,6 +217,8 @@ enum dma_ctrl_flags {
 	DMA_PREP_CMD = (1 << 7),
 	DMA_PREP_REPEAT = (1 << 8),
 	DMA_PREP_LOAD_EOT = (1 << 9),
+
+	DMA_PREP_VENDOR = (1 << 24),
 };
 
 /**

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
