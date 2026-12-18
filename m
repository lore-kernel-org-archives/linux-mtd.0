Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F5D606A32D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 09:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQ0+rdPj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g35rYq0u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:Cc:Subject:To:From:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQVLQnbMx4Jm9L2HSWYjR8OTD35Ouyh6r/tOBWV0dto=; b=lQ0+rdPjOTVILtWCQ4GlzYVIwU
	O4PJmB/dOqOXBjOEsHTnDi06r/Dc+D+K2ARlXG7fh4bNPYK6UzqEhVTTfGC0rGUPFxs5c/YbuHOLo
	NI0tzlAlNCoHYWCgifKPCOMcU/scNdJ5F6MtojShbCnChC6Qw1aw/oRVSMm0FJaL7Mx01WOk/PQGD
	dqjCYYuY7EA9wLL6f9y2xwVTgnZvgOUjaYWymFcDjB+T0Ex/8MCwV+hfLbKFQ0AmZoo/SheTZY3wD
	m0puwf9wJccPSS+zVwyx3Fhvty0UZAp/cWUiEo9ELYyKq42VUp6dW7K2FDlX1IKCCpe65D9tE8jvK
	dur2fhnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU55-00000001lmb-2Afp;
	Fri, 18 Dec 2026 09:16:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU4w-00000001lk5-1KPV;
	Fri, 18 Dec 2026 09:16:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 7B9E6605F4;
	Fri, 18 Dec 2026 09:16:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7D4221F000D9;
	Fri, 18 Dec 2026 09:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585401;
	bh=6zea5SExVI+lv0RCjDuEHhZAo7dMb9FUUICEyLLIuGg=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=g35rYq0uMB1mZgig9cATTpXpWAKzydxdTRlw6BxPvZKVzms/WwcAR0qlKIgh7yif1
	 NWkvV/XVRy5P1m9ls2IOpHwO/LKx2VxaJT0OFDol6n/gQEgSOzEN0utXshKakCuPIl
	 AkpxuifHsP+Fdb8lncMaD6zICZUp32nMDCJgbbVFJDQ1/+dsuGOS6ty4stWUOPUUPM
	 1getq5H54hoTpyPVkEruamVs/fp+rTbAv6eyV2JPtNzMWCh0RNFqb09FzoWi7D2inN
	 JlX8luZVdI4TPW64qreMgwTRxVRdDm6avVIEcXXuSIakSJ7LT+o2fgRSNnjl5UhK7I
	 Yklnaj2edrglg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 18 Dec 2026 10:16:36 +0100
Message-Id: <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Mark Brown"
 <broonie@kernel.org>, "Liang Yang" <liang.yang@amlogic.com>, "Feng Chen"
 <feng.chen@amlogic.com>, "Xianwei Zhao" <xianwei.zhao@amlogic.com>, "Han
 Xu" <han.xu@nxp.com>, "Conor Dooley" <conor.dooley@microchip.com>,
 "Valentina Fernandez" <valentina.fernandezalanis@microchip.com>, "Daire
 McNamara" <daire.mcnamara@microchip.com>, "Haibo Chen"
 <haibo.chen@nxp.com>, "Jyan Chou" <jyanchou@realtek.com>, "Yu-Chun Lin"
 <eleanor.lin@realtek.com>, "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,
 "Alexandre Torgue" <alexandre.torgue@foss.st.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
 "Richard Weinberger" <richard@nod.at>, "Vignesh Raghavendra"
 <vigneshr@ti.com>, "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Nicolas Ferre"
 <nicolas.ferre@microchip.com>, "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>, "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Yogesh Gaur" <yogeshgaur.83@gmail.com>, "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>, =?utf-8?q?Jonathan_Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>, "Michal Simek" <michal.simek@amd.com>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Alvin Zhou"
 <alvinzhou@mxic.com.tw>, "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
 <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-amlogic@lists.infradead.org>, <imx@lists.linux.dev>,
 <linux-riscv@lists.infradead.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-mtd@lists.infradead.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <openbmc@lists.ozlabs.org>
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============0070776835215307715=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0070776835215307715==
Content-Type: multipart/signed;
 boundary=09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1;
 micalg=pgp-sha384; protocol="application/pgp-signature"

--09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Nov 27, 2026 at 3:22 PM CET, Miquel Raynal wrote:
> SPI NOR SFDP data gives dummy cycles. SPI NAND devices express the dummy
> phase using cycles as well. Those numbers are converted to bytes, then
> passed to the spi and spi-mem controller drivers. A non-negligible
> amount of those controller drivers convert bytes into cycles before
> programming the registers.
>
> When the conversions are lossless, it is not a big deal, just time
> spent. However these silent conversions sometimes hide bugs and
> sometimes also prevent using certain chips/configurations, as recently
> reported on Macronix 1-1-8 chips requiring 20 cycles. Not all
> controllers can do that, but the ones that can, would anyway reject
> those chips.

Did you read the past discussion [1] about this? I'd like to re-ask
the question if we need the dummy bus width and dtr properties at
all. I'm still convinced you only need the number of (full!) clock
cycles between the address and data phase. The standard says that
the controller shall tristate it's outputs during these cycles. If
I'm understanding your last reply here correct, you're about to go
into that direction, right?

That being said, there is another angle to this: mode bits. At the
moment, spi-nor just conflate both phases into the dummy phase,
assuming they are only used for xip, which we don't support or ever
intent to support. *But* the jedec standard says the controller
shall tristate their output during dummy cycles, so they are not
just wait states but also a turnaround time for bidirectional signal
lines (so you don't have two drivers on one signal line). So if a
controller will tristate it's output the (conflated) mode bits might
sample as random values. Thus I think we must not conflate the mode
cycles and the dummy cycles. During mode cycles the controller has
to drive a known value on the bus; that is also what the standard
says. If you prepare such a large series, I think it makes sense to
then have both a ncycles for dummy and ncycles for the mode. For
both, buswidth and dtr should be ignored. If I read the standard
correct, it assumes the mode bit width follows the bit width of the
address phase.

-michael

[1] https://lore.kernel.org/linux-mtd/f647e713a65f5d3f0f2e3af95c4d0a89@wall=
e.cc/

--09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayT59RIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/gMMAF/U0jRZ+fVw8z5npONQu1ASLox41FTE4iE
GpLbsiFeFEjaOAoIQxWh9ebRzsh1EevfAXkBmixAyj9Z0cH03dzwLrLceL+oauOD
qQhowp9G9MGnuPdwwe0kIKG3n61naYnS/30=
=k6KU
-----END PGP SIGNATURE-----

--09b14810a6533e913a559bb1f07d0454e691986721cbfa0d4b01c20b53c1--


--===============0070776835215307715==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============0070776835215307715==--

