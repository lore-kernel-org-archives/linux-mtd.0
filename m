Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70B0606A686
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 06:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vt/mj/Lg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZieVnhC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NCHoja7DWry0krx4D0ojL3Muq49GtCCWP4W11T93UZ4=; b=Vt/mj/LgoUUF8Ot0HiVoaqJyEL
	MHwQadf3OMxzz8tDE71yIzpR+dAAmb7bYBWI8rS9RZC0+exPICqH4QriQidmPYiS+GmmBvS3DzYUP
	MVhoCWISaHTMW3I3B/quvXcL1dFnEMQqLXGmHBaKlwg+YL0bF8Sr0BvbFI1qHppD2no9+BJyF3d3d
	gV2qOu0iUySASEe0Ka0kc9d2bCSfKVrWqLbNlLfbdxFPYuyJ85VBhPOzB+OSSoTonNe7yvqwJjAXd
	J7ZWeyJ3aaNLoRvsln70FjcvIvp3HKEF4FltWgbtnGay6vfWUjiE2gmfPwrSYhs3YEyX25tgj9n3C
	1oZT/rlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeAe-0000000AReq-3Vfh;
	Wed, 02 Dec 2026 06:50:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeAd-0000000AReQ-2ENI
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 06:50:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C02445400;
	Wed,  2 Dec 2026 06:50:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796194227;
	b=pqCfEqjKGHE54YQLNFnTxZQCvp7D4VeF43Sxvd58I5SZ4RF1EoIICvp+k0vq1LgrTIa5
	 eOsaR+COqHstU/TjLNBSp3epE96vcRzfHDxLYVybT2jyQWkobMbvat34FB5lzfR6PzuI5
	 aUlspe/Ci2LHfSb5bJby1GExuFCpQ8w3UM/ofv/OFnADEPsSsNVAPmWlVOaJ3XxB3vn0t
	 4K9wpyDC2kOHu7TQ6AcBRdZN8ZQahFjdPZW2TSY+8jM39DKt997XEseuJP3I9Kc2FmFpJ
	 //vVNN1j1aNuhPNst5+mPTO9TvoVZN52ieplLC70/RdGShiwFCsVym9Rsok8c8jPsiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796194227;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	b=bvWFiFSAhW/rbZpEj2jOLz67X+TF5sciSklQgKWUW4XrF3kMGvQUBVaKnuN722ib6JOC
	 irg1PsD9hXCwwj00lDLn+3cp7mrxr6ITB0AaIduhhC5q2zhHW3ffFfO+iVB2gqxEjitOP
	 BsTT64B/25GwvdApGdEXflvhZQBR2UOSbi9crr9Wc+ScjLZlJzU+LP7HqfR6FE+BF/8A0
	 viLa95W14r9pk5zpVoPDXz5OrNDq0XcAdIsMC/zwx24dHwNcx5WqC/rnRjYr0SYau6hm2
	 qx8bw4lMibhfyXZmOOf9K2b0n1qNIizonTXx8ouSsyuP2E4J7kYofYvF2HLE2LOaPNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D571D1F0089C;
	Wed,  2 Dec 2026 06:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796194227;
	bh=GEFfizdvljp7hGLFmu1BppmnLe9E3/YwCg/baaZqwuY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RZieVnhCvO3Za1fto0A2fJm0//Oz5MzLiP1lpHnNNM1TDtaHLdYbcjuF+sAhQRCfc
	 WsMUb436Nu/1uar80JKXKrCFT2svbLLyCo/VJa/STu7dp1uSQC3DR9M45bgFDHyk5w
	 YA1hamUqXhgcz4gOrw5x+Z6TFhalIXcIaUYASZyaYi7jgbUuk1+yirUXrsjdDmXaN5
	 1fxRDVTgdWnSOeCpT+89Hewb/gVvrZoSx9dD/2GgT3xs/2J9pwOEeei8EQWF+y88Hz
	 qPBuV5aQVxlcg4zkQgfjW8ZbNC0KDDs1gvsXw+Nf+M+wdMHKKCJFN3IBS91vpThqE0
	 qLaVcrzIW7PMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 639794F2B7;
	Wed,  2 Dec 2026 06:50:16 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 09:50:04 +0300
Subject: [PATCH v7 3/3] MAINTAINERS: Add Cortina CS7542 NAND controller
 entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-b4-cs7542-nand-v7-3-81d3ed341c77@gmail.com>
References: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
In-Reply-To: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796194214; l=849;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=k0G1zLfM4Qxwcp8LEzFwCNkEfCjNW435EmJBWtSiLT8=;
 b=pGJLqfxORrs/8jzf3cXTI36Oib4he0RJC46c/sIEVtDjVNEteMXeMEIGPPvvmkG+e2MB+PZdE
 EmytFt4uhnyA2wG+T4C0yMFrrE6E/OpPLIRKdfGGhbrLhJ+ch7URPUY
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 44540a1eb..2524c5d59 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6918,6 +6918,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 NAND CONTROLLER
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-mtd@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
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
