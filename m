Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BF3606A32D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 22:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SbBoC3NR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wRx24c6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cVowZ213hONNRR2cSSmPXaM8j3DVlQk1l3EIf+k08wA=; b=SbBoC3NRqiafpQYHY7AjvWt9Tv
	44VxKUvfjDxKT4Cps/OzZuSn/+zVZMf4XH8Um7oiNp4aEBh4EvKgYIbo9FYDylKR+BU+AMPl//uvB
	+fOrrkCR9cCe4csdmhcFLQkGyYL07pZtsnh/Tv962mhhhKMO3nJJNYocLM+WtU6JjBHFzbs8jajMY
	Hg6nvctM4/3njMEhgP8llyWtf+5x2nVbJtYRZw0MZCO7Vo26yXcrgCopLWp+Pn9hH8wN0dPvNX8iT
	4dRefqjyEt+0XVN4cX0MLQ7pY4F0qAY5SYlKhNTi+zkv26GAm+oqM9zm4lwnPMZkGxGkN1K1NDNUr
	tsjX8kVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3Zh-0000000AUbO-2CT3;
	Tue, 08 Dec 2026 22:22:17 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3Zf-0000000AUaO-0DwE
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 22:22:16 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F16C3C08C9C;
	Tue,  8 Dec 2026 22:22:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E0C8F60259;
	Tue,  8 Dec 2026 22:22:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D15D311ED017E;
	Tue, 08 Dec 2026 23:22:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796768527; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=/YfU3AEWPktvLvbPnUqXvh2UHzdjFA+CLJA5vCKAvbE=;
	b=wRx24c6RCPQbwGc4ez6GyzzDCjnKBls56JTw4AvcoLQetFQkp+CMHJ/BAx8HvIGcZn0Fmm
	G7xDDf5MjoJRwGoO7ZPg6D9Eqv8nCaZwOR19fZpKI4CkyyeEWr+TnXfiJZzaVoAV5gM82y
	/pcbTdtXIeoyDuYKL5QhkoU2HuV6WJvSSkpzEREFxNuUvT66hTyiUHYmhnphu2PUX4x9WM
	Ova+f9BwJuJEx1XXTFmHQ7aZ+ZynvgV11uP8IL+Mx+kR5sjfoL2UDZ+PDnqraYHPHZbbJH
	abNKiJLKDAu+R0lYX5VAhHYnhuc7jpIfrNkchG+DeIt9j97Y3aFBcbUT8FjUMg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,  Thomas Gleixner
 <tglx@cruncher.tec.linutronix.de>,  Robert Jarzmik
 <robert.jarzmik@free.fr>,  Kyungmin Park <kyungmin.park@samsung.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH v4 6/9] mtdchar: keep MEMWRITE data and OOB on their
 backing pages
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-6-5b23c7487d38@gmail.com>
	(James Hilliard's message of "Sun, 06 Dec 2026 02:58:51 -0700")
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
	<20261206-submit-mtdchar-page-chunking-v1-v4-6-5b23c7487d38@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:22:02 +0100
Message-ID: <87tskn5s6t.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_142215_239775_DF260820 
X-CRM114-Status: UNSURE (   7.38  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06/12/2026 at 02:58:51 -07, James Hilliard <james.hilliard1@gmail.com> wrote:

> A combined MEMWRITE can report success after programming only the spare
> bytes that fit alongside the data. An OOB-only request can also repeat
> pages because the flash offset advances only by main-data bytes.
>
> Bound each write by the current backing member and use its page column
> even after the last spare byte. With an unaligned concat boundary, using
> the virtual column for a data-only continuation can turn a valid NAND
> subpage write into a misaligned one after the prefix was programmed.

Maybe this should be prevented instead?

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
