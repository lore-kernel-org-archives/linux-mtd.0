Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776C7606A687
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M2p105bM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vg02laAq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=30hUPwbpkTKMuN8Vl/n+Oj+ca1Tj/IBu3/U6y/IxssE=; b=M2p105bMWZB8zjuCrGFovl3JRG
	meg22GY5iXz+pHw/FS0Hf4/vHKJrF1NhdASbjikqv3+jnn7hYx6QA6GRTDHstFQ3zXaikRg8bdyPp
	u5vsPiftdOGS2jUHSA+T8Iu8D3qWnn28hRNJUSmRKcRD4ak7Rk3h8tCXnPMvRe9ekDKjLIrhqz/KG
	5MU+o29o1qBhP1wfNB23uXWcGOtUOyfjXuGWTBWx9wGbPSOxgdtH8cRM1QcZNVsbN6FbqSEywBfyt
	/8VwURzru7piLCh3jCHbvcDel41ozaXU3xJQwa82iW7C4nAk3L4b/pNP1vYFsI89wc16c8DyfDv/H
	J20zA3SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEKc-0000000BSp5-0Gno;
	Wed, 09 Dec 2026 09:51:26 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEKH-0000000BSjb-1acK
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:51:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7643F1A19E7;
	Wed,  9 Dec 2026 09:51:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4202F601DE;
	Wed,  9 Dec 2026 09:51:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F26C911ED02E5;
	Wed, 09 Dec 2026 10:50:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796809861; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=wEopVdmwdHX7JDpIt1drJBCvGDuQp5OJG4n1lTBiARI=;
	b=vg02laAqHbndBIYv9grlD7Oi4kUhdl4/E+hMBJZPrR3X3GLmotofoeVtqANX4mRvuAIFrY
	oE5cEtyp50n4CnneyVAVxdHvNGS9LVUlZ5wpHNMbBmfi1iU6lgFfg16hD5+jIR49jPe+dz
	Fp+RLJR9YDvh3hJ5tq7dw/XS5hUMPEkfh4y/tSeNz01T1za9qBgSGwnrlGJhhgHqII82kn
	/9O1kfU2vvoX/Sd4hhoupqw5shj7VRxW7WWtUbLNWGvFFtZlP44svofwFXPf4XZj9Bu2lS
	wW+Lm3k+f8StzIVvfnXsGGGNa93hegPInCZGyIcBTqRoZC9isXDooL6t+uAXSw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] mtdchar: keep data and OOB aligned across ioctl
 chunks
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
	(James Hilliard's message of "Wed, 09 Dec 2026 00:08:02 -0700")
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 10:50:58 +0100
Message-ID: <87v7524wal.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_015123_141413_3F4AD5A0 
X-CRM114-Status: GOOD (  14.34  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 at 00:08:02 -07, James Hilliard <james.hilliard1@gmail.com> wrote:

> MEMREAD and MEMWRITE split a request into chunks of at most erasesize
> bytes of data and of OOB, and advance the flash offset by the data bytes
> each chunk transfers. Two cases leave the spare bytes out of step with
> the pages they belong to.
>
> On SPI-NAND, an intermediate MEMREAD chunk whose spare bytes cover more
> pages than its data also reads spare areas past its last data page, and
> the next chunk reads them again. Patch 1 stops the spare bytes of each
> intermediate read chunk at its last data page, as adjust_oob_length()
> already does for MEMWRITE.
>
> An OOB-only request transfers no data, so every chunk of a request
> larger than erasesize bytes starts at the same page. Patch 2 advances
> such requests by the pages whose spare areas each chunk transferred.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>
> ---
> Changes in v5:
> - Limit the series to the two failures reachable with in-tree drivers.
>   Patch 1 is the v1 change that stops the spare bytes of intermediate
>   MEMREAD chunks at their last data page. Patch 2 advances OOB-only
>   requests by the pages they transferred.
> - Drop all other patches and the DiskOnChip G3 and OneNAND
>   prerequisites.

I wasn't bothered too much by those. Can you reintegrate them? Also the
mtd concat thing might also be broken on this regard, I'm fine fixing
those, that's not the problem. I just don't want patches fixing issues
which are not reachable.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
