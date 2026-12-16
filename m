Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5903A606A338
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 11:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bB8bAI96;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWaSstzj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eD4XJAEZbj5OiYAVwS+UAj5a3QIkdENkdfy9eyJsq98=; b=bB8bAI96w/fnm/0xLV/TCPgdDb
	EphogQAEbJQ7QfH5h/9DGVy71lnMPUD6k568n2pLFfT3h6E0jXwL5ay6kSEu88kuBvx0RZuGEEXyg
	w6dBcS1dMorrqOxEuxEitAtcrt16IHFOENFNZqbN7qENKh1vTOYqQxboO2zlv62KRSne/5UT9SaY4
	FNOYT+aFu4r18iZl7rr4pz1TEr2iJsegMm+pdYHM5dGohjawQZW4Sr73A+J8idoljJe/Wtx8mkLwt
	XWtvgp8v7XHqYOsWAYMWqRuv7zHZx3F3hrBtEG2xTRUKGss7oTJCR/Gl0R1xMoPktPYzGtO64jHP9
	25XeOOPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnLt-0000000Dazc-1R2F;
	Wed, 16 Dec 2026 11:39:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnLr-0000000DazS-1PFe
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 11:39:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5EE54605CA;
	Wed, 16 Dec 2026 11:39:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EEE61F00936;
	Wed, 16 Dec 2026 11:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421158;
	bh=nEAAs9YLeu2fpMv4KDwg2bHKpkeKmucAjIeu7oP4z/w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SWaSstzjAao8X023afeJFQqW+4UmEni/hZ1F4W737LFyiNzYSjcKPIKTlx44cc8Db
	 Dd2vEI3BFcflX/yRf2GzT5Bntrr9jxU0TM/yQi2aw4Q3TLR0CtX2PZWxPUVTwQX2mY
	 DJJ3bUVyRGE9Y2A0X5zpHoRSNFsRcvLgVcklrTnnxZAJ6Y1bZQXRkaCU92EWrDr1lI
	 UVuM0Os5KyuF6FgXylpB8m7V/QGwMIbELTcobuSQDi2Rpg2ERd5wB06F33pnXqocWk
	 /NubYUjKdNvBO76XzPIOqaxW56JhQfxyUJEAdXqB35knBtCiQT4hSdU7GHHsn5DzFS
	 +0Y95jTewYrdA==
Date: Wed, 16 Dec 2026 11:39:12 +0000
From: Lee Jones <lee@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: sashiko-bot@kernel.org, Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>, linux-mtd@lists.infradead.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage
 buffer for larger chips
Message-ID: <20261216113912.GL87716@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
 <20261210120417.2190495-11-lee@kernel.org>
 <sashiko-outbox-261033@kernel.org>
 <87pkv2fqeg.fsf@bootlin.com>
 <20261216091508.GK87716@kernel.org>
 <875wwtft61.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <875wwtft61.fsf@bootlin.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Miquel Raynal wrote:

> =

> >> >  *** DEADLOCK ***
> >> >
> >> > CPU0: ma35_nand_hwecc_init() -> devm_krealloc(..., GFP_KERNEL)
> >> > CPU1: pageout() -> swap_writeout() -> ... -> mtd_queue_rq() ->
> >> >       mtdswap_write_block() -> mtd_write() -> nand_get_device()
> >> >
> >> > This triggers a lockdep circular dependency warning, and can deadloc=
k if
> >> > reclaim writes to an already-registered sibling chip while another c=
hip
> >> > is being probed under memory pressure.
> >> >
> >> > Using GFP_NOIO for devm_krealloc() avoids entering reclaim I/O under
> >> > nand->controller.lock.
> >> =

> >> This deadlock can only happen during probe, after first chip has
> >> registered and before second chip is registered (tight window) in cases
> >> where that second chip would be bigger, with an mtdswap configuration
> >> already set in this short time frame, under heavy memory pressure.
> >> =

> >> Said otherwise: not practically reachable.
> >> =

> >> One may want to clear that lockdep warning though, but I'll take the
> >> patch nevertheless.
> >
> > Thank you Miqu=E8l.
> =

> I actually faced the same issue in my Cadence fixes series. The locking
> approach proposed by the LLMs (in my case as well) is the wrong one. The
> good way to handle this situation is to mimic what other drivers do,
> like the sunxi driver: register all the chips at once after they have
> all been scanned. This way we no longer have any race with chips
> starting to being used while controller-wide ressources (such as this
> buffer) are being modified. No need for the controller lock for that.
> =

> If you don't mind, I implemented this approach both for the Cadence and
> the Nuvoton drivers in my series, so I will drop patch 10/10 from this
> series and apply the other approach instead. I believe it's a better
> appproach which also prevents these (unreachable) lockdep warnings.

Sure.  No problem.

-- =

Lee Jones

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
