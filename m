Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1566B606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 20:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TD7PqX3Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxdLS8f4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HBz+1sT9sFOVBwhG9kBJZ/7en7kcRix15su88dJNwVQ=; b=TD7PqX3ZTC7uC+w27V3c/DzpvZ
	eSpSqCk834M7jXb2tL0w+QDkI9sBuNZ7PI/25PTDv9QsO3b8Vcwv4Azqbg1jgVoZdMcTJSTXmQxxp
	M0AGldAQcTVvRPh+cPnZkmE46A5n4O6Tafe4q2O9+3ebhmyFLsvVpuQfDPLfof85DuqFGUPzE36RT
	SR9vgM0uLueIDjKPjD6f/Es3fy/SCM5kSgL7OaIk37urQfj+m+G8izUaW1DlzQUTvOK3J/tjZt5Wx
	bTgDMV5Ku5Bg38//kQ/U8fjXslM7f4G+ve4ONIhVKTDxgZLePcuRf18/3+FFUoEju1pRnu++fxPYZ
	KmSqkDcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbknV-0000000GXXU-0PZw;
	Thu, 10 Dec 2026 20:31:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbknT-0000000GXXE-43Cw
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 20:31:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF533624C0;
	Thu, 10 Dec 2026 20:31:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6493E1F0092B;
	Thu, 10 Dec 2026 20:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934682;
	bh=VB4DHoPyBPSaMcwFeMTzlie+MapsIJ9DxN2w3dwlYpM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JxdLS8f4kHSrJbrUqccmrV3UIIi5nQLkQW2IcgM8G52WaZpCtmLe0nrQtwp1vETWC
	 PfawSIJoKzRR0yXQ59SuIo+kzHjMo6MGCm+JMqEaf3SlUWSuf1kAWFWPPRSysI6IET
	 wVAKdLNAobfR8UN6RfJt8w18A7Y1EVU82mwvTSDmHKqTm9OsDH+beJ5CKllH3lNuR1
	 2Xl7iTa+s05Zgnw/j09L6mybEzgIUIJ2iearXTvbpM3jJBdx6wDI7//ZWiX2QprLzJ
	 nCuEAeSgiXMcjwyvfM082Pm8ahjwybzWtihRYNh//c2t1ZuA9z3JnBmvvmvpX3PaN1
	 uxMYuLAcCVTOw==
Date: Thu, 10 Dec 2026 14:31:20 -0600
From: Rob Herring <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-mtd@lists.infradead.org,
	Markus Elfring <Markus.Elfring@web.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
Message-ID: <20261210203120.GA1170147-robh@kernel.org>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
 <20261209-b4-cs7542-nand-v14-2-4f422ea36109@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209-b4-cs7542-nand-v14-2-4f422ea36109@gmail.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 01:31:18PM +0300, Fil Dunsky wrote:
> Describe the register bank, banked data aperture, clock, interrupt and
> reset under a single flash controller node. Its NAND interface has two
> chip selects and can use the receive and transmit sides of SSP DMA
> queue 5.
> 
> Use the generic memory-controller node name, as the node represents
> resources shared by multiple flash interfaces.
> 
> Describe parallel NOR chip selects and the serial command interface
> under the same controller. The banked aperture and the mode selector
> are owned by the shared controller.
> 
> Use the common NAND chip properties. The example uses the 256-byte
> Hamming layout used on Almond+.
> 
> Codex assisted with drafting this binding and its validation cases.
> 
> Explicitly reject unavailable NAND chip selects so that the common
> controller schema cannot admit them through its generic child pattern.
> 
> The child reg selects a native CE line. GPIO chip selection has no
> defined role on this interface.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/mtd/cortina,cs7542-flash.yaml         | 221 +++++++++++++++++++++
>  1 file changed, 221 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> new file mode 100644
> index 000000000..b0824d687
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> @@ -0,0 +1,221 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mtd/cortina,cs7542-flash.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 flash controller
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description:
> +  The CS7542 flash controller on the AXI peripheral bus has register space,
> +  a banked data aperture, an interrupt and a reset shared by the NAND,
> +  parallel NOR and serial flash interfaces. The controller registers select
> +  the bank exposed in the aperture. The NAND interface has two chip selects
> +  and supports 8-bit and 16-bit devices, programmed I/O, hardware Hamming
> +  ECC with 256-byte or 512-byte steps, and hardware BCH ECC. The parallel
> +  NOR interface selects one of two chip enables and extends the address
> +  through a register. The serial flash interface uses its own opcode,
> +  address and chip-enable fields. The interfaces share the flash type
> +  selector and must serialize operations that use the shared resources.
> +
> +properties:
> +  $nodename:
> +    pattern: "^memory-controller@[0-9a-f]+$"
> +
> +  compatible:
> +    const: cortina,cs7542-flash
> +
> +  reg:
> +    items:
> +      - description: Flash controller registers
> +      - description: Banked flash data aperture
> +
> +  reg-names:
> +    items:
> +      - const: regs
> +      - const: data
> +
> +  clocks:
> +    maxItems: 1
> +    description: AXI bus clock
> +
> +  interrupts:
> +    maxItems: 1
> +    description: Flash controller interrupt
> +
> +  resets:
> +    maxItems: 1
> +    description: Reset shared by the NAND, parallel NOR and serial flash
> +      interfaces in the flash controller
> +
> +  nand-controller:
> +    type: object
> +    $ref: /schemas/mtd/nand-controller.yaml#
> +
> +    properties:
> +      cs-gpios: false
> +
> +      dmas:
> +        items:
> +          - description: Receive channel of SSP DMA queue 5
> +          - description: Transmit channel of SSP DMA queue 5
> +
> +      dma-names:
> +        items:
> +          - const: rx
> +          - const: tx
> +
> +    dependencies:
> +      dmas: [dma-names]
> +      dma-names: [dmas]
> +
> +    patternProperties:
> +      "^nand@[2-9a-f]$": false
> +      "^nand@[01]$":
> +        type: object
> +        $ref: /schemas/mtd/raw-nand-chip.yaml#

