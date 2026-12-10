Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC007606A325
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 12:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eeE3iihS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGj+0D1U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AP2fhGSl2AAVcjy6o1Q112pSupKOHm2wixS0S/6WFMA=; b=eeE3iihS7YR5ows5s4llGoLih7
	Ql1+ONxHvehEsF5zOoHxLX24G2zPEfckhQbEV/EMYjxBmxIGlfjLb3PdJDnvpx489GC7UuENfJFcN
	6iZ4791T7kXe0+tEmIruTyFxyhF4p7lKbYRbgN61QGWkFQ4PYDoMnga5v5ChLPwLGoYAl0SCQVjpZ
	1d2Gj+AUKMTIrGOGfNeau9QHYFszKRJ9ONFnAFTdXk4wJi21RShPf+YudLy37Iwq76QidZ0O6Hncj
	SQodepdLtfTts8AgaiSf7eQg5OuIu42pyjjQlDD2+zvtDuEuaVqjKfTHlzDRdxVW8zIhJ8BrVjFyl
	TwKlHY2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctp-0000000EvNw-2Zju;
	Thu, 10 Dec 2026 12:05:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbctn-0000000EvLq-170C
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 12:05:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2EC86279B;
	Thu, 10 Dec 2026 12:05:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0471F0092B;
	Thu, 10 Dec 2026 12:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904322;
	bh=faGcxTx2Acy15HdyMOz5i/k7y2rAJtQOIlHQ4dY+FkE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=lGj+0D1U4ZGuJBCFvqBlRkp9tCeqE1y6HXVPSRwGFKoY3pUH9imaPpyqzGs+2a+i4
	 kj0Eh+vn4lrNNM9HEYDTk9v+RWCsdWOa5iVjz4hDU4yFWywjiywSNIQTzFYTXoC8EU
	 MhKLnodSEZP0oD5yte2sFEBEB9vsS20TAzgYgCzw0CZW/RTRUOSbO2Yz/Sd9F1nUuw
	 0WlEFte/atAVNfXS5kZMdYGvgSerntMyw6yvJjLXEkarF7ds1F9kp5dTsTCPQAgVhS
	 VLPQBAdNXaRXlBU72MpOorHMHbJnfia0hfx6r8L7NADKOfm7HLgW4VRg6IyhsqgBvH
	 OXunvzccKmmOw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 09/10] mtd: rawnand: fsmc: Remove unreachable DMA support
Date: Thu, 10 Dec 2026 12:03:33 +0000
Message-ID: <20261210120417.2190495-10-lee@kernel.org>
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

Since commit a1b1e1d5bdfe ("mtd: nand: fsmc: finally remove
fsmc_nand_platform_data"), nothing assigns host->mode, leaving it
permanently zero-initialised.  Because USE_DMA_ACCESS is 1, all DMA
channel allocation, teardown, and transfer paths (including dma_xfer()
and its buggy timeout handling) are unreachable dead code.

Remove the unused DMA support, struct fields, helper functions, and
header includes.

Fixes: a1b1e1d5bdfe ("mtd: nand: fsmc: finally remove fsmc_nand_platform_data")
Closes: https://sashiko.dev/#/bug/linux-d6a37497-5e14-4d6e-93be-d59017c837c9
Suggested-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Replace the DMA mapping fix with removal of the unreachable DMA
   support as suggested by Miquel Raynal
 - Drop the Stable tag and add Suggested-by
 drivers/mtd/nand/raw/fsmc_nand.c | 181 +------------------------------
 1 file changed, 5 insertions(+), 176 deletions(-)

diff --git a/drivers/mtd/nand/raw/fsmc_nand.c b/drivers/mtd/nand/raw/fsmc_nand.c
index 31db23593ff2..8de81dd275c4 100644
--- a/drivers/mtd/nand/raw/fsmc_nand.c
+++ b/drivers/mtd/nand/raw/fsmc_nand.c
@@ -14,11 +14,7 @@
  */
 
 #include <linux/clk.h>
-#include <linux/completion.h>
 #include <linux/delay.h>
-#include <linux/dmaengine.h>
-#include <linux/dma-direction.h>
-#include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/init.h>
 #include <linux/module.h>
@@ -111,11 +107,6 @@ struct fsmc_nand_timings {
 	u8 tset;
 };
 
-enum access_mode {
-	USE_DMA_ACCESS = 1,
-	USE_WORD_ACCESS,
-};
-
 /**
  * struct fsmc_nand_data - structure for FSMC NAND device state
  *
@@ -125,16 +116,10 @@ enum access_mode {
  *
  * @bank:		Bank number for probed device.
  * @dev:		Parent device
- * @mode:		Access mode
  * @clk:		Clock structure for FSMC.
  *
- * @read_dma_chan:	DMA channel for read access
- * @write_dma_chan:	DMA channel for write access to NAND
- * @dma_access_complete: Completion structure
- *
  * @dev_timings:	NAND timings
  *
- * @data_pa:		NAND Physical port for Data.
  * @data_va:		NAND port for Data.
  * @cmd_va:		NAND port for Command.
  * @addr_va:		NAND port for Address.
@@ -147,17 +132,10 @@ struct fsmc_nand_data {
 
 	unsigned int		bank;
 	struct device		*dev;
-	enum access_mode	mode;
 	struct clk		*clk;
 
-	/* DMA related objects */
-	struct dma_chan		*read_dma_chan;
-	struct dma_chan		*write_dma_chan;
-	struct completion	dma_access_complete;
-
 	struct fsmc_nand_timings *dev_timings;
 
-	dma_addr_t		data_pa;
 	void __iomem		*data_va;
 	void __iomem		*cmd_va;
 	void __iomem		*addr_va;
@@ -475,82 +453,6 @@ static int count_written_bits(u8 *buff, int size, int max_bits)
 	return written_bits;
 }
 
