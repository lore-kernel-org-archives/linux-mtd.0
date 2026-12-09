Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE553606A6AE
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=opjXSfyg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR5vs8ps
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rKwYyls3G3xx4ZecNPz6uzp0CC6dJ3LbVykaIUv2v+g=; b=opjXSfygdBdGPsvYNC0LKDGRQh
	fWE5SqjgCosMPmd8H2kogD9P2G6gsdhk8uV1zoDEP/PcIZFDKCtivy7p7oS3uQLN4vEUxDLE1ISMX
	G7I+EkdMLv0oeZrdTuo3I2fWSt8w4+WE1RREYtPOkHJBMteFANT1Sp3ViSEeVXlmbwNsLiRVvJLJQ
	+x8KybBwBcrtHQ5rdYBqI9TvvzY6ICRzBzpwHTwEThcFNWXC5EHD4hrh70Gsdajea+2LqdtPXR7aZ
	ww8yCgZHG6kRMRwOCH05tlmB/W4OxXjbajd/M+U+QV2U9GWX7QpS67sa6O/ssmmo1msSROxTFPEsf
	75KdjKzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExK-0000000BZO9-0gpM;
	Wed, 09 Dec 2026 10:31:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbExE-0000000BZMN-0vvK
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:31:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D940843740;
	Wed,  9 Dec 2026 10:31:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812279;
	b=m2Igi3eDf/NShTz0bvnPMOT0lWfOTO9hMn3yM+PQo/VjMIHmWBpNjv6Bwpu5YgdKmXt6
	 SbTBGty/DAKxiowt5p75gpozKDV3Qh1bJHll9o11jn5B7Bq6UIBbCy/bzmdDaCBmbQffe
	 QWngknu0+0H5OVbdFVesL6Fz8putky1EvyKe2NSCKwGO/KEkgQqoT0CZDVCfxyTQdEBSQ
	 QjGEcZMawFESxJDUcvExhCvd2lwogZJparota7ta+rp+To1u1lGSsMyqeVeC8OY6g3GKV
	 oMvBhwuTeOldIw739m/VPhjzBpBNRfVNIDAl84F10MD7TIwYTteTEd3A72v6rCEwH5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812279;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=unLoST5mplkVZuz6c9FM+EsvCHsT9/XeKfpxxqpqi+E=;
	b=XGf5o23exyLxrADBhC6Kh3VJktpQ2gV0RrYNsWDmthg7gvBmGf6KIHnA6qf0hs5nbdxi
	 P9B0Ez4z1Yq+nqWGyyPJSc712O5Ui+rWS4jBZ3VIEl1boZC4AuP/TP5+Cm3YxisyTUIi1
	 yJqPnhJCB+TAJg0FwdKhnxUpWHh98OYm+W3eLt0jl5knPYvhcPGs+hSnf3NZPSQlBsglF
	 FiapBM8Cf35pGHIj5XjU+Ffa+5fbm1al1hpuawOd/VW1vpBY6Egqthu1rX957AduUjK0i
	 h0HRbLReRqxkKzgFnhAkvakDzYDuc2NDXEaxWHagtwoDJ9/S2bhsYNi0MLAW7Pf1Z1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D6261F00A04;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812279;
	bh=unLoST5mplkVZuz6c9FM+EsvCHsT9/XeKfpxxqpqi+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MR5vs8psm3IPQ9ThZm0VqAk+A7Uy8Zf8fzG6Arn46sIubdv6DSpPyhuwnjoIaEQcF
	 L/+Y9LkJg9+DwZ8DXYRD+QwmW3GZ2Bo3bLGmn/NdTJoD+ItfcpFunLodFzbKmvEJnw
	 5wotr8WEjCS/4OeQvnSP5Ji0+l+vsMOH52QofsO6PZXnqLBuVg83g5ts++oRXnV++7
	 KOL9NNniLpKqAV84iccXrOtzR6h1OQG5zVMJzhIZEXeZpaI8Enx1D0sVO69a6uzYP3
	 sF7LYDSolj49ZhFSKfPhej3p2RM+fvfHH57In3PONaay7Geg4KpqWqLhdLstd8cGs2
	 sgdNvxA7HGyNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 191B751859;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:31:18 +0300
