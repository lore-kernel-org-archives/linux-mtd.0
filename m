Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CC6606A33B
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jlNa5zXF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D48Ah/6X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NdfIYJYIGayTGypEmLd2dmwpTFSe3Tkj5GUHo/Db6iM=; b=jlNa5zXFjA3MSkoruBa2bQlWsl
	1bAuV7bXx74sqtdUsa6Lp/7sLhqmQgnh3rbkHUheGB3srn1kNsYoyc0xBVFoAbJ/5gpLzT9HUKlB5
	Ai+/AW+tpSu+tuf6OgfBeJ9JZSKDmvEiu/UODD4bOQpIElxd+d0TIbFswjH6V2azznK0ZlNdU1eKc
	7O+7qgra8MjLaXAEVxeWsayWIHBQvV1+lcB+c6TbROZMRcVYeiaIFEZGCycrWuLShcWrcyJzch0Hc
	7ELQwoxUT0dsEMnngXe6HvLL8K2pZgIdRTgTINCj8kNpbykYrnx2eoB94/V2HwenGOlN/1ncjSDZs
	O9cgtHEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevab-00000004y89-0b37;
	Sat, 19 Dec 2026 14:39:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevaX-00000004y5P-2iwj
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:39:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34A76404A9;
	Sat, 19 Dec 2026 14:39:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691149;
	b=FYAuHnubWNOwSse6s9ZELJtO5QT1SqGiTmckFe5NffrZB6DQOAE+1F1nX/mq0ljrrQgH
	 Cr68GVND4KFw8/uYEi6FaKJa5ScrHF6UeDAGX2PmNjrvosZH2/YvHmnCPvozOMS9emxmE
	 hNy+FZItVSv9EFXjMjxwiUbQC5oNlDMXwpKR66r9R8Tb14zebZlv8tVkaCir2ZxBh7hn/
	 LthqmU9MeOo07WGISWtZdBX0cWT8qrUY1piuICYohDRAGsX9n1qZUF2tkTHJXMS5wCKTf
	 0nOZSp+jQkZEZ4MpxqHcIMNZB8wfTfLKL9HnxwDQ85RbDLUR0ugXiaKm93awDfnvz3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=46htkZoQIZkJzQ8qP29NzBXRJeiJY6NXsSATyANiuLI=;
	b=tKbyypC3GCZ19D2gxVPo8qs0+xwIH3YMYmnAP7dUCIBBgxkaPD+oZ3J86evTYg4kv8Jw
	 3q+oN65aSxx3tqpwDhBMPPP0Oo9DmaH0ulDy3qVudLDult13V7qG7Pf9yIDA3ANdt/hUC
	 kQk27Qsxd60dsLznLeHSP7RhSrj4AKV0bB+yjthgDKezacrBybX1HX/8Zp7kiynD18817
	 bgbmymnn6JNiFGZaLXTSAdZoRlJHZ//uiYKWSSZSCBdqvDn863j2R1EDN88B4I5wifahl
	 lkk9uirDDzDPo543mZivLEdpNxv38KE+UxqvfV11bqos5eBNnrOlZBrI7jkwlMjQFNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9591D1F000DE;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691149;
	bh=46htkZoQIZkJzQ8qP29NzBXRJeiJY6NXsSATyANiuLI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D48Ah/6XxjrDCaUTuGYSiQRQpmWlW8wfkkCzZWbttbQKsfnlmeV+vCAzJ6O/UEMrj
	 jTvh5X4YmgOV7tle87gH86Z7eZiO7NU9VRnwprgi0sY3XwIxiUgenqtjMZ7oHw1ZCv
	 bcyqOi+psW9+VRbVa9r/FEyb8Sedh/SbQv1g7J2/SFMaV2LP458Dfcl5VSE1Tg5sOW
	 tue9lMUyqYtRpv2osHUSphNzc+kZTV6z3yo3pbk+omR+fS1UU/H51dGb4z6ce4u8+K
	 cMZc7h43J2yn18IBh0PTzoBnOxUqtZsAeA2Uiy6nBJfrvlzygGW7Omk3A7Hfoh5HPJ
	 MubSrQX/4hVQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D442F558EE;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:08 +0300
Subject: [PATCH v16 5/7] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-b4-cs7542-nand-v16-5-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
In-Reply-To: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=9957;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Be2Pu5Mq0puKvvxoMaYXsS3FISroOFLOY0skECMlJzg=;
 b=/EJNrAcbkwpP35HMTxdgcsTyusl5AFNwhQZtMogUwY8XTcZew+Qc3wzyXE2MmboRC8CBDlCVC
 j/bcSl/rJFKAjy+xeHyz2pupHDkfyyYC9/3gwFcYvm6uDcUtIbtFypI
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the register bank, flash data aperture, clock, interrupt and
reset shared by the NAND, parallel NOR and serial flash interfaces.
The NAND interface has two chip selects and can use the receive and
transmit sides of SSP DMA queue 5.

Map parallel NOR chip selects through the common aperture. The
controller selects the NOR chip and bank before access. Define ranges
through both the NOR and memory-controller nodes so the NOR reg
property translates to a CPU address. NAND and serial flash child reg
properties identify chip selects and do not need MMIO ranges.

The two serial chip selects support SPI NOR and SPI NAND. Use
the respective schemas for device-specific properties. Describe
the native ready/busy input and the on-host ECC algorithms.

The example shows the parallel NOR window used in direct-access mode.

Codex assisted with drafting this binding and its validation cases.

Link: https://lore.kernel.org/all/sashiko-outbox-265138@kernel.org/
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-flash.yaml         | 336 +++++++++++++++++++++
 1 file changed, 336 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
