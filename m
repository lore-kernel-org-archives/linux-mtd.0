Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CD5606A329
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jTkLqFBe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko8uSupQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OlOFOZ+2TDEnt/gjSZUav0TYgaBGaJK4APspMD1ulcU=; b=jTkLqFBeGz0P8dP/mS/cKJ57wm
	UMOf+IOJu+vS1Tuev7C5Og0xP7tnaicv2deD3BJkkLShEVmBi7vurDCytIww7LasYNG0XRznzR/bI
	/4vAcVtz4Cxc/cABu1Ish7BB3JX+r0dh8YjlQ9+YlgY8LWR3s825qeuKBI9fVEIcJEtIWKi8WuPLJ
	ZKCD1Xz+n3UZt4Oq199NPRUsPA9LUwRAJ5A6m7/z1+kfgXyJI46AuFCanMHwJKtTZS3yES/EFYpjk
	dDLekc3QQWX/nHHlHPpq96zB/Odd9XWA5G2j6ODb+EVhlb1uaPVK4RGUZJUO1/b6l9pZLQQaDTKYm
	wk2sK0WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctV-0000000Ev3Z-3CXq;
	Thu, 10 Dec 2026 12:05:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctU-0000000Ev3H-1wuM
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD9DF627BE;
	Thu, 10 Dec 2026 12:05:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081DA1F00A04;
	Thu, 10 Dec 2026 12:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904303;
	bh=glp22Ir1bdRlPJ8yrdkpmtu3qDF1v7AQGcsB7GbekM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ko8uSupQMEJ3VnCCxuyJdi1IFnOigp+SMGqkFLktV0FSJ95QhNwYPjHYzJ/PQjFF4
	 mUL4PgCydpDpnVcjsUofaxP5/g5XRjPQpsPKVUbrIjWCg5RzH+mictbXuqA6eo+X+C
	 MpndGZpzXUKuS8j4SEg0yNLq/i83fXmDeZQ/IfYxlT7MyFD4wznOfzB49Bm8mYLQ+t
	 bdKgJKN6Plj3XJz9yP74J655YwS5/AirBWl1KAJVQd280NY+CfdQeGFyLacKVfUofc
	 G4DiAVTWZ9OxwifZYlxWqmsYAlntRK1WWptOHV715XAGmUTK9TZYcLlx4vn36NgHBz
	 dcXG+w1RyRV/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Abhishek Sahu <absahu@codeaurora.org>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 06/10] mtd: nand: qpic_common: Clear and validate last_cmd_desc before submission
Date: Thu, 10 Dec 2026 12:03:30 +0000
Message-ID: <20261210120417.2190495-7-lee@kernel.org>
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

qcom_clear_bam_transaction() resets bam_txn counters without clearing
bam_txn->last_cmd_desc, and qcom_submit_descs() unconditionally
dereferences bam_txn->last_cmd_desc to assign its callback and
callback_param fields.  If a previous command preparation failed or no
command descriptors were prepared, bam_txn->last_cmd_desc is either NULL
or a dangling pointer to a freed DMA descriptor.

Clear bam_txn->last_cmd_desc in qcom_clear_bam_transaction(), validate
it in qcom_submit_descs() before submitting descriptors, and retire any
prepared or issued BAM descriptors via dmaengine_terminate_sync() on
error before unmapping and freeing desc_list.

Fixes: 6f20070d51a2 ("mtd: rawnand: qcom: wait for desc completion in all BAM channels")
Closes: https://sashiko.dev/#/bug/linux-c07dc07f-2d62-4aa9-bb68-15be9b7e158e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Call dmaengine_terminate_sync() across BAM channels on submission
   error before resetting descriptors
 - Update the commit message to match nand/next callback assignment
 drivers/mtd/nand/qpic_common.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
index 72796d612d51..5718ecf67d83 100644
--- a/drivers/mtd/nand/qpic_common.c
+++ b/drivers/mtd/nand/qpic_common.c
@@ -88,6 +88,7 @@ void qcom_clear_bam_transaction(struct qcom_nand_controller *nandc)
 
 	memset(&bam_txn->bam_positions, 0, sizeof(bam_txn->bam_positions));
 	bam_txn->last_data_desc = NULL;
+	bam_txn->last_cmd_desc = NULL;
 
 	sg_init_table(bam_txn->cmd_sgl, bam_txn->cmd_sgl_nitems);
 	sg_init_table(bam_txn->data_sgl, bam_txn->data_sgl_nitems);
@@ -578,6 +579,11 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 			if (ret)
 				goto err_unmap_free_desc;
 		}
+
+		if (!bam_txn->last_cmd_desc) {
+			ret = -EINVAL;
+			goto err_unmap_free_desc;
+		}
 	}
 
 	list_for_each_entry(desc, &nandc->desc_list, node)
@@ -592,13 +598,8 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 		dma_async_issue_pending(nandc->cmd_chan);
 
 		if (!wait_for_completion_timeout(&bam_txn->txn_done,
-						 QPIC_NAND_COMPLETION_TIMEOUT)) {
-			/* Retire every issued pipe before unmapping its buffers. */
-			dmaengine_terminate_sync(nandc->tx_chan);
-			dmaengine_terminate_sync(nandc->rx_chan);
-			dmaengine_terminate_sync(nandc->cmd_chan);
+						 QPIC_NAND_COMPLETION_TIMEOUT))
 			ret = -ETIMEDOUT;
-		}
 	} else {
 		if (dma_sync_wait(nandc->chan, cookie) != DMA_COMPLETE) {
 			dmaengine_terminate_sync(nandc->chan);
@@ -607,6 +608,12 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 	}
 
 err_unmap_free_desc:
+	if (ret && nandc->props->supports_bam) {
+		dmaengine_terminate_sync(nandc->tx_chan);
+		dmaengine_terminate_sync(nandc->rx_chan);
+		dmaengine_terminate_sync(nandc->cmd_chan);
+	}
+
 	/*
 	 * Unmap the dma sg_list and free the desc allocated by both
 	 * qcom_prepare_bam_async_desc() and qcom_prep_adm_dma_desc() functions.
-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
