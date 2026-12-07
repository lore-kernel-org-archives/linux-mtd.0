Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BB2606A697
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRj6C0UJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPirjG+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6m7pxdkOBNGEVjd4yj8/qYixUv8FVTWFc9hAnz7yzbk=; b=eRj6C0UJObemChxy/VcTN/OPxs
	xwFwNeKOYzCxCcZeaKzNJnm67booXaulelmxLmCepio7PTwVbNwmQPL2Eg4Z4uV52rP/aNRN9FEVr
	cR48Qvz0lb2clGdQHgKaTObsiTPlG52aXnFwoVco6zDWzfadRqyB6ZW3oheAEN4xAVH0kUkXeuKSe
	J1ZInUfgaX5WnfyppxY0IUIQyz64JNoBho7RbRRQKsG0kOQUQAbCc5LNYIO98OzQZextZiCuSi6lZ
	9pcAhcxzLwWK8S3qcUgLBt3WNkNmMbbs67RwjTHgm801AqbUE8nP1BQbugpd+2lCcpAsteTV9g/8j
	47fPGEZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxe-00000005q36-0G5B;
	Mon, 07 Dec 2026 13:40:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYxc-00000005q2D-1VdD
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 13:40:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2202843225;
	Mon,  7 Dec 2026 13:40:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE851F00A11;
	Mon,  7 Dec 2026 13:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650856;
	bh=cEuwPwG6rsrQywvmKX6oGkftxjWdKrkK7G4PIdxWcF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lPirjG+WL0DbUjOFI5qf1famqL0NISfQRaDCETTzHVFbKOpn4H2TtTHWR72ky+p8m
	 LS1SP1XoVSbSwWnEg5MqNvH6EXjNO2W4gxLFp6J6dmakrmOj9YiFjfF99IeuHcKrUq
	 IXSvW0zNd4VDu/xrpDwnIbfFO6vNAyxgGdv3N2RPAVPxN4IwM+JrOgRS/RoLdRS1AD
	 1VHeHsRIgpbbxohvp/pARoL73WUD+fBBYFHncDqTRtVamShneb8uyFHIkQ3EFsO645
	 byuyrlVg0AedVpP60bLKGGhloyLoLNntL+avf6hg6mUgIP2TfYcZEt6dRQVezkiF5V
	 0OxandY85TKsQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>,
	Viresh Kumar <vireshk@kernel.org>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	David Woodhouse <David.Woodhouse@intel.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] mtd: rawnand: fsmc: Reinitialise completion and sync DMA on timeout
Date: Mon,  7 Dec 2026 13:39:02 +0000
Message-ID: <20261207133948.3527519-10-lee@kernel.org>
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

host->dma_access_complete is initialised once during probe and never
reinitialised in dma_xfer(), and timeouts call the asynchronous
dmaengine_terminate_all().  A late completion callback after a timeout
can leave dma_access_complete signalled so the next dma_xfer() returns
immediately and unmaps an active DMA buffer.

Call reinit_completion(&host->dma_access_complete) before preparing each
transfer and use dmaengine_terminate_sync() on timeout.

Fixes: 4774fb0a48aa ("mtd: nand/fsmc: Add DMA support")
Closes: https://sashiko.dev/#/bug/linux-836e69de-023a-4bd2-8b41-03e05feb8137
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/fsmc_nand.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/fsmc_nand.c b/drivers/mtd/nand/raw/fsmc_nand.c
index 31db23593ff2..4d58ed7ad809 100644
--- a/drivers/mtd/nand/raw/fsmc_nand.c
+++ b/drivers/mtd/nand/raw/fsmc_nand.c
@@ -514,6 +514,8 @@ static int dma_xfer(struct fsmc_nand_data *host, void *buffer, int len,
 		dma_dst = dma_addr;
 	}
 
+	reinit_completion(&host->dma_access_complete);
+
 	tx = dmaengine_prep_dma_memcpy(chan, dma_dst, dma_src, len, flags);
 	if (!tx) {
 		dev_err(host->dev, "device_prep_dma_memcpy error\n");
@@ -537,7 +539,7 @@ static int dma_xfer(struct fsmc_nand_data *host, void *buffer, int len,
 	wait_for_completion_timeout(&host->dma_access_complete,
 				    msecs_to_jiffies(3000));
 	if (time_left == 0) {
-		dmaengine_terminate_all(chan);
+		dmaengine_terminate_sync(chan);
 		dev_err(host->dev, "wait_for_completion_timeout\n");
 		ret = -ETIMEDOUT;
 		goto unmap_dma;
-- 
2.56.1.915.g69d5ec7298-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