new file mode 100644
index 0000000000000..1b8e383290e9d
--- /dev/null
+++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
@@ -0,0 +1,336 @@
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
+$defs:
+  nand:
+    type: object
+    $ref: raw-nand-chip.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        maxItems: 1
+
+      nand-rb:
+        description: The single native ready/busy input is wired to the NAND.
+        items:
+          - const: 0
+
+    if:
+      anyOf:
+        - required: [nand-ecc-engine]
+        - properties:
+            nand-ecc-mode:
+              enum: [hw, hw_syndrome]
+      not:
+        anyOf:
+          - required: [nand-use-soft-ecc-engine]
+          - required: [nand-no-ecc-engine]
+    then:
+      properties:
+        nand-ecc-algo:
+          enum: [hamming, bch]
+      if:
+        properties:
+          nand-ecc-algo:
+            const: hamming
+        required: [nand-ecc-algo]
+      then:
+        properties:
+          nand-ecc-step-size:
+            enum: [256, 512]
+          nand-ecc-strength:
+            const: 1
+
+  nor:
+    type: object
+    $ref: mtd-physmap.yaml#
+
+    properties:
+      compatible:
+        contains:
+          enum: [cfi-flash, jedec-flash]
+
+      bank-width:
+        enum: [1, 2]
+
+    required:
+      - bank-width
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
+  '#address-cells':
+    const: 1
+
+  '#size-cells':
+    const: 1
+
+  ranges:
+    description: Map offset zero in the controller to its CPU-visible data aperture.
+    oneOf:
+      - items:
+          - items:
+              - const: 0
+              - description: CPU address of the data aperture
+              - minimum: 1
+                maximum: 0x08000000
+      - items:
+          - items:
+              - const: 0
+              - const: 0
+              - description: Low cell of the CPU address of the data aperture
+              - minimum: 1
+                maximum: 0x08000000
+
+  nand-controller:
+    type: object
+    $ref: /schemas/mtd/nand-controller.yaml#
+    unevaluatedProperties: false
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
+      nand@0:
+        $ref: "#/$defs/nand"
+        properties:
+          reg:
+            const: 0
+
+      nand@1:
+        $ref: "#/$defs/nand"
+        properties:
+          reg:
+            const: 1
+
+    patternProperties:
+      "^nand@[2-9a-f]$": false
+
+    dependencies:
+      dmas: [dma-names]
+      dma-names: [dmas]
+
+  nor-controller@0:
+    type: object
+    description: |
+      Parallel NOR interface on the shared flash data aperture. Each range
+      maps a chip select and byte offset to the aperture in the parent
+      controller. The mapping assumes that the corresponding chip select
+      and bank have been selected in the flash controller.
+    additionalProperties: false
+
+    properties:
+      '#address-cells':
+        const: 2
+        description: Chip select followed by byte offset within that chip.
+
+      '#size-cells':
+        const: 1
+
+      ranges:
+        minItems: 1
+        maxItems: 2
+        items:
+          items:
+            - enum: [0, 1]
+            - const: 0
+            - const: 0
+            - minimum: 1
+              maximum: 0x08000000
+
+      "flash@0,0":
+        $ref: "#/$defs/nor"
+        unevaluatedProperties: false
+        properties:
+          reg:
+            items:
+              - items:
+                  - const: 0
+                  - const: 0
+                  - minimum: 1
+                    maximum: 0x08000000
+
+      "flash@1,0":
+        $ref: "#/$defs/nor"
+        unevaluatedProperties: false
+        properties:
+          reg:
+            items:
+              - items:
+                  - const: 1
+                  - const: 0
+                  - minimum: 1
+                    maximum: 0x08000000
+
+    allOf:
+      - if:
+          required: ["flash@0,0"]
+        then:
+          properties:
+            ranges:
+              contains:
+                items:
+                  - const: 0
+                  - const: 0
+                  - const: 0
+                  - minimum: 1
+      - if:
+          required: ["flash@1,0"]
+        then:
+          properties:
+            ranges:
+              contains:
+                items:
+                  - const: 1
+                  - const: 0
+                  - const: 0
+                  - minimum: 1
+
+    required:
+      - '#address-cells'
+      - '#size-cells'
+      - ranges
+
+  spi:
+    type: object
+    description: Dedicated serial flash command and data interface.
+    $ref: /schemas/spi/spi-controller.yaml#
+    additionalProperties: false
+
+    properties:
+      '#address-cells':
+        const: 1
+
+      '#size-cells':
+        const: 0
+
+      flash@0:
+        type: object
+        oneOf:
+          - $ref: jedec,spi-nor.yaml#
+          - $ref: spi-nand.yaml#
+        properties:
+          reg:
+            const: 0
+        additionalProperties: true
+
+      flash@1:
+        type: object
+        oneOf:
+          - $ref: jedec,spi-nor.yaml#
+          - $ref: spi-nand.yaml#
+        properties:
+          reg:
+            const: 1
+        additionalProperties: true
+
+    required:
+      - '#address-cells'
+      - '#size-cells'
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
+  - required: [nor-controller@0]
+  - required: [spi]
+
+if:
+  required: [nor-controller@0]
+then:
+  required:
+    - '#address-cells'
+    - '#size-cells'
+    - ranges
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
+        ranges = <0x00000000 0xe0000000 0x08000000>;
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        nor-controller@0 {
+            ranges = <0 0x00000000 0x00000000 0x08000000>;
+            #address-cells = <2>;
+            #size-cells = <1>;
+
+            flash@0,0 {
+                compatible = "cfi-flash";
+                reg = <0 0x00000000 0x08000000>;
+                bank-width = <2>;
+            };
+        };
+    };

-- 
2.53.0



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
