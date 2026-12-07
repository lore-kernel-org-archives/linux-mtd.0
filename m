Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F13B606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQba/6U7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bar8gFdA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XqGLcAaRoN5jEp22j0QS2t9fd+r1IrDjOXcgMEeRzzQ=; b=GQba/6U7Ncw22IJ6dKeuLC599X
	j/7FIG5gghQ1t691pJkWtgpgu4SBwwmgt3nrwHzhDmuQzHPxgt1YzP4aK61On3wV6LZ1UDf8qZ/3D
	3eROj2RmCNHwYwhYhpJyzqpoPsu53AFVcNQrKSh8BTV0+PFxxY+HMBCV0j+X9k4/M2nBCmwU1hr8S
	AKqlEIb1wAN0JA/JUYf+9vmQ7c0gKuGZgB3ZXzN86AJF1ZEw5rl0ixlJSF1QOEB7QTHlZQrYG/igh
	c9/PEabXeT+tvbtZoTe8BAnyl7wS5y3mZquKZhcGV7SlYbVpPEWVxeXBpYsCm3+zrPqUp/X/Gj8zb
	5/p1yh3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcY-00000004REY-3PWX;
	Mon, 07 Dec 2026 02:38:30 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOcU-00000004R9z-49is
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 02:38:29 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f04b676219so17738485ad.0
        for <linux-mtd@lists.infradead.org>; Sun, 06 Dec 2026 18:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611106; x=1797215906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=bar8gFdAVU0qh8Khq8c6ddVZLvfb+x9MiDcCZhSCwMUZsa2Tw1cvMsL7o1G+8vbe21
         CozfNVbYA75ioKyRqKJqBWc9mb2ZxwYcmmwy69Q4jjtQFnxRETKYhiHj/nSAbojzZz42
         Gq+CdK+4ZxgCL/rp0+Oj6jIdxjU6L2hmWSRTMB8mv+UDOiFyVkgkOvtfrK6DizKCFO9H
         d5Smt7QVlYXizYZ313pZLz52KayDjClKmQmQaXxvtLliM/uTkZBsLN6Oyktx9kvX+FS6
         5sqbKCc3IJx+nr2kNiz8Ud9vapDdylpmZTCX62OBhDBfvSHGhwyk1F18dXtFTd9PPKHt
         CBXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611106; x=1797215906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=htWvtliaW6u2Wjo1ZY/2d6UZGlD/piAg8OKFmqTqAd7oKy1/zCcY2Ilz/0kjhr7EaU
         CFxZdLNZPbYZLO9MZMduW4XuLx+HHcijiMjxpFrbEEpQAf2ivLDKHhVn6GyXfLxjD19e
         AebG+h82RzUQ/diAjQ2nh/HbFyetpN4EyYrcNQM1uM5GSRBL7gafbRY/zFz8E0X96GaC
         jsIvbH9ZjeOy5WxU6BMZiErA5MvWYPykvRtjrbAun4O6GVJVwXfiB1+RWPWsJBVpBhSW
         hHub6h4KGJnKz6DvX9UcjZf0FPXV0sXps8BaDCZCkfvJ72h161b68EFbX8ydH2NEoL47
         329g==
X-Forwarded-Encrypted: i=1; AL+hErFxBrEC3QjLfTDtFcIGy0rImJIpIavmCJFMtOhCWi257WnkRmfJ24QcsJLOp6SFOCkVEm0WlE9rWSY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHP4v3IAFxRuMRvRTA0QsQl52ZM4XOlFnNKyVUPGfaFI9AQ/xA4
	H9AVFdud26jqrUh496JPV2No5cV31nspfH1FWhxzSloVxmEXkL5pk2vcYpg2gQ==
X-Gm-Gg: AZFdTZcIJxWt/qx6aNMqCmU9Aj+1sXk/QTqrOfrt3v9AfoOc69isYG8Jj3Pood0w3Aj
	FDFSBbdH0DsvkggGs07JZucIy+mm7opL4XwjEPPnZzIqy108IcuG4KADl3554QDr1SDf3Q3aqa9
	bYUswnzU4IVlH1ovok2jsbfBpO7LWh9yZKB43VXQHMcEFZXEgcNBnw7dX5eOQE+DkXpmtqSAHT9
	HcT/ESsDkHsU2jv2cnoX398RX4U0f2ByGjhc+tWsST02hJL1Dg4zpXyCzxFGAEE6T2+uCiz7/qN
	z6HtDgxfQVqKzlseaH++1CwD6zvkWs3ojskf+Uh/eznaIm8lHa/2/AtJY/6+oC7nqruSYsWIPDv
	Wu3ds8oACyvKOIoQMXr/E9RdeT+GfTCtI2EYlHqSV5JTOpTHSrh2TbtvWFhZzG6SqIqGX7RKHb4
	x3AznSulMB1WMPtggoY+8vBscYNx5CArfo91H3ovcFxoBOKqIXdvvmFtXHhPNC3LDXLGUmawhFx
	Y02OkIIpqiGyQ+MicX1a0XSYCgltEBGwhd/vXDaFhMZp6qecp68pXcKKGwXzCHY9dnjfv5eKi9p
	V6ztXK5/dIXynb2RF5F9kaoBL3mUmtD8Rg==
