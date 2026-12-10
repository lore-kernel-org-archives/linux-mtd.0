Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE60C606A330
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 21:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VnmgM0rm;
	dkim=fail reason="signature verification failed" header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=mxLQBfbD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=kwK9yOTe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A/kKcHKxRg21UxRz+elHQvJRRyottVHO45I/u4zOblk=; b=VnmgM0rmWmiJi9tHIkIxKq9ZtS
	+l/XTNnjY5C4db9c5i4A9Wh1Id5tXlILo3Cav3fUBQUPMit25BVWSmtPnj4yCQtyZIPccNfhPNqCA
	wtHjKVURylDiLrRQqw45OAE8Kc9TQ06JEQKbjIBq5e9PjDXFUuNdpd0lgv8z4+fILFC+h6HqkCXSo
	6IMGJAmnsFaA2w3fWwie7/Lr2wrFZjDrSo5WLRQzJeMbKdqxzbtQv/FYVoCuTh5zG47VbKjywrINE
	XKIcU1vHBaCnNbeAk3OLtD9kBze0fBNAdpiQBA5yBps1VO32Pi10QlHLk5oZB7je1CUNN2Wbecr2g
	CKa3KTOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblS7-0000000Gers-2xSs;
	Thu, 10 Dec 2026 21:13:23 +0000
Received: from mail.mainlining.org ([5.75.144.95])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblS4-0000000GerG-0bY3
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 21:13:22 +0000
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937191; bh=kRQBU7u3VD27TikzddbbLTC
	6dgIE86N+JrMR4B+8XKk=; b=mxLQBfbDYLR4ndVegTrIf8dzEOWSD+Sx7cuSB05GFQ6ctRWHWa
	VuU05sy+KbiatDFfTaDZBjjHaeW38bVAQPBA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937191; bh=kRQBU7u3VD27TikzddbbLTC
	6dgIE86N+JrMR4B+8XKk=; b=kwK9yOTeTA9ESpCmEXCsFNuxsUnZo6q1SwGFx5tdWv2H+p0Mks
	+8Uttl7NVXDO9i3nZSX2FU5K+cYEST3Nb+5BAHButljETMOQQ6AZsCJRQpPc2pikxme4swZUrYr
	j0WkNZSxUVg9Nw42558FmQxUiqDb7NvmbwZGGzFXgBqDM6rWygXdRWOtf6ofL2fqnMPw/MlRKpT
	L0O+6hCSQEM3eSk1GUn0lD+pxi57obAlyMbg3rMrFXoqdnwPzN3+bDiyo8mtSSpO/CmP6kTnpuo
	7i+hYKPYy6mRs8VREYiDxhlQ3kekUharOvfSSJKFTkJ/hWshYdvdyW43idGcdX3uK9A==;
Message-Instance: m=1; h=sha256:tued2WEJw7SFUiWW52wQOQLKMPsRK8lPikbm0SsR
	jGA=:LGy/XTp3HUmBEKJ7CfKLvlNHYwOdYbcr5R+n8JSmrgQ=;
DKIM2-Signature: i=1; m=1; t=1796937191; d=mainlining.org; mf=PHNldG90YXVA bWFpbmxpbmluZy5vcmc+; rt=PG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+,PHJkdW5sYXBA aW5mcmFkZWFkLm9yZz4=,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PHZrb3VsQGtlcm5lbC5vcmc+, PHNraGFuQGxpbnV4Zm91bmRhdGlvbi5vcmc+,PGxpbnV4LW10ZEBsaXN0cy5pbmZyYWRlYWQu b3JnPg==,PGNvcmJldEBsd24ubmV0Pg==,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHJpY2hh cmRAbm9kLmF0Pg==,PHZpZ25lc2hyQHRpLmNvbT4=,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5v cmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWRvY0B2Z2VyLmtl cm5lbC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s= v2-ed25519-20261206:ed25519-sha256:nDtifc/jRvaTYYjtPjDqglRgzXZ3mficLrjJSq1J k0Xo3dfd1lX7DJIqXCQNWw6NGbokl0f3HU8VE+1JdVJwCQ==|v2-mldsa44-20261206: mldsa44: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| v2-rsa-20261206:rsa-sha256:iC4aWS1X04oQFD3FTh8x6CZTXEG+ZTSGWBrYPkR2wCz+OFr0
 j7JK2mZGfoZv4U+IdzK1KfPwEcpXc8FeBjtH+YWqd5spKco9okZkSGjDRfHLXJqFwNdMYbbO RYIYpn+anhdGOoL9bcjDHZh7x3cfXefkOFc0jwStHDvOydVibIG5rTStAl6FeDFj0XLWZi+B vbmRG8zT7p96BuGEqEVjmXgS+B1P5mUJdmnWusgwmRCnGL41CkJhPlTo+9P+9t8Cixz8nxha pvj/7GWPcNYTB6OgiqHGHiTL+f3yH0XvJt8EtAyXAYG2C80i0upqnQ54WwTNZF3RsmJQimP5 a2qenQ==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:13:07 +0300
Subject: [PATCH v3 2/3] mtd: nand: qpic: use the bam_dma control-word
 preparation flag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-qcom-bam-dma-immediate-v3-2-16e37f15a672@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937189; l=1290;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=LGy/XTp3HUmBEKJ7CfKLvlNHYwOdYbcr5R+n8JSmrgQ=;
 b=xuQaa4h4Fg0URFqDn48LTUnSUUcliP+daqnP4xVk/B5twcsCb+3X+jqS0U1LqxCBPq+BA4aAB
 LP8bblHdTegCj/FsKKx/dpBwC6mRHhydkTGFnZ3tweDq7NJsGvlJlWo
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_131320_207843_06B71912 
X-CRM114-Status: UNSURE (   9.41  )
X-CRM114-Notice: Please train this message.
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

Switch the qpic NAND driver from the generic DMA_PREP_CMD flag to
BAM_DMA_PREP_CMD, the driver-private flag bam_dma defines for its
control words.  The flag is passed through dmaengine_prep_slave_sg()
unchanged and is interpreted by the bam_dma driver only.

No functional change.

Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/mtd/nand/qpic_common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
index e97043b866d2..c7f02fbc6bfa 100644
--- a/drivers/mtd/nand/qpic_common.c
+++ b/drivers/mtd/nand/qpic_common.c
@@ -279,7 +279,7 @@ int qcom_prep_bam_dma_desc_cmd(struct qcom_nand_controller *nandc, bool read,
 
 		if (flags & NAND_BAM_NWD) {
 			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
-							  DMA_PREP_FENCE | DMA_PREP_CMD);
+							  DMA_PREP_FENCE | BAM_DMA_PREP_CMD);
 			if (ret)
 				return ret;
 		}
@@ -574,7 +574,7 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 
 		if (bam_txn->cmd_sgl_pos > bam_txn->cmd_sgl_start) {
 			ret = qcom_prepare_bam_async_desc(nandc, nandc->cmd_chan,
-							  DMA_PREP_CMD);
+							  BAM_DMA_PREP_CMD);
 			if (ret)
 				goto err_unmap_free_desc;
 		}

-- 
2.56.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