Subject: [PATCH v14 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-b4-cs7542-nand-v14-2-4f422ea36109@gmail.com>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
In-Reply-To: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=7518;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=sNyE/e/e8b0eITHnVcHWJdlOd4kZ+W/iZFil3aBaBz4=;
 b=AecJFFxsi/3UJES6c7WHLoGBOBRIlp8yf4tJgbZuAFOVl6m5TjizaxpwMF8LHHkNTDy8EGZfh
 +64mIxHkB0NB+iprFw65a9i5tIebb7mprNuJPn2D7twhkpK5/Qe5se/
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the register bank, banked data aperture, clock, interrupt and
reset under a single flash controller node. Its NAND interface has two
chip selects and can use the receive and transmit sides of SSP DMA
queue 5.

Use the generic memory-controller node name, as the node represents
resources shared by multiple flash interfaces.

Describe parallel NOR chip selects and the serial command interface
under the same controller. The banked aperture and the mode selector
are owned by the shared controller.

Use the common NAND chip properties. The example uses the 256-byte
Hamming layout used on Almond+.

Codex assisted with drafting this binding and its validation cases.

Explicitly reject unavailable NAND chip selects so that the common
controller schema cannot admit them through its generic child pattern.

The child reg selects a native CE line. GPIO chip selection has no
defined role on this interface.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-flash.yaml         | 221 +++++++++++++++++++++
 1 file changed, 221 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
new file mode 100644
index 000000000..b0824d687
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
@@ -0,0 +1,221 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mtd/cortina,cs7542-flash.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 flash controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The CS7542 flash controller on the AXI peripheral bus has register space,
+  a banked data aperture, an interrupt and a reset shared by the NAND,
+  parallel NOR and serial flash interfaces. The controller registers select
+  the bank exposed in the aperture. The NAND interface has two chip selects
+  and supports 8-bit and 16-bit devices, programmed I/O, hardware Hamming
+  ECC with 256-byte or 512-byte steps, and hardware BCH ECC. The parallel
+  NOR interface selects one of two chip enables and extends the address
+  through a register. The serial flash interface uses its own opcode,
+  address and chip-enable fields. The interfaces share the flash type
+  selector and must serialize operations that use the shared resources.
+
+properties:
+  $nodename:
+    pattern: "^memory-controller@[0-9a-f]+$"
+
+  compatible:
+    const: cortina,cs7542-flash
+
+  reg:
+    items:
+      - description: Flash controller registers
+      - description: Banked flash data aperture
+
+  reg-names:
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
+  nand-controller:
+    type: object
+    $ref: /schemas/mtd/nand-controller.yaml#
+
+    properties:
+      cs-gpios: false
+
+      dmas:
+        items:
+          - description: Receive channel of SSP DMA queue 5
+          - description: Transmit channel of SSP DMA queue 5
+
+      dma-names:
+        items:
+          - const: rx
+          - const: tx
+
+    dependencies:
+      dmas: [dma-names]
+      dma-names: [dmas]
+
+    patternProperties:
+      "^nand@[2-9a-f]$": false
+      "^nand@[01]$":
+        type: object
+        $ref: /schemas/mtd/raw-nand-chip.yaml#
+        properties:
+          reg:
+            minimum: 0
+            maximum: 1
+        unevaluatedProperties: false
+
+    unevaluatedProperties: false
+
+  nor-controller:
+    type: object
+    description: Parallel NOR interface on the banked flash aperture.
+    properties:
+      '#address-cells':
+        const: 2
+        description: Chip select followed by byte offset within that chip.
+      '#size-cells':
+        const: 1
+    patternProperties:
+      '^flash@[01],0$':
+        type: object
+        $ref: /schemas/mtd/mtd-physmap.yaml#
+        properties:
+          compatible:
+            contains:
+              enum: [cfi-flash, jedec-flash]
+          reg:
+            items:
+              - items:
+                  - enum: [0, 1]
+                  - const: 0
+                  - minimum: 1
+          bank-width:
+            enum: [1, 2]
+        required:
+          - bank-width
+    required:
+      - '#address-cells'
+      - '#size-cells'
+    additionalProperties: false
+
+  spi:
+    type: object
+    description: Dedicated serial flash command and data interface.
+    $ref: /schemas/spi/spi-controller.yaml#
+    properties:
+      '#address-cells':
+        const: 1
+      '#size-cells':
+        const: 0
+    patternProperties:
+      '^flash@[01]$':
+        type: object
+        $ref: /schemas/mtd/jedec,spi-nor.yaml#
+        properties:
+          reg:
+            maximum: 1
+    required:
+      - '#address-cells'
+      - '#size-cells'
+    additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - interrupts
+
+anyOf:
+  - required: [nand-controller]
+  - required: [nor-controller]
+  - required: [spi]
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    memory-controller@f0050000 {
+        compatible = "cortina,cs7542-flash";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        nand-controller {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            nand@0 {
+                reg = <0>;
+                nand-ecc-algo = "hamming";
+                nand-ecc-step-size = <256>;
+                nand-ecc-strength = <1>;
+            };
+        };
+    };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    memory-controller@f0050000 {
+        compatible = "cortina,cs7542-flash";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        nor-controller {
+            #address-cells = <2>;
+            #size-cells = <1>;
+
+            flash@0,0 {
+                compatible = "cfi-flash";
+                reg = <0 0 0x01000000>;
+                bank-width = <2>;
+            };
+        };
+    };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    memory-controller@f0050000 {
+        compatible = "cortina,cs7542-flash";
+        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
+        reg-names = "regs", "data";
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        spi {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            flash@0 {
+                compatible = "jedec,spi-nor";
+                reg = <0>;
+                spi-max-frequency = <10000000>;
+            };
+        };
+    };

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
