Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C712606A334
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 06:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Y1Z6cSY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI4tECxt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p7n3jljbEnpFn4iCYQ3zxjVjKHMGWC+vEwl2uOItQtU=; b=2Y1Z6cSYnPNwPhI1kEgxNV51Vk
	BrypGCGdg1pAEBKmY4/7v9jmkKHEp1NlfjroppL/0BwlTkHPVH6PqyTxGlHJEg1hdGzMRxK5HNvdE
	kVommotrDi0tV4frxBGaXJNsAivqolSrkYbYEfysGNiaB/aSNkd1nh5CmeJGC66p2wpkS1BButEEa
	8lwcubgW2ZyrXAw9taFq5uAcec/WcezuM6mxMVfLBOr8LqE8QVoFpizXpb28m1d6JNfRcLxnxy4+b
	OYLLs61DLTtLLmZw4jiCyZ5W+YlCokyU59r9z6yKpSwaAWu6L0BkFXsgZyPyCCBsjcZHHwrDFCsUr
	FxZplDAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaodN-00000008HAk-1tkO;
	Tue, 08 Dec 2026 06:25:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaodM-00000008HAD-1dM4
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 06:25:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB8B544845;
	Tue,  8 Dec 2026 06:25:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796711102;
	b=ET6pxJI2hrjtJiPf8KdSFbrCcT0/pxD6iisJLCdyRByV4trsXS6jK1kg3MFYJZX/Bqkc
	 xIDy7VixRDmegpRXAHMSZ0az8vkwDEOh1eHbp/96hqXT5V4g/s0Ok5UOo/6Iq9fvJWxuH
	 TOCeNwFb4Uv7g/mHUxNi/pNrSrcjaFWayerxHNuuN3Jx/IeDPo6MxeiLXrjC6B1gsrrX0
	 5d4bY1ElcSj5DbHXm/X5GBz8n/zwCgyNECKTycGQChQxcHBgbgIxn/+tRPTUDRs4hQAds
	 oQqcnd0pSal9NRa1Ha8Jmne82SIm48nNBdyHfEWydIvb3oOg2S0+LziLJZR3MKH+o6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	b=FL/CLQlKdJSAr7v2SjBExM/WQoUUJ3cVDBLlB6OiDME9mxWJ/SBE9ceWAw1qyEqyHPPL
	 7HdiZEVu70j3XOWtzQAux4k+wGQlMOjmSj/319MWjMMtU9wItSnw9Ibei3HoS7hH0BN0+
	 gManh6t7EhM8SlkWyXK3HDc1cbt7rCkXX+xIQPTb4LH8/QeJL7qblFu8bg1VkuN5RKpL3
	 fO5WpJdT4bfxdiC8U7kQw5xJueq7oQOvOKRRq4UJDvQWhKsH5hPA3PQ7+WdT/eVcybjpw
	 4DVB/+mJDpjLbOIIHNWOPGhjqMvhSXfKUMhDbeyVg8AOZ3thRPC+zn8Uwk/A44XhE9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4861C1F00A07;
	Tue,  8 Dec 2026 06:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711102;
	bh=7hBHCJnT1XZSyEiWX01rHqpcQVerhNTYI9jR3vzD2fo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UI4tECxtUUA0tBM/DVZXb/qvRdLni4cpwJEsAt/V9q/tiT66fDcAjom9Md2uYM2HD
	 WglaBMSLnK31I04b5b+yyPyJLkAesuLsT3t0YSNmyuv6k3CZPjF1REPFTHOCr8fms4
	 j1o4Uny37N3HjTWeJojMffDkg/aDIhsRbXmMbkr53G8SnI+KAPGo4w5fJeg8bxvLvv
	 i83nwt65zyJhsSPu0iIY6xSRv7Geaay7un8C7t0ZGnyX23nmToz2xmHs/mvgLz8UE5
	 f4xnVNC9TKojCqEMEgsejEfR7qy+2pPnJ5U+vFvoPREu+7K/z8z3IKEC5174Tev/0S
	 WKAR1E+PXzaNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4D815119D;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 09:25:03 +0300
Subject: [PATCH v12 4/4] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-b4-cs7542-nand-v12-4-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796711099; l=850;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EyojFntfnoxwVR5BME5tIS8SPb72GlyivxOBp0XHe0E=;
 b=upV3HXk7aYV8ux3PVsTrHM1V2TIBjIfJRwcnKUCmTkW29H1uge5Ljsz8G1HerxcmfrKSj72yg
 nqS3y/FkyuJCsATL2L2Fw2u3JQbTZrm/Po5AyXVH2wi9JtUcxW0eoHY
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

List the binding and driver under the author maintaining the Almond+
platform support, together with the appropriate subsystem mailing list.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb..ae3e2137e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
+F:	drivers/mtd/nand/raw/cs752x_nand.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
