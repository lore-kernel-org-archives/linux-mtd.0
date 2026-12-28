Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACE7606A6A3
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 15:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l1cZ+kqd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIrB3V/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aA7mPYi/6MdiMv/aUE0+JArBpW65KyczQhU63kgSjDI=; b=l1cZ+kqdEYoOVwNnEtTbv7CTen
	7I240XlNs2cjSu35SVrBrTIj44Y3VPNUQmlefht0jJDsrnPc2Ag+nKlkBsmMYReNHsEsQoTifV2r1
	Dnc0Nss+sZ32CVwYaQLCSJV/uO7mZA/VyzCHvUSvU/ChrmNupOx3s9qYUkQTEpbINb1UrF7MRlP5E
	m1GvscWyi9BcihBuw91OzhAM5QwXdtIKGjY4HSyecEuHBCtB9tjJsprGCsChiaGy9o1WKdEyC3aRT
	nTXTdzQkXDYbkgNHTgVDqJ9UdjcRx/E9jeE5pyxp7yGy/Aqcbi5P7EwVHDDRrGMKgFOwMFSAPoML+
	qMXOC1HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwf-00000002Ws9-2hve;
	Mon, 28 Dec 2026 15:47:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwc-00000002Wrf-3dVD
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 15:47:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F43B403CA;
	Mon, 28 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472850;
	b=XfuMv13DYRTGRKhyFRPGdMPtv0ANCHwzspqOl/pLI/E++elDg3Vm6DyQAfNAeTKm3+tI
	 hmORD17arQPF9qSGOc3XIe92XllRoZRGWEGc1698csTUehYsXG0alU5quSacryQ8D25jE
	 YEVKgmQulCzDIDA1kb+elnVSdvPfLdeF02uqhR19hK5tzVi3C9Lpqy9zlBYbS0oVQT/Be
	 lLwGBxlPQOqm6ZVkzgWcyOBBBr0n9hiQV9NWYiwNW8EDCxc+5ZAHcrAoofd+TYhxi0ZfP
	 UNW0cXTN0JJecdS6VAt73J42Gib8aqDG0oxxO92c4kLi+gXE7h9M0REDQq2sB7upDNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fF4i1r63R0RRoH3/i0TVAC6J43AWduxUSkWOmhi6AxE=;
	b=DfnCdH/3//quG5nkMiVzTH1SufcouJNBLHofm2K/Kay0Gc9/S6Xm9bmbvvEoQJ870vmP
	 Ic6z1hx0Fvv6u0xvUHETkGc6QCXW4RYBe9k+UgJM/IrG2jOgUKQpZY5/WsDIc1/cgVvaF
	 wwd9D8MupSCHPwwFJ2XpjQ4c4joBfKllgsS1MTMfqw/HsLwfXkwE2fM7A83JZLzwn9j3P
	 AG0jgrUan3Nc1vNT7B9jEgN1Xnb066MfvVRXs/nwlfciMCkGWrpfF2kLr2Tn2k/6IfqdI
	 Hn6xKSsIvXnE3uqYh0xEjnbpcrr6MbiXt/T+e+rPzdyi94C/dZUdRcObmvA/bWSY8/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A027B1F000D9;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472850;
	bh=fF4i1r63R0RRoH3/i0TVAC6J43AWduxUSkWOmhi6AxE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nIrB3V/zs7Dlc1TqXGEVjtfemoLExaWZy9940znLvW9ipoduqUR2M5wWbPadAAuHW
	 EWNJyTKjVRKDdBIkP4je2O0gep2lb5WkeTD2zOpYKwe92/W6DxNYNdB9kiVcU3zRU4
	 UxaYgZTnLPFY7wAqIfTG+VTn/tmon1BHZRL+iUgHMFyloJud4/SfiLNHqYk850xHkD
	 +W8neOEj4iJV4BYccGA18T7bjIhP4KAVh91hIddJHE53oLCot/b8n9V0Fj4umadBVV
	 kTCoQfjWK6duHzJM91Zc4zoq8G1EVpEuyYic+T+QaQX0h9dl0hoCljaA9uFp0IRRoP
	 KXwadFT7tzWXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 334B5583C6;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:47:30 -0600
Subject: [PATCH 2/3] dt-bindings: mtd: partitions: qcom,smem-part: V4
 tables hold 80 entries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-mtd-qcomsmem-80-v1-2-2c7aaee8ff16@gmail.com>
References: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
In-Reply-To: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-mtd@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472848; l=1166;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=zsbXkilMhdoQ5ZOeX5gEHsor5f0X7UYXpbYVzEpby1s=;
 b=fpy+1guAsrW/ijNXNKv6kuixoiQ0Z0VClU37damEXGYETuFU+2PtmuSYv0Bfluaw/id3X+xYF
 K6xNTH/pxEvAUyhmQ9hz19Sbg+3Uq3kFAgqhtBkzl2W5W5i/kJWXQ2W
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

Version 4 of the partition table is not limited to 48 partitions: the
downstream NAND driver for the SDX75 accepts up to 80 in a version 4
table, and the Inseego FX4200, a router with this SoC family, has 56.
Correct the description.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 Documentation/devicetree/bindings/mtd/partitions/qcom,smem-part.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mtd/partitions/qcom,smem-part.yaml b/Documentation/devicetree/bindings/mtd/partitions/qcom,smem-part.yaml
index 1c2b4e780..9a0d38213 100644
--- a/Documentation/devicetree/bindings/mtd/partitions/qcom,smem-part.yaml
+++ b/Documentation/devicetree/bindings/mtd/partitions/qcom,smem-part.yaml
@@ -13,7 +13,7 @@ description: |
   The Qualcomm SoCs supporting the NAND controller interface features a Shared
   Memory (SMEM) based partition table scheme. The maximum partitions supported
   varies between partition table revisions. V3 supports maximum 16 partitions
-  and V4 supports 48 partitions.
+  and V4 supports 80 partitions.
 
 select: false
 

-- 
2.43.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
