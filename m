Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7170D606A32C
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 18:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bBOJicn4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU21k3Ir
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=twDWl8OKhMaTnO1gXG1ELlAz/C8qdFq6wuYxh/mypaY=; b=bBOJicn4zsRfynn+tOberD4xrK
	qALWkbCTTYJoWCQbf45MZDDs6M2Ur8a8WSOTzPjVfV37wHGVD2DIGABjEsl5Erl5Df0d0fRS/pgfO
	pzaOXXDJEtQpF3gm5WEewkNoIOt3OGBWrQ8hQw2YXGTFq0XIayg9Sr2PePcKygb+FPvpY5RaMmsaq
	9JEBnbU3OATEthc2uysqe5x+qYdEN/+DmGQKAHTkpjeBdIQz76e+0JHiZFx3PDj4sK9DzVlo0Qca4
	P7VZXqr6tEPAYqRKfDDkx5RyekPZjID0g2VFBbnPR7jZxWDkqQVACppZyf+lRxRLgIsf8ASnDErnR
	u+8Amo9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG80-000000004v2-2U4e;
	Thu, 17 Dec 2026 18:22:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG7y-000000004tW-1Xyv;
	Thu, 17 Dec 2026 18:22:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8976405D3;
	Thu, 17 Dec 2026 18:22:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 759F51F000D9;
	Thu, 17 Dec 2026 18:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531773;
	bh=mBn7Ym5D+QvhR6lrJHdO0NNrZSp39OyIlv9cj151lDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MU21k3Ir1aP7TnIphRPgXndtKSFhllVIhdMg31wZf+GLKatJFSEvVRB5IUYRuWM3O
	 eHyJmA/rRsp3pdevyHpr6tWEnkTDrAC42RdpWeUS7m79XbtnYJN0vuaj6dz6EqmgI1
	 nuNfRU5mxPxeSZ8YwUS6IUqPNOgb76Filu5qnIfwCaZr9Yv/6R58NeAO5cBw70fCbK
	 gl6TXyF7iwLhRdaiNvDjd73G9ue5PyGOdjqfsEBqGQWQ8SQHePSABVERKad8DwQ+rm
	 EwP+Ih5z50Y8ZAQqDUoamsbWsXRY0qdb99o/O4rvX3YYXpxVVA+nVMY7Il9V5Ibeiv
	 o1q813b6lMF4A==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 8283A38FC7EE; Thu, 17 Dec 2026 18:22:50 +0000 (GMT)
Date: Thu, 17 Dec 2026 18:22:50 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-mtd@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase using
 cycles when relevant
Message-ID: <2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
 <878q1nddxf.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <878q1nddxf.fsf@bootlin.com>
X-Cookie: Phasers locked on target, Captain.
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8120001943006822889=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============8120001943006822889==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="khxZv6B6daAeNJ1a"
Content-Disposition: inline


--khxZv6B6daAeNJ1a
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 06:17:48PM +0100, Miquel Raynal wrote:

> > Please do not stack serieses on top of of each other like this,
> > especially not enormous ones like this.  It makes it far too difficult
> > to track what is going on.

> These were marked RFC, I didn't thought you would try to apply them, I
> instead wanted to show off what was going on since it is a pretty
> impacting series.

I track everything with b4 review which works with things in git, and
frankly so many people are sending things in various states which can't
be applied that I'm just getting incredibly frustrated with the whole
idea anyway independently of any given series.

--khxZv6B6daAeNJ1a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayQodgAKCRAv73Ows9A4
iV1oAQDCroVCUwJ3KuGUNvco7OCrciWhZlmZ8nilmAa4+7pc8AEAuhlYoxwSrh4O
TrZenGiKrHQ1pDxJf8BJNzNyOJ6UwA0=
=PksW
-----END PGP SIGNATURE-----

--khxZv6B6daAeNJ1a--


--===============8120001943006822889==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============8120001943006822889==--

