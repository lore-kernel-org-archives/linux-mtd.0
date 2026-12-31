Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25E6606A684
	for <linux-mtd@archiver.kernel.org>; Thu, 31 Dec 2026 09:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uu+Pujld;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=PnrqAedT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gA8Rx0STQl1uPnqRJ7wZb/VwqhStwdKeHaWn/9CT3Tc=; b=uu+Pujlde6XTT/+FaFRwMvQD2e
	q5g2QIKaLhOD9KnI55cAJNfK+rjnQpt/HSsWetigHPg4pa0yfdxl0x7JWGuaAupEm8wRda3qOLNM4
	pLOMjSj8/0KNCLPU1AMnUukN5TJt5eS3bZCG5a36BycA/BsfeOziulRGTNaTvAy1f2VYoMh15ENdF
	IX4E58Ck7I4YK87gbzeJHpHFDy1Ue5ZNnGFQJY8Py7IeGA1aMwirPiT2QQrzYZvTT7Y3oaetLecK/
	f+pfFPHV0lK6DTZLz+PcSM4Fj6distHp/wn5LeJ4zhsAhgT3WyFWumAi5sEWwU41EtdQKeNFMkCo9
	BUnhZqqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCY2-000000077Jn-2zSS;
	Thu, 31 Dec 2026 09:34:14 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCXz-000000077JD-1Zsg
	for linux-mtd@lists.infradead.org;
	Thu, 31 Dec 2026 09:34:12 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so41093505e9.1
        for <linux-mtd@lists.infradead.org>; Thu, 31 Dec 2026 01:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709649; x=1799314449; darn=lists.infradead.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQqOnimz7qCcZawgx0oArOzB6D/vhSODumKvTqygqpE=;
        b=PnrqAedTUXhkIhBrOm1Porjx8BABcssWG5gdatMHVTOg0MshYQ2wspoX6HiF5llYwy
         R5l4gkJKLZ0AApDNXyxAv+YiGowLQb1AzdiOPr6CjhQa/mGNjAC6if4DVgap8ewJBQp2
         tNhf6605RbPP56S06MNpRnoOZE2TWdOm/yv1quhSr2rcgZ4/3oDRq+W3R0adAFq4fYSy
         QaDtgxGskg4Ne+sbq3ZI/EEVhDeEbNoeOXzVWvj0MJ5G7VtJrhh/AsvzIaFPlxPFnsSE
         A+W91z1foHLVdxt5lNYcrAMCh8ZAsMj9xlsAMqBJoz2uZ5rrUyHB1GSpYdLNEbfgrnv1
         eKFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709649; x=1799314449;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nQqOnimz7qCcZawgx0oArOzB6D/vhSODumKvTqygqpE=;
        b=yCejAXthoqmInaoWjILarpmwPQn+rCcrcAudmVlpzyQc1JwuX0Tsqj2jZlu8ijDlyt
         iwG6BIzebs5eMkI2OewOhXSXGij+rp6Z9DCTot6tv5C3N82wBbGI1Dgu4h7avbEmzU/B
         nZr428uYZaVMtzKpt4fckJBoM2Xz7zR/EwwF77CnIacXC+3UkN+RUkCJ0YHW1lf4m9ol
         IQTVMUPTaci7hXGAM5O+U1k4ReMhuNTivfAsqwswVDXBgibZVVrQZY0WtRigfAVES7vI
         ro3J3YVLx06fZnm2Ry2rd+kNHRu0vYkKKDobBUsbOK70cSazxl00mAn2FGysXK1zW5Ow
         JtbQ==
X-Forwarded-Encrypted: i=1; AL+hErGs2xPZ/aCIDiboQIQXHEGLPgBlGTtxzgNSEs71Z9Wp9LEU3n41Q2fg3zgnaHyKLEXji9SCPgutEvY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEb46vMgTx+ejNyHNd1fB7fCHFYSZOujPPx/dLH8EFjUgwTGmPY
	5TFvKlFl2pEDeJDQ1vGRZngGbdY0VoRRzOmzr4mZNemJNAAISFpPqk8+6DZCKPgijgA=
