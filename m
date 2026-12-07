Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE440606A680
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OpZUe4rv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ImoPZBJX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rgKBSk0I+GxXMbzlwZFcfAGGY3SpxFdWZCVzd6bpmj4=; b=OpZUe4rvJrPkt2lvBzwTuzIKXF
	ZwZkfwkKGWSTYEdyA9XHiX8fUhwGMyxZ60Kk7S6UOpxdACOHO880F1mr3FlVDgYuMjCmZKa+ef6U7
	95kMmNffjDpb7/GTjl2zmFFf40xITnrR0pJ/BktmnZNBjlFfkgr6OHH02UHtw4H1WYfpCDc6raIOO
	fzQ2WNYX+z5MKYitToNZCXOYlY8MtpxibBViaVs6805iA2MymBDnVBMXhDjbtuOGDdO8LxvOPSYtZ
	GsbobqJTW76+kUp7oY4iKdA8AGt6BC6bwx5fzZDYIfmOtXEQjaOfVVfBHiS6sJnLu+1wZq9yyn747
	ib0RWFfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxJ-00000005ppi-2pzp;
	Mon, 07 Dec 2026 13:40:37 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxI-00000005pob-3bQ5
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5004162148;
	Mon,  7 Dec 2026 13:40:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC171F00A12;
	Mon,  7 Dec 2026 13:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650836;
	bh=xvFouyX/n14KBLI65MysT39+hCGkkkPPFFUk9XbcNjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ImoPZBJX0GQBWx2IvWJ91ty+o7dmwctUMINcZsxwsfAykQIsxnQDE7sdoSZKSQYsK
	 CcraE+vr19RPvPqrcBNVc9+oTX7WOGE6aC3mJg4HJ70mC9GPwX1jNeLqPvOuH50JTT
	 PzJkYis8/ZsE4x2fPX6oPdY5r+XuoF1sn/MMf4QdBiGOy045PLagR/OmuOhEmRxd9/
	 6mCz7uhSdgXrH4j4zDON0RNXSpv4lAlKBJcqDsJmN6ddWj7t5eNb6yemAYE9zEqQan
	 KO2cS3bRsFeMGuHTa0eOo5jergp1hp3lHv3FdgBAuVtyPvsbMG33CgJxGZfU5IFukz
	 xT4QSIF3BcjKw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Abhishek Sahu <absahu@codeaurora.org>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] mtd: nand: qpic_common: Clear and validate last_cmd_desc before submission
Date: Mon,  7 Dec 2026 13:38:59 +0000
Message-ID: <20261207133948.3527519-7-lee@kernel.org>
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

qcom_clear_bam_transaction() resets last_data_desc to NULL but leaves
last_cmd_desc stale.  If no command descriptor is prepared for a BAM
transaction (for example after an earlier command descriptor preparation
error), qcom_submit_descs() dereferences a NULL or freed last_cmd_desc
when installing the completion callback.

Clear bam_txn->last_cmd_desc in qcom_clear_bam_transaction() and verify
it is non-NULL before submitting descriptors in qcom_submit_descs().

Fixes: 6f20070d51a2 ("mtd: rawnand: qcom: wait for desc completion in all BAM channels")
Closes: https://sashiko.dev/#/bug/linux-94a08e6e-a8e6-46e6-8946-06cefc85646a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/qpic_common.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
index 72796d612d51..19acc60c2d48 100644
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
-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
