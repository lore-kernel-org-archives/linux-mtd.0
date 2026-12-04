Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CCE606A68A
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 14:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yUzNG5mB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwjgCtmv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aczyVKK7h69omlDtKJxVUycbud5svB5SErIbe5Mp2Zs=; b=yUzNG5mB8HGXbHOEnEFl+Q9ER2
	hEbkh5kb7IVG1r1WCOEeiack7mFQiN6Lqr/edDv6g1EwSuZ0BVQBHx7JAqYiixqFC+XS5lpe3Dl42
	Wi/KLPQM0VzOik766hhQiEFDQuw0O9bTVQLmktjezS1S2vBKePsbHAT51HkKRhQp+avi3vz+Nujyt
	Sw/+5W5SnConI0TznvfSHG8oZ+lZ7U4NVdODbroucIu6uvyi5Ils/UvJUZ7UHJ3OqyAmD5mR3BpOB
	TMWRw/HqvLByujUUtQ0iwve6XxFFv0k1AfbMgKrn27g5W8ytnOi/v3vzRoC7y7A3cA4cM+wFst4pA
	ySa+TtrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtP-00000000WMf-0asm;
	Fri, 04 Dec 2026 14:04:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTtM-00000000WLO-25u7
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 14:04:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B17F2627C1;
	Fri,  4 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393043;
	b=OE60gKxKSn/6qejcOBfgK6s41+2hnUqOHEJ0WYqXTTpbleUJLYpffp2V66R2cyE7lxA2
	 mxypM0Oj6R5yjX3QxiHLQkbu53oLb3lVJnoSawSt0GP8PE1vn8M2wjeXubuS0rkmors16
	 F9AKu/CJrFPzpkRmxGS1ISbab4rQtm6txPAWRqF5lGxYheTgZ7fCipgPYcUsfYTRFDjV7
	 WQzg0+BIe+qM7lb3pXTFYQpNXRsI3ZOHRoQG1EuPfvePHVirI5tTY08wGBvwqrnf0QaKa
	 mW1LtZvtY6r89xl8d9KDVrERi5wepSKJSjx/4lmYTJL5bfCYOOJoRWftbeLRvVcmtVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393043;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q/Wmrto91usbvOjnTaqTbT9rfw7km0W7u5ujUYqLJVQ=;
	b=tAxDCntS1IoTSvdOFX/cZqHMTIYLC2SCZnGfaTwz/swADqYUPhYg4PqiwyqA8lMjNYdz
	 6Yz3ASiZoTAULcFOzf63cAwTdpncVNhgHYE4HvvtY1u53d7WrEiQr63/qIPVtTBVPaA0J
	 I73o869OJgiNwP8tECUJw9AcXUz0jrEHWowDTFxIklCyVq4oE3Gd58JpihV90TBKxe3ru
	 FqafCXHcmXEyBzoFe83pDBBUn4RUhLeQoyFxn/Ll3eyGAH0mXopZHvyX5A53buJ1aqdcg
	 zkA7gkMEzauVVk8Qf5N9escBLGBr6aPiDTVV68cc2tmJ1Szdh/MwsjOT3AatXrfsTWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 822AE1F00936;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393043;
	bh=q/Wmrto91usbvOjnTaqTbT9rfw7km0W7u5ujUYqLJVQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BwjgCtmvbh2NpdrmobuatLLADP88j8ad8zDd6ALRtO3gU4Lu8rLc8inaz3BV5eFZ0
	 HsrwjDoDcpV2tUPWS1KhWJ5/0gJYTiHTI16Kx1dPsCFj6MV71XayUMbzVKNnycf4T7
	 fWDCOU9w7XudzH3ljnjBnrQWtRPyYrSyKwevcsBK2ByhYpgm6thTq57NJr+0crBr3S
	 ihcPTeE60nnfaG3pkOw/hAGtYgILgmNPDAFH20zjM80IUs1ZMW2MtiTKNeP68TcYIJ
	 wzjihrzW5qVFP9iBlMNjuJCHHvb9FPXD9jBdQJ+QG4tVQGNNX74ZbbvxBt1CQdYn+n
	 /tGu4axkbO5bQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1377B4DB28;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:54 +0300
Subject: [PATCH v8 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
In-Reply-To: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393032; l=3187;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=l/KB6cFbmBpXvzhcDw1/+l0KgFDywWxM4R9nNpLhYsY=;
 b=CM9bZnDIYCwulL1VX1ePdedcqG2StuAb8plNJWC95UGezXLx+XftRBkOF8onpbXhzzCCD+HuV
 egG5GV85sK7B2L2B1+0us76MFrxckEsSOO/077z5LfNt9AL42PoOqiM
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/mtd/cortina,cs7542-nand.yaml          | 89 ++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
new file mode 100644
index 000000000..3bc5b1411
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
@@ -0,0 +1,89 @@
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
+    description: Shared flash controller reset
+
+patternProperties:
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
+            nand-ecc-mode = "hw";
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