X-Gm-Gg: AZFdTZcQ0jesoeY2UZhgtvsIWeb46+MoNAQjBZGyT0xrQGBgd4qr75+h7Ez1hV/XKiQ
	R5jm9n2yY4joRiDiDrBAzqE2+Ut7PMoOcfR/eClTmBLYN/69JRM8VzykzgIfq+n6YdZtbdj97tl
	b0XwDPeLTwjaIHKW8039uAAXh6+mYQXK1sBiKaLdMYqEjfxXSI0mWUZdSf1xz4LZ88zUxZoDRXx
	nKBjjZLOuXmCUcYfBAoT4tbmjjCHTR9oHZ0NeZ9S8YL3dAnt12qDorkAArBOBCbNH3LbK6SBDNV
	DtKcoInj7jjXPsz3EdaA1BzrRppCUeUJjt12ejhNnvmOWhafMEXGrKhU0ydCr0awRKJ5U0KtOtk
	/UVq/T6ZGVlLAxDttygsfQwyEqWEd45hyQAWw2paYDsJpxIuTJGcOHTVpUOEfWAHjSetHo6xGUB
	uAWIgA3E+Ekik3cEl2uLcXVer2KlwF9ZqYiSoL47ajMTckRK51/XkA6J/I3Bf6HatCQFIW9Y8LF
	8Hw7gzlbfb1VFbOBMvVIVdEa9rdnd1dWvn3hCAMXwu79h7YX5QQs8VfQ2e0pSRb1a34MwkEdpLz
	MGlFBIkq05Anaug2G4mBRo1wn8A07czVr1Z/DMrH
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr344976615e9.22.1798709649303;
        Thu, 31 Dec 2026 01:34:09 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm35636753f8f.4.2026.12.31.01.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:34:08 -0800 (PST)
Date: Thu, 31 Dec 2026 12:34:05 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Frank Li <Frank.Li@nxp.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org
Subject: [PATCH] mtd: hyperbus: hbmc-am654: fix NULL dereference in
 am654_hbmc_dma_read()
Message-ID: <azYhjRN1LPdmxUN8@stanley.mountain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_013411_426827_B9DA3D86 
X-CRM114-Status: GOOD (  11.60  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The priv->rx_chan pointer is NULL when there is no DMA channel.  The
dmaengine_get_dma_device() call dereferences it before the NULL check.
Move the call after the check.

Fixes: a018524a2ec9 ("mtd: use dmaengine_get_dma_device() instead of chan->device->dev")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/mtd/hyperbus/hbmc-am654.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/hyperbus/hbmc-am654.c b/drivers/mtd/hyperbus/hbmc-am654.c
index 29898fa9246..12acf2a40da 100644
--- a/drivers/mtd/hyperbus/hbmc-am654.c
+++ b/drivers/mtd/hyperbus/hbmc-am654.c
@@ -78,13 +78,15 @@ static int am654_hbmc_dma_read(struct am654_hbmc_device_priv *priv, void *to,
 	struct dma_chan *rx_chan = priv->rx_chan;
 	struct dma_async_tx_descriptor *tx;
 	dma_addr_t dma_dst, dma_src;
-	struct device *rx_dev = dmaengine_get_dma_device(rx_chan);
+	struct device *rx_dev;
 	dma_cookie_t cookie;
 	int ret;
 
 	if (!priv->rx_chan || !virt_addr_valid(to) || object_is_on_stack(to))
 		return -EINVAL;
 
+	rx_dev = dmaengine_get_dma_device(rx_chan);
+
 	dma_dst = dma_map_single(rx_dev, to, len, DMA_FROM_DEVICE);
 	if (dma_mapping_error(rx_dev, dma_dst)) {
 		dev_dbg(priv->ctlr->dev, "DMA mapping failed\n");
-- 
2.55.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