-static void dma_complete(void *param)
-{
-	struct fsmc_nand_data *host = param;
-
-	complete(&host->dma_access_complete);
-}
-
-static int dma_xfer(struct fsmc_nand_data *host, void *buffer, int len,
-		    enum dma_data_direction direction)
-{
-	struct dma_chan *chan;
-	struct device *dma_dev;
-	struct dma_async_tx_descriptor *tx;
-	dma_addr_t dma_dst, dma_src, dma_addr;
-	dma_cookie_t cookie;
-	unsigned long flags = DMA_CTRL_ACK | DMA_PREP_INTERRUPT;
-	int ret;
-	unsigned long time_left;
-
-	if (direction == DMA_TO_DEVICE)
-		chan = host->write_dma_chan;
-	else if (direction == DMA_FROM_DEVICE)
-		chan = host->read_dma_chan;
-	else
-		return -EINVAL;
-
-	dma_dev = dmaengine_get_dma_device(chan);
-	dma_addr = dma_map_single(dma_dev, buffer, len, direction);
-	if (dma_mapping_error(dma_dev, dma_addr))
-		return -EINVAL;
-
-	if (direction == DMA_TO_DEVICE) {
-		dma_src = dma_addr;
-		dma_dst = host->data_pa;
-	} else {
-		dma_src = host->data_pa;
-		dma_dst = dma_addr;
-	}
-
-	tx = dmaengine_prep_dma_memcpy(chan, dma_dst, dma_src, len, flags);
-	if (!tx) {
-		dev_err(host->dev, "device_prep_dma_memcpy error\n");
-		ret = -EIO;
-		goto unmap_dma;
-	}
-
-	tx->callback = dma_complete;
-	tx->callback_param = host;
-	cookie = dmaengine_submit(tx);
-
-	ret = dma_submit_error(cookie);
-	if (ret) {
-		dev_err(host->dev, "dma_submit_error %d\n", cookie);
-		goto unmap_dma;
-	}
-
-	dma_async_issue_pending(chan);
-
-	time_left =
-	wait_for_completion_timeout(&host->dma_access_complete,
-				    msecs_to_jiffies(3000));
-	if (time_left == 0) {
-		dmaengine_terminate_all(chan);
-		dev_err(host->dev, "wait_for_completion_timeout\n");
-		ret = -ETIMEDOUT;
-		goto unmap_dma;
-	}
-
-	ret = 0;
-
-unmap_dma:
-	dma_unmap_single(dma_dev, dma_addr, len, direction);
-
-	return ret;
-}
-
 /*
  * fsmc_write_buf - write buffer to chip
  * @host:	FSMC NAND controller
@@ -598,30 +500,6 @@ static void fsmc_read_buf(struct fsmc_nand_data *host, u8 *buf, int len)
 	}
 }
 
-/*
- * fsmc_read_buf_dma - read chip data into buffer
- * @host:	FSMC NAND controller
- * @buf:	buffer to store date
- * @len:	number of bytes to read
- */
-static void fsmc_read_buf_dma(struct fsmc_nand_data *host, u8 *buf,
-			      int len)
-{
-	dma_xfer(host, buf, len, DMA_FROM_DEVICE);
-}
-
-/*
- * fsmc_write_buf_dma - write buffer to chip
- * @host:	FSMC NAND controller
- * @buf:	data buffer
- * @len:	number of bytes to write
- */
-static void fsmc_write_buf_dma(struct fsmc_nand_data *host, const u8 *buf,
-			       int len)
-{
-	dma_xfer(host, (void *)buf, len, DMA_TO_DEVICE);
-}
-
 /*
  * fsmc_exec_op - hook called by the core to execute NAND operations
  *
@@ -659,22 +537,13 @@ static int fsmc_exec_op(struct nand_chip *chip, const struct nand_operation *op,
 			break;
 
 		case NAND_OP_DATA_IN_INSTR:
-			if (host->mode == USE_DMA_ACCESS)
-				fsmc_read_buf_dma(host, instr->ctx.data.buf.in,
-						  instr->ctx.data.len);
-			else
-				fsmc_read_buf(host, instr->ctx.data.buf.in,
-					      instr->ctx.data.len);
+			fsmc_read_buf(host, instr->ctx.data.buf.in,
+				      instr->ctx.data.len);
 			break;
 
 		case NAND_OP_DATA_OUT_INSTR:
-			if (host->mode == USE_DMA_ACCESS)
-				fsmc_write_buf_dma(host,
-						   instr->ctx.data.buf.out,
-						   instr->ctx.data.len);
-			else
-				fsmc_write_buf(host, instr->ctx.data.buf.out,
-					       instr->ctx.data.len);
+			fsmc_write_buf(host, instr->ctx.data.buf.out,
+				       instr->ctx.data.len);
 			break;
 
 		case NAND_OP_WAITRDY_INSTR:
@@ -856,12 +725,6 @@ static int fsmc_bch8_correct_data(struct nand_chip *chip, u8 *dat,
 	return i;
 }
 
-static bool filter(struct dma_chan *chan, void *slave)
-{
-	chan->private = slave;
-	return true;
-}
-
 static int fsmc_nand_probe_config_dt(struct platform_device *pdev,
 				     struct fsmc_nand_data *host,
 				     struct nand_chip *nand)
@@ -1028,7 +891,6 @@ static int __init fsmc_nand_probe(struct platform_device *pdev)
 	struct nand_chip *nand;
 	struct resource *res;
 	void __iomem *base;
-	dma_cap_mask_t mask;
 	int ret = 0;
 	u32 pid;
 	int i;
@@ -1049,8 +911,6 @@ static int __init fsmc_nand_probe(struct platform_device *pdev)
 	if (IS_ERR(host->data_va))
 		return PTR_ERR(host->data_va);
 
-	host->data_pa = (dma_addr_t)res->start;
-
 	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "nand_addr");
 	host->addr_va = devm_ioremap_resource(&pdev->dev, res);
 	if (IS_ERR(host->addr_va))
@@ -1092,9 +952,6 @@ static int __init fsmc_nand_probe(struct platform_device *pdev)
 
 	host->dev = &pdev->dev;
 
-	if (host->mode == USE_DMA_ACCESS)
-		init_completion(&host->dma_access_complete);
-
 	/* Link all private pointers */
 	mtd = nand_to_mtd(&host->nand);
 	nand_set_flash_node(nand, pdev->dev.of_node);
