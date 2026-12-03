Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A1D606A333
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 16:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hq9ean7R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClQ+Qy44
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=95VD4giDg+V9Rrn9rq9na+0meJEj7DaMA/CNwrzTCtA=; b=hq9ean7RZnpxMZbsyGZWBMJ/U/
	yInfh31I3Ticdkpv+NAONtx7PILSgrV0TvpD7hKOKi5FoQQAGEw0u/YnzeskiXPhfxqNvXDi5jpsS
	uBemPF7qIrbywf8GYrsVPuaBv4Y2274p/dKggHDmoHvmCRQzRmd9XAl95O+aflhJZFdqh3lYZsdys
	2Pgy1eOavAVlxQNk+OtKfcu9+a75dk9OAhRU3V/guUPdlA5DWGDr2xsSPQHI1OZwW3mfyv5zlQOxv
	kmjp9AYiKBtMSpnQVw/nm4ps8x8YZgogB6Yu5Q+fY+opYiNHmy2+OY0p26BjDr3czZ2tDyh35RekT
	SP/mIN/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9af-0000000FGW8-0TRg;
	Thu, 03 Dec 2026 16:23:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9ad-0000000FGVU-1hLG
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 16:23:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9AEFF62BE1;
	Thu,  3 Dec 2026 16:23:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10ECB1F0089C;
	Thu,  3 Dec 2026 16:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315002;
	bh=cKjkfM+4s4fjSCckXO1+/wcjTsxTvididb0blzZRq64=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ClQ+Qy44rmO6OUIxDYRMJgD7fVbxEzLtQVh0siPv4rCRMyjuk3RYxJfnCmLkx1vZM
	 xro75dW4UJNaSsFB/TjfSzQCvpIwqPgnuSlBXDZX9/zju3eRly1YEqBItniNHx1ZNB
	 f7px1Hax57vg2Mz1HWsLAhZD01TXtyknvnJ1SPQCUYL4unihjHVpyq0KK99i13rpNy
	 nQh//xQVwS5DyDuHTe1AaMdDLyDI5P8zDihYLfiNKVbOV05VpEzAUX0qSrTM4kaZrH
	 7nGLiHFKvXnURoQwXNStdukFBD1J6aprF2zjmFmabaEjYXEx1Atav0vJsxK1j5cjMx
	 i9J11hCf3c6gw==
Date: Thu, 3 Dec 2026 10:23:20 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-mtd@lists.infradead.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-kernel@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org
Subject: Re: [PATCH v7 1/3] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
Message-ID: <179631499878.3171059.5206980281632306801.robh@kernel.org>
References: <20261202-b4-cs7542-nand-v7-0-81d3ed341c77@gmail.com>
 <20261202-b4-cs7542-nand-v7-1-81d3ed341c77@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-b4-cs7542-nand-v7-1-81d3ed341c77@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 09:50:02 +0300, Fil Dunsky wrote:
> Describe the flash controller registers, optional banked data aperture,
> AXI bus clock, flash interrupt and shared flash reset. The controller has
> two chip selects, 8/16-bit bus support and Hamming/BCH hardware, rather
> than only the configuration supported by the initial driver.
> 
> Inherit the standard NAND chip ECC properties. The example explicitly
> selects the ROM-compatible 256-byte Hamming layout used on Almond+.
> Firmware initializes the NAND bus timing.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/mtd/cortina,cs7542-nand.yaml          | 90 ++++++++++++++++++++++
>  1 file changed, 90 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
