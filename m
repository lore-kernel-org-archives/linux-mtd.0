Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B8A606A691
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 14:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uGImXwgw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAbl5kQ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cb9tRg1brdIHxbFyMOlWoUyl1PMTc4QfWTe/FsfoolE=; b=uGImXwgwySX6clodQIN269x9eK
	7/zjeIVx7Yb2cgacvPhEmFtrByeQGbBhkkBbbrWqxYd+WdtSmjy/yUV/5cZ+QjX2MI0/ICf8xMNjo
	R4PxqP31bEwOjhtXw8o4yJlh0sCEUEy3sNtuytRHE3K9FOojhtX2MgmygCOzfhdHqsUnnaNEDsXaX
	7z4NibYx9Z9Hzs14uh9LBNuL9m+Mj2889LEzlX7inGEphcno0VVPG3KebBSqtGBlxHR1pxvf/C1JH
	GI+ADWO8cfUidpk5LXikoZ4C5IKCl2/3KslhXM6QQ/FGejmu5xasN/sTX6OfhRbYzRfhr0cJA00L4
	p4wfBV7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDDA-00000003ezE-3exP;
	Sun, 06 Dec 2026 14:27:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDDA-00000003eyr-0RtS
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 14:27:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D8DB341227;
	Sun,  6 Dec 2026 14:27:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796567251;
	b=vhnWKBgeaOYVVJ3MPVwp2YyzjBKHlWwdXwUdsFmO26hMH6mBUkZ3di2yjdAbUqJ7Wos2
	 LqU6cUNetfBhsROP6OKIssQKrtqKv0LFAHcMFAFI7mkgQjYgSGuZvdEliai11hSMn41AH
	 3WEi+EG4mP/9BbsTTVrssM8Qf36mTlkS4f7a1F3f6glp6ZoMTkelBr4/muESFkOG/LQWX
	 HGcU6+jaar/Z7XWBWjdfHX++IO1h6pTPkkPAR53u9yv8iBqTP5Z/lJoRxCZkqk92iKnoA
	 ciDQFldMX++USEMtjVyzy+caM8JAVSr3K2O1avtm494NPcyvjy4CxJJbJvhaW+X3+tg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796567251;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lJVvZxglLDOdq9VyM7ofj59/GjYhMNCgBwQPLmk6MQA=;
	b=cJ61BBvrbfJMFL7/NGrpL0fnoEfbueTjQc5xTYT4Zr06729KEAPfgk/4VRxwhmLE827M
	 c70Pwh+iFZaT4nNhfT+iZDS8FO3Kh1sCi2C8Om/f7tpT47HRjN0V1eQwkhJfgzhuj4G8f
	 vGO1muz6GRxdCVxWzHtaQShh8S0b7Gv2l+XhIHX9zspsENfPdmZN6I9rSPZVSsbbjth7t
	 8gzJWBhn1Sfa2+qM7c2FEysNXXbxKAzPCtXQXzf81nobGSOhFxZEWJ9QVOkx5o2Le5qqX
	 qo2UQ4xWZxboDc0o6cZ8mnfvkt2ufAukrVsU3d/MYD53TPcflJdBW9eAvGSO0x5feYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EB091F00A10;
	Sun,  6 Dec 2026 14:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567251;
	bh=lJVvZxglLDOdq9VyM7ofj59/GjYhMNCgBwQPLmk6MQA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KAbl5kQ0Q/OxbY9H+KTnRJobSg7TCRsOyyHztUWet/9IJpu3FIZUA5vK/3RckTgvL
	 KmQ8QMywxpys7B1sMnD+dCGCV9zuYvRE4vJITxJhaBVt6AAPCP8dtp0uHrl7qQqgcl
	 txYjzjRNK2sWK/NWnBDSxEFbROQUN9/flXF7pJnG4BnKngOXL9ES3Wuxkxp9XGetCY
	 ZqWieCvge6GhFJtdDuouExJ6jZei6JjJkAy/CPDZBpLXkbrpynfw07YXRAS0vnO8zh
	 Swau9tjQM3NDx8JWQt5Lf2tqnAIA1dTxu/5CU59HOPljaY3LgDCVdiv/0VkgKvh9Su
	 Gi+oa8ouIOe5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 940E8507A9;
	Sun,  6 Dec 2026 14:27:30 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:27:22 +0300
Subject: [PATCH v9 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-b4-cs7542-nand-v9-2-b79bd1478bec@gmail.com>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
In-Reply-To: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796567247; l=3199;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=8RZ0tbm3AYs2cm4bvjpGok6cBBJ1DdFF359gQc5xLFQ=;
 b=KNdiO2+pBNeE1h1x0JW+aZ0slgTgRB7S8T/2vgqx8MvdSn+hskzHFpaHq3XHkRsLStpv2WgCn
 f36KPQbfXjwBverGRSUUr0CNWB3VkzkHbBGEjXKG4g7HfDMhAt+c7tk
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the flash controller registers, optional banked data aperture,
AXI bus clock, flash interrupt and shared flash reset. The controller
supports two chip selects, 8/16-bit devices, Hamming with 256-byte or
512-byte steps, and BCH.

Inherit the standard NAND chip ECC properties. The example selects the
256-byte Hamming layout used on Almond+.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-nand.yaml          | 90 ++++++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
new file mode 100644
index 000000000..7c9953c59
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mtd/cortina,cs7542-nand.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 NAND controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The flash controller has two NAND chip selects and supports 8-bit and
+  16-bit devices, programmed I/O, hardware Hamming ECC with 256-byte or
+  512-byte steps, and hardware BCH ECC. It is on the AXI peripheral bus.
+  The data aperture selects a bank through the controller registers.
+  The flash controller also has access to the shared SSP DMA engine;
+  the programmed-I/O interface does not require that DMA resource.
+
+allOf:
+  - $ref: nand-controller.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-nand
+
+  reg:
+    minItems: 1
+    items:
+      - description: Flash controller registers
+      - description: Banked NAND data aperture
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: regs
+      - const: data
+
+  clocks:
+    maxItems: 1
+    description: AXI bus clock
+
+  interrupts:
+    maxItems: 1
+    description: Flash controller interrupt
+
+  resets:
+    maxItems: 1
+    description: Reset shared by the NAND, parallel NOR and serial flash
+      interfaces in the flash controller
+
+patternProperties:
+  "^nand@[2-9a-f]$": false
+  "^nand@[01]$":
+    type: object
+    $ref: raw-nand-chip.yaml#
+    properties:
+      reg:
+        minimum: 0
+        maximum: 1
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    nand-controller@f0050000 {
+        compatible = "cortina,cs7542-nand";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        nand@0 {
+            reg = <0>;
+            nand-ecc-algo = "hamming";
+            nand-ecc-step-size = <256>;
+            nand-ecc-strength = <1>;
+        };
+    };

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
