Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3C2606A321
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w2mDMd0P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q+zTpx85
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mUglaSEZZ29HPNzTA6AMMQp8uS8o8Z6M9EawSiGLYfg=; b=w2mDMd0Pmg0qrUCLYSxjKRLlG8
	pLvcBMdOGhYFB5rRrCD2ifXs98s+u5H1ud2JI6siwyZ8ser/W0iy+ImCT+4oP8Fv8ZFC36381DHfp
	W4YLg4r47r9gFXNuqPfJcLdu59RKZaR3YRbrkeXUxmEZdFv9Thj7A+074fc3gmYYulQQAALPvT9vl
	+XJx6WM8ju5bG7cZzeil14CDMqs/2O7nMC5hXBLUmsw2QIzo+w/ihwSTyKOBoHlazXCR0EO2TNb+j
	agKZr0wnJm6Nd/wVxvpRk41xk+FeMJuggvNvWlfxI1p+Nnpcpde+Cf/yS0BriPTj9oIFtvf4tI/Aq
	tP8haQqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlzZ-0000000DKgN-3lZy;
	Wed, 16 Dec 2026 10:12:13 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlzX-0000000DKfe-1xkY
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:12:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 934B81A1ADD;
	Wed, 16 Dec 2026 10:12:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 55D4B60887;
	Wed, 16 Dec 2026 10:12:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2436F103C1EE3;
	Wed, 16 Dec 2026 11:12:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415927; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=JgIzK2L64jtcCeeSLBeC+CxZ422nKStl+ZyR0Sr5aFw=;
	b=q+zTpx854LcVeKN0qo0qZSNjnexR6M8w2gjXnjV3RYjVDXpX2USg5Q9QlzPLxI/2SdMwFZ
	qvr4QSz76IwXJfmJe1GK7IgJN5wNIXIxagAg4JXt34RYKXZuLDKLLoKRlPhEgKZQCrT5A4
	2pFHuOJbBYmH76/XZL8TvDUmJmS7y6sw1RqzWapqyI/4vkus3rana8CRVWVfv0Mf8wn/KH
	MJR90VCssK22GYimQq07hgSd5fCciGNWNBigyWHuiW4PbwjrKItZKlZiP9zJCNquUYvPg9
	CNBiTEFylSOHwak//1/zORZR/L1cqg7AJ1mQYMEVt9tx+JeUgz5RXd2TJmgLdg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Steam Lin" <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH 02/13] mtd: spi-nor: winbond: Add support for W25H64RV-Q
In-Reply-To: <sashiko-outbox-263357@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 11 Dec 2026 12:16:51 +0000")
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
	<20261211-winbond-upstreaming-spi-nor-w25h-v1-2-73aedf953359@bootlin.com>
	<sashiko-outbox-263357@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 11:12:03 +0100
Message-ID: <87wlp9edqk.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_021211_642426_D40C9C78 
X-CRM114-Status: UNSURE (   6.10  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/2026 at 12:16:51 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mtd: spi-nor: winbond: Spansion s25fl064k shadows W25H64RV-Q
>   JEDEC ID

Yes I know, that is what I said in the commit log. I have no solution
for that yet, it is kind of orthogonal. This part already exists in the
Winbond driver anyway, this is not a blocker.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
