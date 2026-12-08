Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482D3606A32D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 06:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WN5NB+mT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU2UQ4HG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ndMj2UwQkAHdpYCzSmDIp0D6BZu/WJ/GUYc/Cf9Qj3k=; b=WN5NB+mT9ilIdukrfk7eF/gSBh
	P1ggEj8B8FatQC8GhsIpGD32glYnAT2oLZaoi+aucS4dQ3EzttpPHoryKKYyxXaQcy4nwBsbHaFHd
	WJCN+dfi8vQVBph2avS5O13j2uwWqNHkpEjDdyvgAcCxS8dkRXUhzyKu3pG+aJC50ikC8De1lwLAm
	s8xljKcPb+Z+SUmnI2+lnbGmVAp66ovin5bdCBrPnsWxKP58i39DRGeJ1jFssbG4aNweBunqQSVx7
	4sy4Bc+S1Nry2eMxXe5TGqVQlAHtoYGDCM92BKVlRI5/6zGW6MpzMVEy6IUCARDSSpZG20pDVxwzA
	gGpmWOOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaodN-00000008HAq-2KRp;
	Tue, 08 Dec 2026 06:25:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaodM-00000008HAE-1dJ4
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 06:25:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D2C944968;
	Tue,  8 Dec 2026 06:25:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796711103;
	b=Czef8nDwlv8NDy/IwX/iMnN3VF6HlYjdobzu6ZnfZyvKC/DQY2zUTUHypMUdHKeqNbDf
	 YRy/302vMBo8R26iDe39/raNb5jt7olaqhTJZmg6Q3cA+Z/03vxtidAQTZf/DKpF2HXM5
	 /igUwex++TUqqqkoXFu8p2dVMQWqLYsAcjP3puH7BtaRn39zXxFkNy8YxGSJey5hkaW7k
	 0nP09AAJZxK9Suw9K1slqJ/FIQvTxKtAhJqks8o9FocL9eXU3USGKf3grYa8sZNzrRjgf
	 JSS/VY+oYqNbCod3T39F3XIRD/tWm65GWEvqOSe/b15gwylS8rUX7Hhc08csaCoNthg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711103;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Uq2n/zlqROE9wTNGhm4rSmw5t6qQvoDD2dPD1YwpHqg=;
	b=kcDU29oSkOC3BRDnnQ/CQCJGDteuyvu69rIRHYG7wPywbsiqKKBMHH2bJh00+2D974cm
	 kzICxn6qe/o3Ryyj2TZHHQIlHI5S/k+xWUa6lc0uvcthdQffGJr+cWj/lux5pBLtWxIhb
	 10v5XT0W0EMItvDKUgyjFTjT0CEkxhoPeclLB40dPUoJFTbroqMebSliWEIgUyB4KYdFW
	 TOztrlmg0fVTPj5ZaLvd+2XKhGIsNC3/++SvEvAkUcNIFk1IXybQC244Dsn5RvLLeHu0J
	 Vpqz9ivhdHo7DYSqcbJtvQL8pau5/0tfGCdlN4w0ihjV7Uz2+GNRj0at2k2LGJrCwig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1D671F00A06;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711103;
	bh=Uq2n/zlqROE9wTNGhm4rSmw5t6qQvoDD2dPD1YwpHqg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lU2UQ4HGgv020WrMlTq7zQWBFkPUEgpwqr+vKYCBcKWF7niRkphMeeWQNYPcybpMk
	 FWtFZMIcwTl8J1OA8biGKKiv5Dr87H5KwXh5orMGkWgGWkAmOVXV8oqxQSiGvwFVBd
	 U6HRIHtAkC/Ey9cwfTE6P9oAI5Ejmnr2FXggNC2TknaIe+J3JYVBush5eI71ydbZvs
	 rc7FUiUc9+IUTg4mwryxgqjXAnPPqnA+8R6A5yH84qhO7q5Yksx6Beq/WNtl1hYap4
	 Tt0r1At4QkyHyiIIlNsFux64usaVspXfdCavlVhiWlPW6OpwnGHpoE4s9JE7MbuLfj
	 rLfARQD+x7GBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69E0451194;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 09:25:01 +0300
Subject: [PATCH v12 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-b4-cs7542-nand-v12-2-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796711099; l=7213;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=X1fvgs8Mjv6uFk6pBIHxve9tlmSa2r39pSoWd/Ktl4g=;
 b=BXJUnaaFF+k/x+B0+akCdNiHUOamS493TRBlkZrledsQgwEBhBtswMPZeqLXn96EPY62jaMe0
 bYUCDbAcR7JDNbV2Yfn9nA5HqmH7tEp9UFri+g7h/IMirJpaK1VGt6J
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

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-flash.yaml         | 218 +++++++++++++++++++++
 1 file changed, 218 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
new file mode 100644
index 000000000..8e3a08a81
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
@@ -0,0 +1,218 @@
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
