Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E85606A33A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3wIpMDsC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0SrpSfI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aJ6mp9BJlw/91M4EZCd7a/zMJU882fr0oTbcTMOlD5E=; b=3wIpMDsC2QWksmjMgmnpR2dHVS
	8z0IrqWCwOXPQI0fD4Mb21FscYR8v15+gAvr1kFbipERZCLGmQKG073JgaORoeaF2B9a5XdeFcEF6
	wrwAMQSgq+M+XMY/EiNcFJWK7lwjc6rkhwtpy8oj52lPRLsxMTidILlIBgP1BWPaAHxm8iskDbbP4
	QI7Par7udD0QDNVENBxvpjFgbuOcoQFsCfd33GIop+HYLFZHeJDbyuLaJLxYMxGNurf8HXL+1jv4V
	qk3cu9krMKmv1nCdygcLkTP+EkMBSbiIW/HVGheF4xycmYS4bGgp1K0/yxLQNvwiARvJAXv/Qy6pR
	vhlKj1Pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgp-00000002bHk-0qcU;
	Sat, 12 Dec 2026 06:34:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgm-00000002bGb-0jN7
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:34:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72B97612B6;
	Sat, 12 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057275;
	b=i+n3RABfSKsLvqA6wTuU3pT/bMappqiktc29ZSzOKiiBCrR2hBxEBd3zryTaEh8+9qp1
	 3YFiOm+HPILhuje+LvE75+q19KUVKyQfGXAm4ecn8k1vH0t15MtLTUvRc8QmMEt7uQ3Zg
	 oaTnbBzHZx27gfoFbWXo2BTMQOuO1Y1kn+gtO652qH0TddF1QfNZSRn/kupbhKGKiZuvE
	 H5XIn92wZYek7aEtYItXG0zF73b/2hP0T8XNNyhiujH8XqnoWNPub21o4gK/VX3sbt2Vs
	 MuY6ZiFVTOlX1b0sJtR5l5hTJ9Et/T2MjvDXJrrAXfueTE/kQFQo6N1FOe7JtN4qeAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lgocDENZL3r5er0itbE5vAZ1Or1z1SPIWb1jJvzSs9U=;
	b=FPwUj9e1r9zP4mcnRlhw8gmjyItKlDpjDjksIrikeZ8zA0QnenLkAR2/Jx++TCaSS5HI
	 AMmEEV5V8yPBYya63UnwGPLWDDFKWK3IDhIrbXeY8VuGNdv6pYI68mU3w4nd/jdALUOl/
	 zsfZ/V6uc+Fj+cHj4rVyM1qMb1jKlP2x6D2x6Ige0jw5ANo5IPuXtVzKNSYVFlNQDO6Eg
	 j48At1imIh9DEeXs/2GNxwXMfvlhGfbIFz37OBiGMr5shMckZnpinXVxaYC7Otx8dmxP4
	 b3bUTml02etX+LLqyOXwsBEDxiVG6wthcT3AXh7r5+18pwUWFcP0fw4yyqYJJ55WDRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36A6D1F01564;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057275;
	bh=lgocDENZL3r5er0itbE5vAZ1Or1z1SPIWb1jJvzSs9U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j0SrpSfIlCTlitzxqsQLhEzMhDvXn0skkD+KUjljLCWVnKcTZT1MnpfZmCdjsNIvN
	 XmIijEWr10eMPgRvD9do2jOMG691xtO9YpicJP2svoAQVbPqW0ktj4obiiJxCp0Xqn
	 twrE3pjTSfBiTdEBUAE7tNwGLKD6htDHiDD7va4+1OP2pn3FOb53monDX6NjsY3omO
	 ao0KFR+qJpnstqKJ60gx//d/VrkGo/nPz28fOWgmp09mx0H5yVDDqLzuemz4Y/MV/b
	 6jeYWiPm44RdeWtgR7j/tKJOZj7Sk1joKgy02kEKP7yD80YL9yk9YBsJzPWbcTDQ4L
	 C4uQ6pnkD4O1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDEA652CCC;
	Sat, 12 Dec 2026 06:34:33 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:34:33 +0300
Subject: [PATCH v15 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-b4-cs7542-nand-v15-2-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
In-Reply-To: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057272; l=6888;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=3ZD5FE/ulkdTS0Fvwm0wcUTBdLGattV2at4Y2VpPvUY=;
 b=0BuUhtLViTkePPon5CHuk6eDyHwLgrBGisw5BaxJjlTfkpL6JPSwXcB/RxWaUAht2ZWYwhORq
 JkYR5R/rGYwC2h5XSWPUiKvEfU8LtCFTNQsjelGKN9rgnitObK/90A8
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

Describe the register bank, flash data aperture, clock, interrupt and
reset shared by the NAND, parallel NOR and serial flash interfaces.
The NAND interface has two chip selects and can use the receive and
transmit sides of SSP DMA queue 5.

Map parallel NOR chip selects through the common aperture. The
controller selects the NOR chip and bank before access. Define ranges
through both the NOR and memory-controller nodes so the NOR reg
property translates to a CPU address. NAND and serial flash child reg
properties identify chip selects and do not need MMIO ranges.

The example shows the parallel NOR window used in direct-access mode.

Codex assisted with drafting this binding and its validation cases.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/mtd/cortina,cs7542-flash.yaml         | 221 +++++++++++++++++++++
 1 file changed, 221 insertions(+)

diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
new file mode 100644
index 000000000000..0a1df3e62613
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
+  '#address-cells':
+    const: 1
+
+  '#size-cells':
+    const: 1
+
+  ranges:
+    description: Map offset zero in the controller to its CPU-visible data aperture.
+    maxItems: 1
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
+    dependencies:
+      dmas: [dma-names]
+      dma-names: [dmas]
+
+    patternProperties:
+      "^nand@[2-9a-f]$": false
+      "^nand@[01]$":
+        type: object
+        $ref: /schemas/mtd/raw-nand-chip.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          reg:
+            minimum: 0
+            maximum: 1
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
+
+    patternProperties:
+      '^flash@[01],0$':
+        type: object
+        $ref: /schemas/mtd/mtd-physmap.yaml#
+
+        properties:
+          compatible:
+            contains:
+              enum: [cfi-flash, jedec-flash]
+
+          reg:
+            items:
+              - items:
+                  - enum: [0, 1]
+                  - const: 0
+                  - minimum: 1
+
+          bank-width:
+            enum: [1, 2]
+
+        required:
+          - bank-width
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
+    patternProperties:
+      '^flash@[01]$':
+        type: object
+        $ref: /schemas/mtd/jedec,spi-nor.yaml#
+
+        properties:
+          reg:
+            maximum: 1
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
+        clocks = <&axi_clk>;
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x00000000 0xe0000000 0x08000000>;
+
+        nor-controller@0 {
+            #address-cells = <2>;
+            #size-cells = <1>;
+            ranges = <0 0x00000000 0x00000000 0x08000000>;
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
