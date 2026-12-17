Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7894C606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OTSRIP+p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LVHZ2ll/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ViOJqJFkyx4W0ZMexYuzXMK65xfi0JniGfad3n0dock=; b=OTSRIP+pJxq1FJCb6yXl+rxbmO
	oTvMwV/kTiNp9t9Sbu4Li8NVl1SmRyKtfLe0ltd8kbQkNgFYI3NtBr9HJLfxm5IgPZMsCuhWPk1Eu
	2JCgThtkj1aER6yzY3bftpHZr13MJ2VgL8MLEOpATY8knBeEZ39OrLwCZlUNZWcq7uF87sFkEEA2E
	hUUuRdSj81owiU+1e58fOTLiJs2KaJYVi5M+tK+0TDhyTbPPWBdjmvleBT8opH4BB829/JTOWY4sK
	p0z/eHYrUHXi/jnCOr5aZQMJPgQCd0YM6Ua0OnHfZXviscyEHz7XwLff9P3w/RUDPG1FZxi0I5Zep
	m2cb9vfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Wl-0000000GXeS-00qh;
	Thu, 17 Dec 2026 11:20:03 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Wi-0000000GXda-2I2a
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:20:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AE797C072A0;
	Thu, 17 Dec 2026 11:20:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22BA3604ED;
	Thu, 17 Dec 2026 11:19:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4528B103C1F9F;
	Thu, 17 Dec 2026 12:19:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506397; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=WezI6gyge2oHvXVx+EQOqssvSqGUa4Y7mWv0zMUiKqc=;
	b=LVHZ2ll/WIDkute83rlw3HnyMq/HwSrefUH1/lpqlPAaXDL9Ozbt5zevbtvHR1QTCPcfcn
	lPk1XkJG4DEjaet15pFv60RO8uks+npjg0hU4QQV5p9XOw9faGEDCA+C6epiLz74wNPTAd
	2XJPjWs64UoMv8iE50qOWlRdWDzvH0/fl9q5jAFlWHtiajlz9ABesjCITajGom/Gqa2aL7
	kphYEGij6j4z0vHojcSa70CWdrGIKYep3HoStJOjQpCV6rsNWZeG2MuPAxww5mAmyVq2uf
	Uly2vEQcco8hyn6tNgqEar+To04m0vR2fSVBdgEJBRvQwRFRgRpDH6C7Uh3/Ww==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Niravkumar L Rabara"
 <niravkumarlaxmidas.rabara@altera.com>,  "Piotr Sroka"
 <piotrs@cadence.com>,  "Jacky Huang" <ychuang3@nuvoton.com>,  "Shan-Chun
 Hung" <schung@nuvoton.com>,  "Hui-Ping Chen" <hpchen0nvt@gmail.com>,
  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Lee Jones" <lee@kernel.org>,
  linux-mtd@lists.infradead.org,  "kernel test robot" <lkp@intel.com>,
  "Dan Carpenter" <error27@gmail.com>
Subject: Re: [PATCH v5 1/5] mtd: rawnand: cadence: Fix DMA device
 dereference when DMA is disabled
In-Reply-To: <sashiko-outbox-272712@kernel.org> (sashiko-bot@kernel.org's
	message of "Wed, 16 Dec 2026 10:10:12 +0000")
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
	<20261216-perso-upstreaming-rawnand-fixes-v5-1-bf3743f7ce32@bootlin.com>
	<sashiko-outbox-272712@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:19:51 +0100
Message-ID: <87qzfgdui0.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032000_730597_C85ABB69 
X-CRM114-Status: UNSURE (   4.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 at 10:10:12 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mtd: rawnand: cadence: Fixes tag cites 5c56bf214af8 instead of
>   d76d22b5096c

Fixed while applying.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
