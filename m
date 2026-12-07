Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1809B606A32F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ex5O5B25;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjc8Q8gd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:Cc:Subject:To:From:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dq6wya8L+s602BveFRZwpNatZHq7rBZ8IDzKxbJQuPc=; b=Ex5O5B25N1c43y0IqpBMCRXRZv
	p3pdtFfp5X1xMM8xdNporbaYJea3X88XXBuRtJhOJgJfn6UVDrKqtcyeS/rC1/Zpkgcwn09MeXlT8
	Ia65JFlcbRqiAUqPkn3HTkcZFc2x9Eez+BRzlXkt696GavmvBX7fluBNvaWUoYgPT4lgj75MEJagv
	iFxoiZRqTwsSESL+i42Dxnzmq5tZqoiu9W2GFJy6vcFNsOMfqf3p5MGSTDJmHkCgIA9Nh4ZCGMyV6
	sc5HLnB/v1bsx7KCuqUYF6GSQA0a8WsyBWEOwMXkCI1Dgdh1z5Dnxj+54bH1OVtJPWzX2jR+PSRRA
	PvugJxYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTwk-00000004taa-1PYg;
	Mon, 07 Dec 2026 08:19:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTwj-00000004taE-1YB8
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:19:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id D030F4247E;
	Mon,  7 Dec 2026 08:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2E0BE1F0093B;
	Mon,  7 Dec 2026 08:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631580;
	bh=qdh2XAWakDKzxMmM0cVv0lA7QvRy5ZhJiulCIFDIzEU=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=jjc8Q8gdGiqnJmBOS+V+Q5T+GkybMe1z0DFapngmu76Lr+w28L8Ag6Q+rXgDnfTjt
	 7nmEvhsb/gz88EJoQdYFji55JebbpG+BMB0fDdZo9b5/BQ+bb/+5cBoRVCYo42f345
	 bGuL5MHIcasSoyb++yUGYJ6fjIoOUYUJzmfR9wBYV7D3tvwANbLcTJ2soyILz1BrqM
	 tY2P08di4x8D2VxaSLC6ITApiPGYWIDYcZoQWn+xwK2Uu9ozZE1ZmcWaQYFuiwJZ/F
	 zJErZC1BmF54FeKt2xe376iSwS9Rg/Hzzd/63HOThLwNmFvGVRL+LUabvQHcn05o2f
	 KpHYCw4nIZaeQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 07 Dec 2026 09:19:30 +0100
Message-Id: <DNECQL9PIP32.12J7AOB7WS4LO@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger"
 <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Pratyush Yadav"
 <pratyush@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
 "Pawel Zalewski" <pzalewski@thegoodpenguin.co.uk>
Subject: Re: [PATCH v2 00/10] mtd: use desginated initializers in
 *_device_id arrays
Cc: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: aerc 0.20.0
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
 <179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
In-Reply-To: <179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4475571803168366405=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4475571803168366405==
Content-Type: multipart/signed;
 boundary=ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11;
 micalg=pgp-sha384; protocol="application/pgp-signature"

--ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 10:50 PM CET, Miquel Raynal wrote:
> [02/10] mtd: spi-nor: Use named initializers for spi_device_id
>         commit: 18422f2d11f9061aa7c9c7ecd0f9c2df41ba9a33

Actually, I didn't want to pick that one.

-michael

--ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxZsExIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iT9gGAybYO3sVJHksmcPMy+bA7twSa3IXYzFdA
KBrbTl+nb1qafCzHmNAPrbiTjj/BVOvOAXoDCCb9+ndG1b44cTXHTHya5rViCOYX
cOgv7hb8JxagwQ+qqIvcoYjqc0or+3jMNdg=
=yL+b
-----END PGP SIGNATURE-----

--ee65911d32cb0811d19d8b26a4fca7ac7bd819b245279ba49e08fd6c3b11--


--===============4475571803168366405==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============4475571803168366405==--

