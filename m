Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031AC606A332
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 09:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Uob1ecl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cis/LtXg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:To:From:Cc:Subject:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=38kLX56aGc+pHuQnzUrMhDBuNAlDRw/UEAU9WCI76GE=; b=2Uob1eclo0pZ4YV19BDRRk577M
	m/g91wn7j9dG7Lda3RU7wcjo1d1W+YHl8hJ4yPX/rDhHt3dkYCMXh6E9yrTbANQBm9b2ow7Utawi7
	ndFurXVsPO4CDF6c1Uzq7GrzReSvT8RIvRyas7eYq/jOOGoEtOXMoJ9Eds3KqSeOrMqZhaTUB3WJJ
	Bl34TdOq2BqE8KPUBHepIq6halUXFqP45225VGfOKgBR5Myd3bA9U9i1k4cm+TQIOg1mJtR18Jwto
	Oe/AyxviIB4Jsg8/eU+bydTSQwPH81PMtX/quDFL1Vol3WE5RjrUsv0Hc19fdcdzPQTRTp+B0muNV
	xQ4kpFHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU8o-00000001mKq-2XBE;
	Fri, 18 Dec 2026 09:20:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU8l-00000001mJu-0Yge;
	Fri, 18 Dec 2026 09:20:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1E74E60A01;
	Fri, 18 Dec 2026 09:20:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1F9451F000D9;
	Fri, 18 Dec 2026 09:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585637;
	bh=J8UnPP3YjI78b2uxN/2WDu75KD8FmEiZwKu8eKW10KA=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=cis/LtXgpzUT54t5poyft1mtLDkDFEOY+BInHEVwlt3P0S+RZSHubRTEEb/NPs54Q
	 yBxZpOggvPTI6C60IPO2hTrX7z9e6s60QFgUHRO7PCYUeY2qTP9akh9RFa+LnkS9aN
	 tL+Y1/dADOnajr0g9dWmWQXcayWVEDTlth8rTlCPXGYoiBIPWIl+IgMJ8MaophhSSa
	 iyfDxuLZbyC27J+S0ZBrosgjJbT2TjNvKcFNLGteqzmEv4czdW28fEonapSiG0dZRC
	 Jq1A3e4NTQAZgLR4qNj+b7dELkH1sTkaiHgzugvRpLYT3UGeD1YXfSiWMs435ZsiDR
	 gvKgDV5D+5gEg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Fri, 18 Dec 2026 10:20:34 +0100
Message-Id: <DNNQXC1E6BKJ.AR4MJBJ74KZX@kernel.org>
Subject: Re: [PATCH RFC v2 04/35] spi: spi-mem: Sanitize mixed DTR modes
Cc: "Mark Brown" <broonie@kernel.org>, "Liang Yang"
 <liang.yang@amlogic.com>, "Feng Chen" <feng.chen@amlogic.com>, "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>, "Han Xu" <han.xu@nxp.com>, "Conor Dooley"
 <conor.dooley@microchip.com>, "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>, "Daire McNamara"
 <daire.mcnamara@microchip.com>, "Haibo Chen" <haibo.chen@nxp.com>, "Jyan
 Chou" <jyanchou@realtek.com>, "Yu-Chun Lin" <eleanor.lin@realtek.com>,
 "Maxime Coquelin" <mcoquelin.stm32@gmail.com>, "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger"
 <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Tudor Ambarus"
 <tudor.ambarus@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Nicolas Ferre"
 <nicolas.ferre@microchip.com>, "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>, "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Yogesh Gaur" <yogeshgaur.83@gmail.com>, "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>, =?utf-8?q?Jonathan_Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>, "Michal Simek" <michal.simek@amd.com>, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>, "Alvin Zhou"
 <alvinzhou@mxic.com.tw>, "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
 <linux-spi@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-amlogic@lists.infradead.org>, <imx@lists.linux.dev>,
 <linux-riscv@lists.infradead.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-mtd@lists.infradead.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <openbmc@lists.ozlabs.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Bough Chen"
 <haibo.chen@oss.nxp.com>
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <20261127-macronix-upstreaming-spi-mem-cycles-v2-4-5c93f5e5d630@bootlin.com> <20261130103040.4yj5iue7j4hkmxnm@shlinux89> <875wxe37ue.fsf@bootlin.com>
In-Reply-To: <875wxe37ue.fsf@bootlin.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============0200445539233622712=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0200445539233622712==
Content-Type: multipart/signed;
 boundary=7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Content-Transfer-Encoding: quoted-printable

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 11:57 AM CET, Miquel Raynal wrote:
>
>>> +	/* xD-xS-xS is not allowed */
>>
>> better change the comment to xD-xS-xS-xS, add dummy inside.
>
> I have mixed feelings about this, I think SPI NOR maintainers prefer the
> more common triptych.

Yeah, esp. because the jedec standard also uses that format. That
being said, I had to look twice if that is not a typo. Maybe replace
the four-tuple with a "only dummy cycles in DTR aren't allowed"
or similar. But as I said in my previous reply, this field should be
ignored anyway - or be checked that it is always false.

-michael

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCayT64hIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iZiAF9Hh8VsesNqtT0s3/7RxbEN0x77/a9ZSH4
hTqT2B8IfYjKTq0OmSzGoIsqLXKz+nqyAYCz4269sZiVjS+mqFsyKAVSsBYSQ4uK
3yzbkH0fpl204Nrl1kjq1KEYObR2o0N1kCE=
=yno+
-----END PGP SIGNATURE-----

--7de829e1dd61b5c69c0037086787564d557fbc0d841a981df4fabbc171db--


--===============0200445539233622712==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============0200445539233622712==--

