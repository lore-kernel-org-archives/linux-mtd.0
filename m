Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3720D606A330
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cb0auksH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvIFk8ka
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tp7vtvIFlboJvGDWFvVs8vO3sI4snbZcwSHC4oUf1pk=; b=Cb0auksHGCEF5RMn2XvajyBJUI
	eu4j6qN1PRBhq9R/rBKRrT1ByOBHwSL6utoEHVw/TKe3FLnlROB+4ktZ5/JwK5A26GCP3Q2hq3hoE
	f+0dlUc3gk1UQArpIrnh2KHEWenAxILBxbGSkVXjxSNnhcto89pMDDO/XjmOavXgY0+2LhBnqI0kS
	7DI12qh+QAErYNuq/2r8L8/cYqE0kTg8UI+rQM1pJhXk80E2TodirJW9o2qSNFFJDE0saZVCyc23O
	AvsyFE4vh5x2cTHyFuqrjz1cNpu/O+KmMpkX2swUF/Ocg9O1rdsszfb0mE5Zu5PIWZ+Mf6HcPTiQQ
	hnVRSbLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaglD-00000007ZPf-1pnG;
	Mon, 07 Dec 2026 22:00:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagl9-00000007ZOv-1ydY
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:00:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9E29F6132B;
	Mon,  7 Dec 2026 22:00:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2DA1F0093B;
	Mon,  7 Dec 2026 22:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680834;
	bh=3/WVC5DtXQ25nJZKCZTKT6UKLkRGdRKkNcKAFv/qd0A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gvIFk8kaqwsdVK7x2IKny3oewWhop4V31xUif5elrirPZo4YqoSH3sPC7D4c1qZDT
	 KSlow+Jxg8CUR3EDnRIjtYGzJSc7UH7yY+x7UDnRUbEZeSD3ESn9PiKKFRJYPSsi0n
	 GyXR53chFSVTlU48ctsWUQh75IE2iWBYjSunQ5m4H9v/4AX25m59NoJFB7vPeEnkre
	 6Iw07GmTJf2APcj5pcXMzavpo1n4YQqVgsqL0b+Kie1fEGTqXi8YYWaiVLPQDDjacU
	 S/QdFyjahosW3sT1ZmKTDnTBhwxILgazrtoj+J3Nmq6AnnP5UTGJ2QAPOXWIQDiSbc
	 oXgkGA7M0LVdg==
Date: Mon, 7 Dec 2026 16:00:32 -0600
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
Subject: Re: [PATCH v11 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
Message-ID: <20261207220032.GA3439770-robh@kernel.org>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
 <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207-b4-cs7542-nand-v11-2-758666f732ca@gmail.com>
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

On Mon, Dec 07, 2026 at 10:36:15PM +0300, Fil Dunsky wrote:
> Describe the register bank, banked data aperture, clock, interrupt and
> reset under a single flash controller node. Its NAND interface has two
> chip selects and can use the receive and transmit sides of SSP DMA
> queue 5.
> 
> Use the common NAND chip properties. The example uses the 256-byte
> Hamming layout used on Almond+.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/mtd/cortina,cs7542-flash.yaml         | 114 +++++++++++++++++++++
>  1 file changed, 114 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> new file mode 100644
> index 000000000..6015b5a26
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> @@ -0,0 +1,114 @@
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

parallel NOR and serial flash are missing from the binding. I think they 
need to be included as that's going to complicate the binding.

Rob

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