X-Received: by 2002:a17:90b:248e:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b7dc53da9dmr2669481a91.30.1796611105787;
        Sun, 06 Dec 2026 18:38:25 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:25 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v5 4/4] mtd: hyperbus: rpc-if: accept vmalloc'd bounce buffers
Date: Mon,  7 Dec 2026 10:38:01 +0800
Message-Id: <20261207023801.1784434-5-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183827_058374_585A2924 
X-CRM114-Status: GOOD (  14.09  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rpc-if copies data with the CPU only: bulk reads end up in
memcpy_fromio() (rpcif_dirmap_read()), and writes go through
write16()/manual transfers, so vmalloc'd bounce buffers are
safe to hand over.  Opt in to keep large read()/write()
transfers in one piece under fragmentation.

Only rpc-if opts in; am654-hbmc has a DMA fast path which a
vmalloc'd buffer would bypass, so it keeps the default behaviour.

The flag is set on the hyperbus device before registration and
copied to the mtd_info before mtd_device_register(): partitions
are parsed inside that call and inherit the flag from their
master at allocation time, so setting it on the registered
master would come too late for them.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/hyperbus/hyperbus-core.c | 1 +
 drivers/mtd/hyperbus/rpc-if.c        | 1 +
 include/linux/mtd/hyperbus.h         | 2 ++
 3 files changed, 4 insertions(+)

diff --git a/drivers/mtd/hyperbus/hyperbus-core.c b/drivers/mtd/hyperbus/hyperbus-core.c
index 4d8047d43e48e..be6dbed113385 100644
--- a/drivers/mtd/hyperbus/hyperbus-core.c
+++ b/drivers/mtd/hyperbus/hyperbus-core.c
@@ -114,6 +114,7 @@ int hyperbus_register_device(struct hyperbus_device *hbdev)
 
 	hbdev->mtd->dev.parent = dev;
 	mtd_set_of_node(hbdev->mtd, np);
+	hbdev->mtd->allows_vmalloc_bufs = hbdev->allows_vmalloc_bufs;
 
 	ret = mtd_device_register(hbdev->mtd, NULL, 0);
 	if (ret) {
diff --git a/drivers/mtd/hyperbus/rpc-if.c b/drivers/mtd/hyperbus/rpc-if.c
index 9eacc9ec7382d..dc172709d1267 100644
--- a/drivers/mtd/hyperbus/rpc-if.c
+++ b/drivers/mtd/hyperbus/rpc-if.c
@@ -142,6 +142,7 @@ static int rpcif_hb_probe(struct platform_device *pdev)
 	hyperbus->ctlr.dev = dev;
 	hyperbus->ctlr.ops = &rpcif_hb_ops;
 	hyperbus->hbdev.ctlr = &hyperbus->ctlr;
+	hyperbus->hbdev.allows_vmalloc_bufs = true;
 	hyperbus->hbdev.np = of_get_next_child(pdev->dev.parent->of_node, NULL);
 	error = hyperbus_register_device(&hyperbus->hbdev);
 	if (error)
diff --git a/include/linux/mtd/hyperbus.h b/include/linux/mtd/hyperbus.h
index bb6b7121a5427..c753cade9d82f 100644
--- a/include/linux/mtd/hyperbus.h
+++ b/include/linux/mtd/hyperbus.h
@@ -32,6 +32,7 @@ enum hyperbus_memtype {
  * @ctlr: pointer to HyperBus controller struct
  * @memtype: type of memory device: HyperFlash or HyperRAM
  * @priv: pointer to controller specific per device private data
+ * @allows_vmalloc_bufs: whether the device may receive vmalloc'd buffers
  */
 
 struct hyperbus_device {
@@ -41,6 +42,7 @@ struct hyperbus_device {
 	struct hyperbus_ctlr *ctlr;
 	enum hyperbus_memtype memtype;
 	void *priv;
+	bool allows_vmalloc_bufs;
 };
 
 /**
-- 
2.34.1


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
