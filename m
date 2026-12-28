Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84915606A31F
	for <linux-mtd@archiver.kernel.org>; Mon, 28 Dec 2026 12:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tisO+7nq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+/wWomd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rkV9PqJZHLWGTFHfrHVcPdjhdoyJItUv7MANEnEJXAU=; b=tisO+7nqTRAVxajCvkFyubK4pz
	rQr3y0GhX+Ah1sjW9y/CRv673X53kIC6yL7aOxP2JnWtdNfRdlNcge8oubjUdI99C5BdBDT80fqlS
	C7k2Gt1C9KXDzx5m0X4Dr48uOOgS5UwbWPRsDzCFgE3n+X06HePGY731WJPDbdYdtdaaYqRWmVMyM
	yL6tIq3zVijX3V46FFYPsZir4TI/jB9QAxXvoz9yVDaHt8F2In3S9WRqp2SiLOyGJPWmtNZjEaQH5
	52fMIILP1IGwbgycQrvo2tdkugRKP+JqID5cFmHC87j1lBqqz36B5hYaghhfHvhvoLb9xQLgDpMu4
	dw5FMlFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Vp-00000002Aui-47yd;
	Mon, 28 Dec 2026 12:07:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Vo-00000002AuL-3m7P
	for linux-mtd@lists.infradead.org;
	Mon, 28 Dec 2026 12:07:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A876942DF8;
	Mon, 28 Dec 2026 12:07:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77A41F000D9;
	Mon, 28 Dec 2026 12:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459656;
	bh=mYNMDilukyybNxUVOMXpbXw1wK/VKwToq0PBn3m8LMM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k+/wWomdK57VqGzG8BHB31lFgmrqZar+LKKMR1fcd8TFhQKkwQiBoL3fcClKw4C1k
	 FhFUaho8O+WW5wwYhCv0XTw++wPKjKwBQIivAHAWzxQ3Ix91f+U/4xU9k8y8q5eZPo
	 /6G8r8+2ptAm+mpvGUTI+wAw0AOerUBtO+c+a7Yzgv6YVnA8p4XPfsGZW0hTH4yPTX
	 js9P/+Nb0F5c+il04VEvSjAL/3z6i9bzchtOHx5nFp1dBFJ53TAEgpljB2EJ8ekiuz
	 j9T4thOglfxstei0ISjutCjdcUJ8fGtjbfOEW5+WpZMNCWfgyaLb8V7NTb0NEWPhAi
	 lsdf43CM6/PTg==
Date: Mon, 28 Dec 2026 14:07:32 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Michael Walle <mwalle@kernel.org>
Cc: Carlos Caiza <ccelc7@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	linux-mtd@lists.infradead.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [REGRESSION] mtd: spi-nor: 5 s stall on every s2idle resume
 since v7.2
Message-ID: <20261228120732.GA6557@qnap.lan>
References: <CAKBaGX3-KW1T0xXXewziRBKPEKuZv3Vb2Jxs=CMfs-M-x9ZvDw@mail.gmail.com>
 <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <DNWB6BXQ818J.M1Z4U51WV9EI@kernel.org>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Dec 28, 2026 at 11:54:01AM +0100, Michael Walle wrote:
> Hi Carlos,
> 
> thanks for the report!
> 
> On Sat Dec 26, 2026 at 8:14 AM CET, Carlos Caiza wrote:
> > Since v7.2, my laptop freezes for 5 seconds on every resume from s2idle.
> >
> > The cause is b7b63475903c ("mtd: spi-nor: Create a local SR cache"). It
> > reads the status register in spi_nor_init(), which also runs on resume.

Hmm, is there any reason why it does this on resume?

> > By then the driver can't reach the Intel SPI controller: soon after boot,
> > the firmware moves BAR 0 back to its own address (0xfe010000), while the
> > driver keeps using the one the kernel assigned (0x4f800000). The driver
> > reads all ones, takes that for a cycle in progress, and waits for the 5 s
> > INTEL_SPI_TIMEOUT.
> >
> > BAR 0 moves on v7.1 too, but v7.1 didn't read the flash on resume. The
> > move itself looks like a firmware bug, so that would be a separate report
> > for the firmware provider. Also, I could only test this laptop, so I
> > don't know how many other machines are affected.
> >
> > #regzbot introduced: b7b63475903c
> >
> > Tested on mainline kernels.
> >
> >     Stalls:
> >       7.4
> >       7.2-rc7
> >       7.1 with spi-nor as of b7b63475903c
> >
> >     Doesn't stall:
> >       7.1
> >       7.1 with spi-nor as of the commit just before b7b63475903c
> >       7.4 with the read moved to spi_nor_scan()
> >
> > A plain revert isn't possible on v7.4, because later code uses the cache.
> >
> > The read move could be a fix, if the cache doesn't need a refresh on
> > resume.
> 
> I'm not so sure about that one, as there are also other reads on the
> resume path, eg. for locking etc depending on the configuration and
> flash. I don't think this should be fixed in the core.
> 
> Mika, we could do some checking in read code for all-one reads on
> the accessed register (HSFSTS_CTL?) and return EIO. Though this
> looks like an awful hack :( Funny enough there seems to be a macro
> for that: PCI_POSSIBLE_ERROR()

Typically if a device falls off the PCI bus it returns all ones but
SPI-NOR is part of the host bridge so it should not happen. For this
particular system one option is to fail the probe completely based on
the DMI strings of the machine or something like that. After single
suspend/resume cycle the controller is not usable anyway.

> The real fix should be to fix the firmware. But I doubt that will
> ever be happening.

Agree we can make it also match BIOS version via DMI strings.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
