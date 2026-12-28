Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56CB606A31F
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 12:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=naII8Jvb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noOqFO9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:To:From:Cc:Subject:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pTexWjF+UR+t3WWFb9W4ofA/PJX9OjmKFTIrDJS48eE=; b=naII8JvbktT9vRDJHXrUNmYM5B
	y3zqh0yjQhXWc3bjYwEnPwjbKBx9tR3OFEoyoFcFrdmd7H+UuJsYiFFYZKDY45r8VR5c9fcgpAmBV
	wm3rKia/QN4gNFBmDS5QsyQsM+2PuRIWKbDjdvVLTfAOHPPCaxMAlIBmN8kURmfY554+/a+9Q8F7b
	Uo0qwrdsI1Buubq56GwX9zpBeku40EDcxJnaaTyDI3LXhh6BuBLqLbk8TY8FGB15OJwg7kDwun8JN
	2fk3GqSu00QYX8O5VJTMt4sPYSFZoYLPmdjbKQE4wP5uI49/sWfUVhGUSK9lMWg1mbcupZaO9WShi
	zol8JMcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9et-00000002BXG-0HBe;
	Mon, 28 Dec 2026 12:16:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9eq-00000002BX0-3lkB
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 12:16:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1188F605E2;
	Mon, 28 Dec 2026 12:16:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3DE0F1F000D9;
	Mon, 28 Dec 2026 12:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460215;
	bh=IX8j7SwJHsmszDbqZmWxJtHNLOjjtTbQW0PmpgMXQPs=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=noOqFO9uISrIrYNwQRfVJnxju9WLieimvUVbWRoZU4z5ccYN62lJGXQx4f8A8IeOy
	 Emo6T8f4nmRRL5QGVi9mijzu0mPb1jNZVN0DrbdF9ub1dzmUJ7dCgJWM1z8UsO8Up6
	 cfc01MkkDxkQdzN2xbpdBgqGP12eT6EN+jT/Eum3gv+KL/auueoU8sVwH2KJeXYBhx
	 x+zGSzziHEFx8eC6ngDQ0KcCZKud+0KaJ26F+MWixdxRQKksrPZsZn6dRAZ6Uwb3yt
	 yLM7NSP0sH49STQfva5/i+uG8R8p/LN4H5Mm4QYaU4yfJ+8yb2/tR0EecmNk+tGSBj
	 I692OKEsMJC3g==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 28 Dec 2026 13:16:51 +0100
Message-Id: <DNWCXRGMBRNK.1A9IFBPUPJ9BD@kernel.org>
Subject: Re: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume
 since v7.2
Cc: "Carlos Caiza" <ccelc7@gmail.com>, "Miquel Raynal"
 <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>,
 "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
 <linux-mtd@lists.infradead.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Mika Westerberg" <westeri@kernel.org>
X-Mailer: aerc 0.20.0
References: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com> <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org> <20261228120732.GA6557@qnap.lan>
In-Reply-To: <20261228120732.GA6557@qnap.lan>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============2427601598220722348=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2427601598220722348==
Content-Type: multipart/signed;
 boundary=e568dd6fcc423c19b1121e3bb65f59f8e54f177214b941d8b95819014a51;
 micalg=pgp-sha384; protocol="application/pgp-signature"

--e568dd6fcc423c19b1121e3bb65f59f8e54f177214b941d8b95819014a51
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 28, 2026 at 1:07 PM CET, Mika Westerberg wrote:
> Hi,
>
> On Mon, Dec 28, 2026 at 11:54:01AM +0100, Michael Walle wrote:
>> Hi Carlos,
>>=20
>> thanks for the report!
>>=20
>> On Sat Dec 26, 2026 at 8:14 AM CET, Carlos Caiza wrote:
>> > Since v7.2, my laptop freezes for 5 seconds on every resume from s2idl=
e.
>> >
>> > The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). I=
t
>> > reads the status register in spi_nor_init(), which also runs on resume=
.
>
> Hmm, is there any reason why it does this on resume?

I guess, not really. This particular case could be moved. But then
again, it's not really the only code accessing the flash, depending
on configuration.

>> > By then the driver can't reach the Intel SPI controller: soon after bo=
ot,
>> > the firmware moves BAR 0 back to its own address (0xfe010000), while t=
he
>> > driver keeps using the one the kernel assigned (0x4f800000). The drive=
r
>> > reads all ones, takes that for a cycle in progress, and waits for the =
5 s
>> > INTEL_SPI_TIMEOUT.
>> >
>> > BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
>> > move itself looks like a firmware bug, so that would be a separate rep=
ort
>> > for the firmware provider. Also, I could only test this laptop, so I
>> > don't know how many other machines are affected.
>> >
>> > #regzbot introduced: b7b63475903c
>> >
>> > Tested on mainline kernels.
>> >
>> >     Stalls:
>> >       7.4
>> >       7.2-rc7
>> >       7.1 with spi-nor as of b7b63475903c
>> >
>> >     Doesn't stall:
>> >       7.1
>> >       7.1 with spi-nor as of the commit just before b7b63475903c
>> >       7.4 with the read moved to spi_nor_scan()
>> >
>> > A plain revert isn't possible on v7.4, because later code uses the cac=
he.
>> >
>> > The read move could be a fix, if the cache doesn't need a refresh on
>> > resume.
>>=20
>> I'm not so sure about that one, as there are also other reads on the
>> resume path, eg. for locking etc depending on the configuration and
>> flash. I don't think this should be fixed in the core.
>>=20
>> Mika, we could do some checking in read code for all-one reads on
>> the accessed register (HSFSTS_CTL?) and return EIO. Though this
>> looks like an awful hack :( Funny enough there seems to be a macro
>> for that: PCI_POSSIBLE_ERROR()
>
> Typically if a device falls off the PCI bus it returns all ones but
> SPI-NOR is part of the host bridge so it should not happen. For this
> particular system one option is to fail the probe completely based on
> the DMI strings of the machine or something like that. After single
> suspend/resume cycle the controller is not usable anyway.

You mean probing the SPI controller?

-michael

>> The real fix should be to fix the firmware. But I doubt that will
>> ever be happening.
>
> Agree we can make it also match BIOS version via DMI strings.


--e568dd6fcc423c19b1121e3bb65f59f8e54f177214b941d8b95819014a51
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCazJTNBIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iwhgF9E4AQTWrLcavh/kevu6yaQog8oUcLI6KP
RXRPF5H/aP5X5hZoAmVNcXKVq0jbnF5KAX9nnYy7fkgRGNNjLUX/ouqFgJALwfiB
DTzP8/gXIIlV1TK0MPVEycZRh7w5kXpd7Q4=
=aD29
-----END PGP SIGNATURE-----

--e568dd6fcc423c19b1121e3bb65f59f8e54f177214b941d8b95819014a51--


--===============2427601598220722348==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============2427601598220722348==--

