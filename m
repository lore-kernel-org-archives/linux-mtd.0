Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF21606A682
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PJSgQA4u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzAUbK38
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:Cc:Subject:To:From:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tzJI1Xb8vp+k/NvGuh6+xx43SkpQzNlhyg9tffUXARE=; b=PJSgQA4u/uakS7OrNEnaV05EqL
	ZNegBKGAFtEnQQMEQztHwpfw0AqXNmXfQ2oH1OU9W8sDXiuBJbHPGCkO2j20B8w51xJkE0ISLQvfR
	jJi4S4U8L+nTFUbcln7iPbDEnueC+HCcfxWc+10M7Cvfh0qBbUVBb+hNoDnJCy0ow2AnTWIJuXLNg
	znLKmpbyZsIsVDWD2Quagi52EReHh37VSy4dChaOpHJerlMX14b61cyFCgoSCWBcCT3RgWhFWCct6
	KQjeQlzBVATN7sUh5A+igrwHjOvr70lzN0sUOThTxeWIEjjTZ5/wXVfmHZCYYwdZ9Pc4t4fZuTDNH
	gICAFVKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85W-00000001v83-2ryl;
	Mon, 28 Dec 2026 10:36:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85T-00000001v6T-3d3m;
	Mon, 28 Dec 2026 10:36:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8945360623;
	Mon, 28 Dec 2026 10:36:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7B8C31F000D9;
	Mon, 28 Dec 2026 10:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454178;
	bh=qvoCcNO96chW2CYlt8XFncFq0bdTfBChx1xOAMO997s=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=LzAUbK38mcnG1WlUvvM4DCkUAjNqUCnuysJFSgE7vExtbHPac3MezTc6jnvfUt+Oj
	 bKDgZyj+rtWIrpsf3Ce/dNeeIDQrb9v06gOMlYgZG5f2J723j7GXJriiOfnlN3IynF
	 AcRnhr7780JV1ackvX4e4Q7rlyFGgzYIkTQAfaQAG+gSz1W0B/yIWTOWSyO8dlGH1N
	 A0jxPMu1+1vwDWIGwyW8ibZJFHO2Mfacx6TnfDHrdLJlKBttU6MM4Z5QC+XNJUOP+4
	 shBBKnE7mtKhqpm4nvThS7WFRGS1zUfKe6SX9XIn28KHNIko3m7UsmOeeSqocfr2HG
	 uKzGkrASPeN1g==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 28 Dec 2026 11:36:13 +0100
Message-Id: <DNWASPLJ058G.IIXAHRCTNGVP@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>,
 <Takahiro.Kuwano@infineon.com>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
Cc: <broonie@kernel.org>, <liang.yang@amlogic.com>, <feng.chen@amlogic.com>,
 <xianwei.zhao@amlogic.com>, <han.xu@nxp.com>, <conor.dooley@microchip.com>,
 <valentina.fernandezalanis@microchip.com>, <daire.mcnamara@microchip.com>,
 <haibo.chen@nxp.com>, <jyanchou@realtek.com>, <eleanor.lin@realtek.com>,
 <mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
 <pratyush@kernel.org>, <richard@nod.at>, <vigneshr@ti.com>,
 <tudor.ambarus@linaro.org>, <rostedt@goodmis.org>, <mhiramat@kernel.org>,
 <mathieu.desnoyers@efficios.com>, <nicolas.ferre@microchip.com>,
 <alexandre.belloni@bootlin.com>, <claudiu.beznea@tuxon.dev>,
 <matthias.bgg@gmail.com>, <angelogioacchino.delregno@collabora.com>,
 <yogeshgaur.83@gmail.com>, <chris.packham@alliedtelesis.co.nz>,
 <j.neuschaefer@gmx.net>, <michal.simek@amd.com>,
 <thomas.petazzoni@bootlin.com>, <alvinzhou@mxic.com.tw>,
 <chengminglin@mxic.com.tw>, <linux-spi@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
 <imx@lists.linux.dev>, <linux-riscv@lists.infradead.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-mtd@lists.infradead.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
 <openbmc@lists.ozlabs.org>
X-Mailer: aerc 0.20.0
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com> <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com> <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com> <DNNY8STV3M9W.7BO68LKN6R56@kernel.org> <87a4m2bl37.fsf@bootlin.com> <MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com> <874ic3564c.fsf@bootlin.com>
In-Reply-To: <874ic3564c.fsf@bootlin.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2476735726622173304=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2476735726622173304==
Content-Type: multipart/signed;
 boundary=e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e;
 micalg=pgp-sha384; protocol="application/pgp-signature"

--e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 24, 2026 at 11:24 AM CET, Miquel Raynal wrote:
>
>>> >>>>> That being said, there is another angle to this: mode bits. At th=
e
>>> >>>>> moment, spi-nor just conflate both phases into the dummy phase,
>>> >>>>> assuming they are only used for xip, which we don't support or ev=
er
>>> >>>>> intent to support. *But* the jedec standard says the controller
>>> >>>>> shall tristate their output during dummy cycles, so they are not
>>> >>>>> just wait states but also a turnaround time for bidirectional sig=
nal
>>> >>>>> lines (so you don't have two drivers on one signal line). So if a
>>> >>>>> controller will tristate it's output the (conflated) mode bits mi=
ght
>>> >>>>> sample as random values. Thus I think we must not conflate the mo=
de
>>> >>>>> cycles and the dummy cycles. During mode cycles the controller ha=
s
>>> >>>>> to drive a known value on the bus; that is also what the standard
>>
>> Yes, this is a known issue. During 1-4-4 read, if the last 4 address
>> bits match with the pattern, the device enters continuous mode [1].
>
> Aouch.
>
> This would require a lot more than just identifying the mode bits. It
> requires a buffer attached to the dummy operation or, as hinted on the
> wepage, 16 byte aligned reads (which is mostly fine in Linux I guess).

But that should be part of the controller, because it's clearly a
workaround for controllers that doesn't support mode bits.

-michael

> I will have a look this afternoon, I saw the Cadence xspi also seems to
> support mode bits. We will see if I can do something useful with it.


--e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCazI7nhIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/i+HwGAl6vhkgm/eaKfm1MljN9uEp8xUzqWPEQS
8TWY6ksUpLN+g21J9BNJN5jJdU1Dwb8LAXwK3yiYQztlafvHnZcdA6zTZFWBbUnA
nqnSP4ZBXiT0c19XalO0u39y10DaLYSmwMY=
=vA2a
-----END PGP SIGNATURE-----

--e4f0c4f0a75a9fc9af0101f8318b400f4bcbb9c340e421a93e83c0cd2d8e--


--===============2476735726622173304==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============2476735726622173304==--