@@ -1103,23 +960,6 @@ static int __init fsmc_nand_probe(struct platform_device *pdev)
 
 	nand->badblockbits = 7;
 
-	if (host->mode == USE_DMA_ACCESS) {
-		dma_cap_zero(mask);
-		dma_cap_set(DMA_MEMCPY, mask);
-		host->read_dma_chan = dma_request_channel(mask, filter, NULL);
-		if (!host->read_dma_chan) {
-			dev_err(&pdev->dev, "Unable to get read dma channel\n");
-			ret = -ENODEV;
-			goto disable_fsmc;
-		}
-		host->write_dma_chan = dma_request_channel(mask, filter, NULL);
-		if (!host->write_dma_chan) {
-			dev_err(&pdev->dev, "Unable to get write dma channel\n");
-			ret = -ENODEV;
-			goto release_dma_read_chan;
-		}
-	}
-
 	if (host->dev_timings) {
 		fsmc_nand_setup(host, host->dev_timings);
 		nand->options |= NAND_KEEP_TIMINGS;
@@ -1134,7 +974,7 @@ static int __init fsmc_nand_probe(struct platform_device *pdev)
 	 */
 	ret = nand_scan(nand, 1);
 	if (ret)
-		goto release_dma_write_chan;
+		goto disable_fsmc;
 
 	mtd->name = "nand";
 	ret = mtd_device_register(mtd, NULL, 0);
@@ -1148,12 +988,6 @@ static int __init fsmc_nand_probe(struct platform_device *pdev)
 
 cleanup_nand:
 	nand_cleanup(nand);
-release_dma_write_chan:
-	if (host->mode == USE_DMA_ACCESS)
-		dma_release_channel(host->write_dma_chan);
-release_dma_read_chan:
-	if (host->mode == USE_DMA_ACCESS)
-		dma_release_channel(host->read_dma_chan);
 disable_fsmc:
 	fsmc_nand_disable(host);
 
@@ -1175,11 +1009,6 @@ static void fsmc_nand_remove(struct platform_device *pdev)
 		WARN_ON(ret);
 		nand_cleanup(chip);
 		fsmc_nand_disable(host);
-
-		if (host->mode == USE_DMA_ACCESS) {
-			dma_release_channel(host->write_dma_chan);
-			dma_release_channel(host->read_dma_chan);
-		}
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
