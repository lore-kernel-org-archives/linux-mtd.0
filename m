Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3173F606A31C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 04:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R8IITfSI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlz93w7N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GbsFVTT7ibYm9nGceMBOkX+H8gipvO+CeEg5gEo5k/4=; b=R8IITfSI+zhB0YNLcgn7L29TrB
	q8Qv369YZ15EI6m/NMtYmRhfie4lf7A8jLzuEsYgXUx3X4n7HF6DS+uPbYAAOROpQWrGyRgjPxeaf
	V18YYaS0W8e1KqaVla6zHYn88bOkoozGYaDejvE0K19T9EFSV5h2+ejrqfbeEB0ngkQ4SfTAacIXb
	n4QjdfeeINXK/8W+gNh07sX8AlZOToJef5fjiSqEnhFIzfAalF/+6DvMqbkbS8mWOcwNkCLFUTAmL
	wg4d7WtB94BNDHMRF48t+SGmnZ8JHma+HkYiqA0m/OT7upC5tB3kRm4B0RkOFSUaBq78siTTNHQRV
	R5V5QUoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtN1-00000003E7A-1WmI;
	Mon, 30 Nov 2026 04:52:07 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtMy-00000003E6o-28jg
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 04:52:05 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1084346c88.1
        for <linux-mtd@lists.infradead.org>; Sun, 29 Nov 2026 20:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014324; x=1796619124; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
        b=wlz93w7NydCDrvIf8kWesnk4WvEqUpAbCRKftq5qDwmaKneu6nNuySGhqWLmoRK7YN
         ZhXBTHYQrRvxDnMCuROgnBarNehanX82g+l14qyufuc/oeEGo3zkyDOSzUEarKDasgZa
         I8RHxJQ6XroauT/c7i+JHQS0Urf4ZmnbpmHie48uUaz+n4FjercEef1TiN248cXVwUgw
         cFfr48X7l80kIPlmFKvxgfDsjglZ7dsoni23bp5BnaxMEi3HtX6Vg31RiKjhAg44KRIa
         7tzN7r7KRgG/yN4WOxH25V+nsC92R7Zm9+S7CaF5RC1anrwxvcswmCfHK3baUCpGRgQ4
         JLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014324; x=1796619124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
        b=s85PKwNJL1duUaYYkY/Ce7Iu2biKUL3vay30MDWMtE+BMCkwBtu8yRzk8QYnrmsq7h
         IvRP9yZWFbTyfEusuX9ZvttMLSgLWoGuqnVIn0F4XWLqYgs7W7xey46L/IpRHHpJcSF9
         k63IMaoeeaJS2kotg70VL5PINHIvtM8R/ZbVxGzBSTdVHPtqxVuDw9hMFMXljIcOyXpc
         7OxrGXeaHcx7YsE8E8SfXUOR6XiUg8zSI2hchTci79S4K5BhH+Ng8E1kgpr6vPtchwiP
         ipSeUWzbw9+A3qGWOmYXi3tIjIgo1+Xftu1rtOBeW1MJbIEoVihfR1uM0A456aEaJym+
         8Ntw==
X-Gm-Message-State: APuU4Z+ezYliJzH2UACneFENQplu/6H0QjCF65cgyJ8vbIsncsXkjwDW
	RPUKq98m6bOg8OnMfKNJXbKpfFnusEEwSfsNGAqsGEJgUnLtl7IZxdhK
X-Gm-Gg: AZFdTZfr1BMxo99n6XqB1mp7fhwnmjcDgaQFxPOH9vDqrGnuyZpjnu9kq1CXkNGSChI
	cLz0zZ/eN8JbL7igRauXliFL1K4IeLkidBYl7s3Ozhn5kYHJvcNdZW+i4dEYhe6ZYXDEtn5ZdQb
	VLohS7sARFtJk/mJqZvWVvgxRKsHjYAOujRwtVVV3nUwI+qPxdOvlJ2zYWCUQeGTvDJSSXinaAq
	SayVMRqQjkjJnSjAsFRGn4MEch3ids5FapXp6vzRNLujIJWbewi5EoAE0xlebkDPKMfdGGuL4Nl
	80NzlPJXqQDPerGMF08EOVUXHcBJr6BSYJFEyh3I2l0l+nwjIoabNbBsD7o+ouX7oruot9byO6I
	ofZnzuHbzLGsus9Gcsa2E7RbTThM9VfzbQNWV1APw/4tzjtU5QcapYC60bdF4aM7tCoLfpJcjWV
	wGJNp0fOttcSkdmgyD3O7/JImGaVL8Q2hgpKr2Jtbm2fplrg5BbnE4SLTW3qbproQyQcrJXmbSO
	DmuWa6q/1m8t8YJ1OipNyLEVj8/yopSafWqVYLYXvuHH9w7jOteyTWa/eC4ES52j5i/VRkBFwqU
	RZbqfxEhmjZBskaWJOqq8N6TTt6pLNN9bJY+HTUsE0qPfuI=
X-Received: by 2002:a05:701b:42d1:20b0:1af:d88f:fc51 with SMTP id a92af1059eb24-1b5568edb1dmr34604897c88.30.1796014323569;
        Sun, 29 Nov 2026 20:52:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm83020074c88.13.2026.11.29.20.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:52:03 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: loongson: unmap the DMA resource on probe error and remove
Date: Mon, 30 Nov 2026 11:51:57 +0700
Message-Id: <20261130045157.642174-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_205204_552324_BCA957D6 
X-CRM114-Status: GOOD (  10.96  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

loongson_nand_probe() maps the "nand-dma" resource with
dma_map_resource(), but nothing ever unmaps it. Both the probe error
path and loongson_nand_remove() go through
loongson_nand_controller_cleanup(), which only releases the DMA
channel.

Keep the mapped size in the host structure and unmap in
loongson_nand_controller_cleanup().

Fixes: d2d10ede04b1 ("mtd: rawnand: Add Loongson-1 NAND Controller Driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/mtd/nand/raw/loongson-nand-controller.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/loongson-nand-controller.c b/drivers/mtd/nand/raw/loongson-nand-controller.c
index 320d009ebf8c..74a3bd384e2f 100644
--- a/drivers/mtd/nand/raw/loongson-nand-controller.c
+++ b/drivers/mtd/nand/raw/loongson-nand-controller.c
@@ -125,6 +125,7 @@ struct loongson_nand_host {
 	struct regmap *regmap;
 	/* DMA Engine stuff */
 	dma_addr_t dma_base;
+	size_t dma_size;
 	struct dma_chan *dma_chan;
 	dma_cookie_t dma_cookie;
 	struct completion dma_complete;
@@ -766,6 +767,9 @@ static void loongson_nand_controller_cleanup(struct loongson_nand_host *host)
 {
 	if (host->dma_chan)
 		dma_release_channel(host->dma_chan);
+
+	dma_unmap_resource(host->dev, host->dma_base, host->dma_size,
+			   DMA_BIDIRECTIONAL, 0);
 }
 
 static int ls2k1000_nand_apbdma_config(struct device *dev)
@@ -907,6 +911,7 @@ static int loongson_nand_probe(struct platform_device *pdev)
 	if (dma_mapping_error(dev, host->dma_base))
 		return -ENXIO;
 
+	host->dma_size = resource_size(res);
 	host->dev = dev;
 	host->data = data;
 	host->controller.ops = &loongson_nand_controller_ops;
-- 
2.25.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
