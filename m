Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2F0606A327
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 09:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vpeK5BPm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGlrLGl4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OZm9wlG/b+oCqD3rvqLkrifTq9ZZ/DA5eZ6i0klp21s=; b=vpeK5BPm3o0WwdOn4phVNP2BBk
	Exf8W4oLOrS/SuhGF1cnQH/USu+0Cc0+jv43RqFmgWBBjU06Nav4U/MM7JXpGjuhA4r4wdcQ9OICY
	mLpQ+9nMru5E/oHtf+LQjFG3o1Q4RWxy5YbJ0ijeq9ooqzf9N0pbtGp6C5o7J+gfqdhW6hYtNMyHd
	E8py5x5bSfIwWbOfryn1578IKblsAQ3i8El+q+rCk+z83COuSjQxJ6uJKPvilr0YKFsxMSJwacSu3
	LFTTCg0bU4fuea30Y48yRssmZEs+0B4ErTZ8b531tJCU4SnUnAwtXbUo0cGLVjhsSg1sRccrJvdY7
	fvpVqk+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl6Q-0000000D6Bg-2XKq;
	Wed, 16 Dec 2026 09:15:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl6P-0000000D6BV-2lFJ
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 09:15:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C5B743B45;
	Wed, 16 Dec 2026 09:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461AA1F01565;
	Wed, 16 Dec 2026 09:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412513;
	bh=9nF8FQUKaSJZEzIuSZZ5cNIfyNPhBKW8C+8z3P6kVG4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nGlrLGl4/b3h6uA0wg/mXtOPoafOjdzRQFwgKyDbncAexOXorPoWQT30fmIVN+IWg
	 7+xgxhPgHJQOlF9ivXl0Wip8a7cQoCLrowYlmASYtavHVCbWQCeuzfy/EQA00DQyQ2
	 adgZXiUx0aP2/s5pteiLYtj5x6jeXafaWEtlhzDUHVw0GGTdHMzFDU73kkQKKa7i+b
	 bEywSFRtevXVQBtS06BVVdQS9K6d7zDLkVA8jyqprZiyhBYpGCIGJhJzH5SYDLphN9
	 eBzKwVL+UilLi+jtLNEPG02W39j0C2Kkv/cbnfxnyTAAQ8wVoPVR7aNU02dUd5M8b9
	 wun3czTXQgujQ==
Date: Wed, 16 Dec 2026 09:15:08 +0000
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
Message-ID: <20261216091508.GK87716@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
 <20261210120417.2190495-11-lee@kernel.org>
 <sashiko-outbox-261033@kernel.org>
 <87pkv2fqeg.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <87pkv2fqeg.fsf@bootlin.com>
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Miquel Raynal wrote:

> On 10/12/2026 at 12:27:48 GMT, sashiko-bot@kernel.org wrote:
> =

> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mtd: rawnand: nuvoton: GFP_KERNEL under controller lock
> >   inverts fs_reclaim
> > --
> >
> > commit ffe48388e93b5a611502ca00e434741b73ba0e12
> > Author: Lee Jones <lee@kernel.org>
> >
> > mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips
> >
> > This commit replaces the unconditional per-chip devm_kzalloc() of
> > nand->buffer in ma35_nand_hwecc_init() with a size-tracked
> > devm_krealloc() under nand->controller.lock so the shared buffer only
> > grows when a larger-page chip is attached.
> >
> >> diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/d=
rivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
> >> index 1a36b227ddeb2..b11833638e9d1 100644
> >> --- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
> >> +++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
> >
> > [ ... ]
> >
> >> @@ -238,9 +239,19 @@ static int ma35_nand_hwecc_init(struct nand_chip =
*chip, struct ma35_nand_info *n
> >>  	struct device *dev =3D mtd->dev.parent;
> >>  	u32 reg;
> >>  =

> >> -	nand->buffer =3D devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
> >> -	if (!nand->buffer)
> >> -		return -ENOMEM;
> >> +	mutex_lock(&nand->controller.lock);
> >> +	if (mtd->writesize > nand->buffer_size) {
> >> +		u8 *buf;
> >> +
> >> +		buf =3D devm_krealloc(dev, nand->buffer, mtd->writesize, GFP_KERNEL=
);
> >> +		if (!buf) {
> >> +			mutex_unlock(&nand->controller.lock);
> >> +			return -ENOMEM;
> >> +		}
> >> +		nand->buffer =3D buf;
> >> +		nand->buffer_size =3D mtd->writesize;
> >> +	}
> >> +	mutex_unlock(&nand->controller.lock);
> >
> > [Severity: Medium]
> > Can calling devm_krealloc() with GFP_KERNEL while holding
> > nand->controller.lock invert locking order with fs_reclaim?
> >
> > When swap is enabled on an mtdswap device backed by this controller,
> > reclaim synchronously writes out pages through mtd_queue_rq(), which
> > takes chip->controller->lock in nand_get_device():
> >
> > CPU0                                CPU1
> > ----                                ----
> > lock(&nand->controller.lock)
> >                                     lock(fs_reclaim)
> > lock(fs_reclaim)
> >                                     lock(&nand->controller.lock)
> >
> >  *** DEADLOCK ***
> >
> > CPU0: ma35_nand_hwecc_init() -> devm_krealloc(..., GFP_KERNEL)
> > CPU1: pageout() -> swap_writeout() -> ... -> mtd_queue_rq() ->
> >       mtdswap_write_block() -> mtd_write() -> nand_get_device()
> >
> > This triggers a lockdep circular dependency warning, and can deadlock if
> > reclaim writes to an already-registered sibling chip while another chip
> > is being probed under memory pressure.
> >
> > Using GFP_NOIO for devm_krealloc() avoids entering reclaim I/O under
> > nand->controller.lock.
> =

> This deadlock can only happen during probe, after first chip has
> registered and before second chip is registered (tight window) in cases
> where that second chip would be bigger, with an mtdswap configuration
> already set in this short time frame, under heavy memory pressure.
> =

> Said otherwise: not practically reachable.
> =

> One may want to clear that lockdep warning though, but I'll take the
> patch nevertheless.

Thank you Miqu=E8l.

-- =

Lee Jones

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