blank line

> +        properties:
> +          reg:
> +            minimum: 0
> +            maximum: 1

blank line

> +        unevaluatedProperties: false

Move this up after the $ref

> +
> +    unevaluatedProperties: false

Move this up after the $ref

> +
> +  nor-controller:
> +    type: object
> +    description: Parallel NOR interface on the banked flash aperture.

blank line

> +    properties:
> +      '#address-cells':
> +        const: 2
> +        description: Chip select followed by byte offset within that chip.

blank line

> +      '#size-cells':
> +        const: 1

blank line

> +    patternProperties:
> +      '^flash@[01],0$':
> +        type: object
> +        $ref: /schemas/mtd/mtd-physmap.yaml#

blank line

> +        properties:
> +          compatible:
> +            contains:
> +              enum: [cfi-flash, jedec-flash]

blank line. And so on...

> +          reg:
> +            items:
> +              - items:
> +                  - enum: [0, 1]
> +                  - const: 0
> +                  - minimum: 1
> +          bank-width:
> +            enum: [1, 2]
> +        required:
> +          - bank-width
> +    required:
> +      - '#address-cells'
> +      - '#size-cells'
> +    additionalProperties: false

Move this up before 'properties'.

I assume these devices are MMIO? If so, the 'reg' entry should be 
translatable and you are missing 'ranges' in both memory-controller and 
nor-controller nodes. 

> +
> +  spi:
> +    type: object
> +    description: Dedicated serial flash command and data interface.
> +    $ref: /schemas/spi/spi-controller.yaml#
> +    properties:
> +      '#address-cells':
> +        const: 1
> +      '#size-cells':
> +        const: 0
> +    patternProperties:
> +      '^flash@[01]$':
> +        type: object
> +        $ref: /schemas/mtd/jedec,spi-nor.yaml#
> +        properties:
> +          reg:
> +            maximum: 1
> +    required:
> +      - '#address-cells'
> +      - '#size-cells'
> +    additionalProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - interrupts
> +
> +anyOf:
> +  - required: [nand-controller]
> +  - required: [nor-controller]
> +  - required: [spi]
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    memory-controller@f0050000 {
> +        compatible = "cortina,cs7542-flash";
> +        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
> +        reg-names = "regs", "data";
> +        clocks = <&axi_clk>;
> +        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
> +
> +        nand-controller {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            nand@0 {
> +                reg = <0>;
> +                nand-ecc-algo = "hamming";
> +                nand-ecc-step-size = <256>;
> +                nand-ecc-strength = <1>;
> +            };
> +        };
> +    };
> +
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    memory-controller@f0050000 {
> +        compatible = "cortina,cs7542-flash";
> +        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
> +        reg-names = "regs", "data";
> +        clocks = <&axi_clk>;
> +        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
> +
> +        nor-controller {
> +            #address-cells = <2>;
> +            #size-cells = <1>;
> +
> +            flash@0,0 {
> +                compatible = "cfi-flash";
> +                reg = <0 0 0x01000000>;
> +                bank-width = <2>;
> +            };
> +        };
> +    };
> +
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    memory-controller@f0050000 {
> +        compatible = "cortina,cs7542-flash";
> +        reg = <0xf0050000 0x300>, <0xe0000000 0x08000000>;
> +        reg-names = "regs", "data";
> +        clocks = <&axi_clk>;
> +        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
> +
> +        spi {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +
> +            flash@0 {
> +                compatible = "jedec,spi-nor";
> +                reg = <0>;
> +                spi-max-frequency = <10000000>;
> +            };
> +        };
> +    };

Why 3 examples? Are they mutually exclusive?

Rob

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
