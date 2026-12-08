Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E2B606A33F
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 14:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0b191fy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clNKgZJi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0cbsZqst4XnwCR+VYHqqlL5XDi4gYpSguV9Q/NgpHCA=; b=U0b191fyCBfMLAzGxqIvqXaPdF
	CHlgGJmmMiaC8/BejQjMQAk9Y5gQYSzj+ycYLCe8gTy8WKaUDLDmEPmvA1N5A5dLP7yAFfMw/NwfE
	/eY2St5Cc8+WeJgY2dvKDksr7DBPYKZe8O6Ze3vakMUXLb5oV4C2dsJ5oXOswVPfFYTQRoqqxAjyP
	TKmNdvnioJ8/D3Q5dBE4iVhcluEWF7di1G0aXClfkN1mS53UfxujJn5yPQAqng5LAihejlboXcfya
	5+5vbOp0o1sDGPU++qNyeAR3eXtijU5NexORrGjld8NRfAHX2S3/k7HUMH0a+6/U3tP+1xpVg3Ka8
	vTQBYW6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavpt-00000009B0g-46WJ;
	Tue, 08 Dec 2026 14:06:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavps-00000009B0L-2no9;
	Tue, 08 Dec 2026 14:06:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6BD31436FE;
	Tue,  8 Dec 2026 14:06:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A711F0092B;
	Tue,  8 Dec 2026 14:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738788;
	bh=y2yJ9Mh6uVHjt1GlvzzVI+TCt01vNHJNw3QpV8R5+NQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=clNKgZJiL9Jb2uZpYcFaJjNPyehmh9qGNncD4IxUyiOom6e+dEwY9iHV2EDIafXux
	 WhZk+L0Lw0AJuaorQFqVjfLBRrjCyH+ZvbtuXzcXFAH/oLOLdfizFBK3OfQb3b+UQa
	 C5mA6mRod1dRYZNLH299fAN9RfhDSFEeRP72lmUP8vEAycrKmLn9f97eXfHnPYOj0q
	 er8zGFlvLoXXV+5dMor4EUkV+ipE1Bkb6oi7gqJm7TvcgYyLasEPeP85vAOWggQnvk
	 71Eraq3YcVc5lle84RNVAJprN/gReHqkwMOQFLKLR2Nw0QTP4G1HLOs2wktkZ/uMWQ
	 QSXMmYW3fRUMw==
Date: Tue, 8 Dec 2026 14:06:20 +0000
From: Lee Jones <lee@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Abhishek Sahu <absahu@codeaurora.org>,
	Andy Gross <agross@codeaurora.org>,
	Archit Taneja <architt@codeaurora.org>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	Bastian Hecht <hechtb@googlemail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Brian Norris <computersforpeace@gmail.com>,
	David Woodhouse <David.Woodhouse@intel.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-mtd@lists.infradead.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Richard Weinberger <richard@nod.at>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Vipin Kumar <vipin.kumar@st.com>, Viresh Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
Message-ID: <20261208140620.GW12361@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
 <87se086p5y.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <87se086p5y.fsf@bootlin.com>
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Miquel Raynal wrote:

> Hi Lee,
> 
> On 07/12/2026 at 13:38:53 GMT, Lee Jones <lee@kernel.org> wrote:
> 
> > These issues were reported by Sashiko.
> >
> > This series addresses ten critical and high issues across Ingenic,
> > Qualcomm, QPIC, Renesas FLCTL, FSMC, and Nuvoton MA35D1 NAND drivers,
> > grouped by driver.  The fixes cover ECC register offsets, return codes,
> > and buffer bounds, raw read and bad-block error handling, command
> > descriptor validation, DMA completion and unmap paths, and per-chip
> > subpage buffer allocation.
> 
> Thanks for addressing those. I believe patches 2, 4, 5, 7, 8 are fine
> (at least), there is a bit of rework required on the others so I'll let
> you set up a v2 for that.

Would you like me to submit the whole set again, or just the reworked ones?

-- 
Lee Jones

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
