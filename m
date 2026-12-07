Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3032E606A322
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 11:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MpdbAd+0;
	dkim=fail reason="signature verification failed" header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=6dUoE/WP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=G+Vti8Uc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=URoXnv26Znw7m9JPu1dCs2DVpJ4nkoihBYeqGyznZiU=; b=MpdbAd+0KQwWkVkqAeZrniEAZ+
	VnUk4OrpIDRo60V9Wrbi01gwzCrH491LjDIm57Y1RDWP/AS2gIp/LpYUHs2TUF9DroRwVsy7XCHO9
	2eWttn7PsVv4VexHOu4eILjqJcwTOIlWWsmqyXrll3L5ifmwG3imUnggCr1tA1mnt3VzjKdsTD8GD
	lE9pSmJ78j4wfHJepSw2q0cKJWcqL7qgubUBiLMEJkmqo+HB1+bRGzoJNOy8540Jq7SiXdytZdoZl
	5V4NLE2yCVNkqJr5jPdWuxIFMlJGG7DWKxlBx9DdWH11lRicAgeLl0OAEWzaE2F6vrD7aE2pTNiKS
	5EjFDLzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWtG-00000005Noi-2g9K;
	Mon, 07 Dec 2026 11:28:18 +0000
Received: from mail.mainlining.org ([5.75.144.95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWtE-00000005NmB-0HPi
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 11:28:17 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796642875; bh=jqQD+zTv+ZlAQbZDQtZYAJ8
	zYGA3TqZxAw+IHzTTLLg=; b=6dUoE/WPc8mplMxDdlwaknT8SR0Xx67FqSOkVaWOVTG616a/eO
	mkNQ957OnIpG1FOknwSPeVm9gss8QxjC/dDg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796642875; bh=jqQD+zTv+ZlAQbZDQtZYAJ8
	zYGA3TqZxAw+IHzTTLLg=; b=G+Vti8UcKD7m9MkmNSzWjxjlSiPgKImR82QQNSUebKZRzS88Eu
	XbygZCFErUQ/BTyuiVmLASMslJpPZO4AB00xn6Ne5mOT2oqhxGs5BdxrGNdkWn9ka4cLknUdLp0
	gB00LNm8Eex9udaAU8TG0e7L3+SfN3ZKGsG6W9acKourUa6rYNiLkPM1/iJ09IrsqXHXfek69rh
	n313lnZI1BVg0SMGhY95cfY6ywSBSm8Z3K2vh2mVDs2W8T+qUtTCu73KPdkpiCdZuSgJxRtXXsO
	KLkz6CdwubQp9KF4yPBlUAcPDYQ2t9XfD6DAmmCYhksHW7PedsWJaHyhkrDJCyyoDdA==;
Message-Instance: m=1; h=sha256:bXdvj+cw21g6i8VNf1mevZ326o2+jgFa5DiqQMWO
	Dxs=:xXHNWG+YFrSh4LbojnMFsSbaj9u85e7PUhC8QLzgxuQ=;
DKIM2-Signature: i=1; m=1; t=1796642875; d=mainlining.org; mf=PHNldG90YXVA bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHNpcmVlc2hr b2RhbGkxQGdtYWlsLmNvbT4=,PHJkdW5sYXBAaW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtl cm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+,PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+, PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQub3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHNl dG90YXVAbWFpbmxpbmluZy5vcmc+,PHJpY2hhcmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRpLmNv bT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJu ZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2Vy Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:7VB2oI93R7XzouhibCR6 6xQeAhtT1653U0lcD1cGbdIlLL+WLmCYdnW/lZUotZQ0mFgjfuCvkjzVPTrgI2RnAA==| v2-mldsa44-20261206:mldsa44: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
 AAAAAAAAABErOkg=|v2-rsa-20261206:rsa-sha256:gugn9IC37ISRtm0d7Meb/x5vA0Os 7L8uTonb7KU91+HPaOw3ltcAyl05aJSeroUUKm6OORL8EV0KoV4zrlDwjdS4sAeDsz3gRtNR SoPLZ0Bl5eKtE+FblPWgD+qj7b9jSu+9uurkvqp/YtRk7+kWdNObjO+xOFD5jNnhjrRrK5Am 48KVy7v79inVWnsgRIU5v0H6mthoshezVaoKJZ+FB9+R0RD9yOpZJ2Zd8g6WgcK6mIk+LMNx vCfnL2Gix0zzRndmmt+B4Ac9TXeVX0Ydvti9hjY6OTDrprMrJX5qdEy7U8zlAukOG3T6E23f FFsRw2rqLb5SQTDJQ3F0mTTg9Q==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 14:27:51 +0300
Subject: [PATCH v2 2/2] dmaengine: bam_dma: Add support for immediate
 commands
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-qcom-bam-dma-immediate-v2-2-a34c1063100f@mainlining.org>
References: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
In-Reply-To: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nickolay Goppen <setotau@mainlining.org>, dmaengine@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-mtd@lists.infradead.org, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796642873; l=1986;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=6Z1pAtL33pINpVoSQX/Y/4UrBCzh22HKIC8hBVqI7A4=;
 b=1OwXGhyfht382/7Llzq9BzzLPtKW+1ZY1l+uxZ9Le+EfP0Xe5uH8xGbm0usbwmUeGz4YE7sem
 SQ6VNEqB29wB382NVuDYqSg3Kbn78vfKdBcs071D3RrNSJk+YWYCkXG
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_032816_118545_7E12379D 
X-CRM114-Status: GOOD (  10.14  )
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

From: Sireesh Kodali <sireeshkodali1@gmail.com>

Immediate (IMM) descriptors, supported by BAM-NDP, do not generate any
data transfers or register configuration: they are supplied to the
peripheral as is, and the peripheral parses their fields itself. The
IPA v2.x block uses them to send commands from the AP to the IPA
microcontroller over BAM.

Handle them like the regular BAM command elements: when the client sets
the driver-private BAM_DMA_PREP_IMM_CMD flag (see
include/linux/dma/qcom_bam_dma.h) in the preparation flags, set the
DESC_FLAG_IMM hardware descriptor flag.

Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/dma/qcom/bam_dma.c       | 3 +++
 include/linux/dma/qcom_bam_dma.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 7e2cd8261588..c83569e07395 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -60,6 +60,7 @@ struct bam_desc_hw {
 #define DESC_FLAG_EOB BIT(13)
 #define DESC_FLAG_NWD BIT(12)
 #define DESC_FLAG_CMD BIT(11)
+#define DESC_FLAG_IMM BIT(8)
 
 struct bam_async_desc {
 	struct virt_dma_desc vd;
@@ -715,6 +716,8 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 		do {
 			if (flags & BAM_DMA_PREP_CMD)
 				desc->flags |= cpu_to_le16(DESC_FLAG_CMD);
+			else if (flags & BAM_DMA_PREP_IMM_CMD)
+				desc->flags |= cpu_to_le16(DESC_FLAG_IMM);
 
 			desc->addr = cpu_to_le32(sg_dma_address(sg) +
 						 curr_offset);
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index a97ccb790cda..0f76b04c7584 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -91,4 +91,5 @@ bam_prep_ce(struct bam_cmd_element *bam_ce, u32 addr,
  * format of the control words is controller specific.
  */
 #define BAM_DMA_PREP_CMD	BIT(30)
+#define BAM_DMA_PREP_IMM_CMD	BIT(31)
 #endif

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
