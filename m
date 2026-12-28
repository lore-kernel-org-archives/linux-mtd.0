Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C62606A684
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 10:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wcHdrekl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C25YpPBT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:References:From:Cc:Subject:To:Message-Id:Date:Mime-Version:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IS/KKeO3bZ/6k8dPPvwmUUO00aJf77Wf/bCR+xJPvzU=; b=wcHdreklQM6+isEZ4BpqOwx9gR
	AFjaSMY4hHiccPUZsYNm3O/kYxP9uQ7pxtUdpkpOVDo4IK74qTaTBHY+l5i5xoPP5TSXkMwoRrKNj
	faYWaG72DVVnXke2N7vdEFU8GbwE42L5zA1ON7kUxvEgpEXwG7ZE/jRxkUPEDRmR1lPb5iQ97Oh41
	NsfQOQa7weI4iuqkQHtJIcsLr2dWbUWO9g5BWrsID2Uso3oZm3LAN7kjcMM5j3HeP0J6611be5vw4
	/+XExdv4FO6v2Ukfq78pNnTEvbodQbgQK2IdHgFS/kOhJXlM39SoUs7DQovmXxMMYHu7OTrW2ptba
	yhRX1z0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8Mh-00000001xe9-20Dx;
	Mon, 28 Dec 2026 10:54:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8Mg-00000001xdD-0VqN
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 10:54:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 6AAF96122C;
	Mon, 28 Dec 2026 10:54:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 96CDA1F000DA;
	Mon, 28 Dec 2026 10:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455245;
	bh=gjTSoVH5nbwPrt1XLBUiYjxz4zvaO13nuTtHQRFhucI=;
	h=Date:To:Subject:Cc:From:References:In-Reply-To;
	b=C25YpPBT7yzmwy79HFCkH34bl9grlPRoVtHoDuF1XN2JqlJ88iUscahUdIHUSO0mH
	 R1gzUF3ypeWUk82LMoMYBAnMk/bofiEqVD5NPYNYtBRmveVopE7mpXsk/bXWwlvb+m
	 3y/eLFAF7lpABNNUVRslP6rXEVlGuuanUxxleFwcciniQNeWPNUFpFTK+JklEuENav
	 /2fY0p0gdFXSB8j12wshuiGZI89fesXJufrMJcZLI4smqwn7tXn52pcgPxFuWZ5kP4
	 XjB+gaBFbyYsmeC95vximgNbY/hRSkgAgMEtbf8s2FrK65dJEFoxLpOrskIQv8ZAFr
	 lnxnZtzylMg0A==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Mon, 28 Dec 2026 11:54:01 +0100
Message-Id: <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org>
To: "Carlos Caiza" <ccelc7@gmail.com>, "Miquel Raynal"
 <miquel.raynal@bootlin.com>
Subject: Re: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume
 since v7.2
Cc: "Pratyush Yadav" <pratyush@kernel.org>, "Takahiro Kuwano"
 <takahiro.kuwano@infineon.com>, "Mika Westerberg" <westeri@kernel.org>,
 <linux-mtd@lists.infradead.org>, <regressions@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
X-Mailer: aerc 0.20.0
References: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
In-Reply-To: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4424196781574282502=="
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4424196781574282502==
Content-Type: multipart/signed;
 boundary=76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314;
 micalg=pgp-sha384; protocol="application/pgp-signature"

--76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Carlos,

thanks for the report!

On Sat Dec 26, 2026 at 8:14 AM CET, Carlos Caiza wrote:
> Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.
>
> The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
> reads the status register in spi_nor_init(), which also runs on resume.
> By then the driver can't reach the Intel SPI controller: soon after boot,
> the firmware moves BAR 0 back to its own address (0xfe010000), while the
> driver keeps using the one the kernel assigned (0x4f800000). The driver
> reads all ones, takes that for a cycle in progress, and waits for the 5 s
> INTEL_SPI_TIMEOUT.
>
> BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
> move itself looks like a firmware bug, so that would be a separate report
> for the firmware provider. Also, I could only test this laptop, so I
> don't know how many other machines are affected.
>
> #regzbot introduced: b7b63475903c
>
> Tested on mainline kernels.
>
>     Stalls:
>       7.4
>       7.2-rc7
>       7.1 with spi-nor as of b7b63475903c
>
>     Doesn't stall:
>       7.1
>       7.1 with spi-nor as of the commit just before b7b63475903c
>       7.4 with the read moved to spi_nor_scan()
>
> A plain revert isn't possible on v7.4, because later code uses the cache.
>
> The read move could be a fix, if the cache doesn't need a refresh on
> resume.

I'm not so sure about that one, as there are also other reads on the
resume path, eg. for locking etc depending on the configuration and
flash. I don't think this should be fixed in the core.

Mika, we could do some checking in read code for all-one reads on
the accessed register (HSFSTS_CTL?) and return EIO. Though this
looks like an awful hack :( Funny enough there seems to be a macro
for that: PCI_POSSIBLE_ERROR()

The real fix should be to fix the firmware. But I doubt that will
ever be happening.

-michael

>
> Hardware: HP 250 G8 (board 881D, BIOS F.71), Core i5-1135G7, SPI
> controller 8086:a0a4, XM25QH128A flash. Running Arch Linux.
>
> As a disclaimer, claude helped with the diagnosis and report.
>
> I can send dmesg, .config, traces or the change I tested, and I'm happy
> to test patches.
>
> Best Regards,
> Carlos


--76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCazI/yRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iUsAF/YDkAY4sjUXL8u1+seR1JZ3abZZmiLAKI
5O04HKcRsqZ4PKc+b625wlvqaTZOJq9PAX97jANTrKpnrkTPrDRfDkh5thzGTL3v
wO3WRYqf3ispRMD4zPoKg6okVhKOHBDjtXU=
=Zm4R
-----END PGP SIGNATURE-----

--76177c365e22653ea5662a48996ebe5f7421a1af098da034bf25a374f314--


--===============4424196781574282502==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/

--===============4424196781574282502==--

