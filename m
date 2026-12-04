Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5518606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 14:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WShXRQef;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HPooSMto
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FnrJssvcdexWVj14cczmoB8br1lHkqq9T5YdI/bwbWg=; b=WShXRQefYwsGg0om0rTA56GZUp
	GUNCY2alNIBuinW0oLpXW+6j6Jo1JiS2Z6EcL7CJ5ECQqZBZ/3CrS04ngQynJF4238u6lErMh4Kgh
	124j7S/S/4x82KRi4LR3fL20yS3LKN7Zesb25xlaVBNQqZKNSFo57MkYeAc4c3x3zovD6qJDKfhjk
	sho+hb/U8fabanoMVM5OhLhCjK8v1lMwcMcRYi/+WcJXTLJIjJasV4Qa4guTSXDP3Lx+3wIaXGv7L
	0cdUsLSTWDuM8T5SIxar2b9LJdkavGNN4XxPshAGORVQGrP/vEd3t9hYKDEAUutWW4VdYF/xQsgZL
	z3xRlg1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZU1p-00000000Xtg-1o0q;
	Fri, 04 Dec 2026 14:12:49 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZU1X-00000000Xqt-2Cal
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 14:12:47 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 085362020B9;
	Fri, 04 Dec 2026 15:12:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OqflMvG4F8Y64XdICJi+z6Gr1iNnwzocuizAfh6qYMA=;
	b=HPooSMto6cddkG4sEmuhA4S4+oW9JQLXW9hRLW9gCfIQ0iT+xmHBDtXXGPoAg/selqSIeh
	rB2LKnVpOZEgEHlxZ20CnAgNN8rug1fy5SpStzJtK0AUm7gQW1EAizkEt9MX7knM0yCWrk
	wvJfUplS0gre/pmrz5KCeSoDdpG5Pv8e20IBjigIayPkb8xbTqeLjiAOxAe0A8Kb7phAkH
	vqt+MyaQXhfekiXCftm82POjkNnDORH8DObDpc1+mSL87Fe2qWHaJR0sDnXz1R4+tOhJHm
	H1XsL0xbtkoZwwppVG5rihqQDfkliZxQOS+H/3iMxJAvsCyx7PTNrJ0mQ0eIhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393545;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OqflMvG4F8Y64XdICJi+z6Gr1iNnwzocuizAfh6qYMA=;
	b=Bb+UhLLm5abhhLdhRofwi/zDTFLa2e8wFLrRu72NR7Qo3GidBF6s1P6hRN7KFNd5t4fSsO
	rhsJMaiFkauo1DvWeeJJ43/OHa7ta/vxUhYk56ZjiqEjVgbyL9R/mdtc194kv+CJ++s1ne
	y5swsm3L95r9/gHJdlcCSmSdoulPHGTYBp2xy+MHjvNa8Q+Og3FIzYJXEbJenTWQ9dNBEw
	atiXeAn6bdDQRgnpYr4DynN9ehTXp77wbx+uh/PV8QkjmXrgRbEb/pwPn1onY9GmkxLpA0
	MV/NeNVl/kKRJ8xBOGnZ47uQGkkHMy/5nZSGKnxaZ1nEKC0WODmgf0C2VZZFdA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796393545; a=rsa-sha256;
	cv=none;
	b=Qslw/fwleU/UnTai/G+dfVaBoA1L2cZ0RJ55xw9zd7LBmUfyv8NRaMw2w0KLMuTgTtv1VO
	k4/ELS1HN/4C885MtRzcoylY1fjTwr8znqj+PzFiQ8JSQEAf6eZF6WVCKBx0zgff2yuF6q
	IGjtoSQotKL1UBhb+2634oYNoOwY0D/bRmjcNvL+80VbzRRsIQcOMvbM1ezMRSdxPq45P3
	6Hs3nYinfnjtAdrtY9JOGTpGMypkx4LppVN1w4veqZn3/QJkgy19cFzzk/j+hUFPacWubC
	HAGtP5g4OmSDUNbHvgTY4q9+WkdccJg37x6YS2fBabirTX/gyhaSmb+TUU0GFQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <c73aa4f627bc7c8b6e959c8dc03a592aba4cfa71.camel@pengutronix.de>
Subject: Re: [PATCH v8 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger
	 <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 15:12:24 +0100
In-Reply-To: <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
	 <20261204-b4-cs7542-nand-v8-2-bb068644f71f@gmail.com>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_061233_051078_F18A6C3E 
X-CRM114-Status: GOOD (  11.32  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fr, 2026-12-04 at 17:03 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
> 
> Describe the flash controller registers, optional banked data aperture,
> AXI bus clock, flash interrupt and shared flash reset. The controller
> supports two chip selects, 8/16-bit devices, Hamming with 256-byte or
> 512-byte steps, and BCH.
> 
> Inherit the standard NAND chip ECC properties. The example selects the
> 256-byte Hamming layout used on Almond+.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
>  .../bindings/mtd/cortina,cs7542-nand.yaml          | 89 ++++++++++++++++++++++
>  1 file changed, 89 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
> new file mode 100644
> index 000000000..3bc5b1411
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
> @@ -0,0 +1,89 @@
[...]
> +
> +  resets:
> +    maxItems: 1
> +    description: Shared flash controller reset

How is the reset shared?

regards
Philipp

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
