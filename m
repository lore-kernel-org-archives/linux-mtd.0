Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBD1606A31D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 16:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QkKYcaro;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EX3oteu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j+uxpETqujCLuOI5W9R4AxCC2nYexPJ1yfWgj6MyCdc=; b=QkKYcaroGMv7q0Q/+yOl4CP0as
	65ks3nRoiLa7mkT+vJFWI/aHz4Wd+GR+89wksVyHXgm/V4bx6O6qyCx82rtc6sYZm97Lf/i5WoMnC
	o33yItlYPldPI+oKwTaBcq2xBj/h4AdFKuudVg1RqqBi74Lm1F+uS+BCWOUl4xZXxjr7vaeGJ7Usy
	JQcKnHD2yVUIuBF902xGOy5SylXVzYPDci2npBE1iqq3SScpfhVHD3WyM2MuZOaxuBvcqtzj+MUZE
	Z1fP25hD6aFIEu5VPRB38KK+HZNhZK7Co3vkL21l0NPI5M/QTJt0v6ZcO3SbY02pXG8ga/ukOjib0
	zql2C06Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds4k-0000000ESXy-3dj1;
	Wed, 16 Dec 2026 16:41:58 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds4i-0000000ESXO-1lDu
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 16:41:57 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 03774C07293;
	Wed, 16 Dec 2026 16:42:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CAC3060887;
	Wed, 16 Dec 2026 16:41:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A0E56103C1D74;
	Wed, 16 Dec 2026 17:41:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439310; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=li025e/CRsq21EXe73bL11gSzoOI8IK2T+jTdYLjF3M=;
	b=1EX3oteuVCqXR7ohWovdR1FBRPTb4oy9yQfd4ZuvQV8As2V/fUthVYrCJZi0ghAlCNPjmc
	6nC/agvKc7n0ck7qF6Le1EYMK9/uQVYJvVVNfWbvyVDgEPsDp8LGbnIZ/MHpIXNDRt8m7c
	PxrV0OhV+r8YyCTYHZVKbdUCvA2p37dKhkumxqesNqc3cfQECwb313Q9BB2iLp4G+hrNgN
	8qQAjn2Vxrab1N6u3sbANYWwbN/u9zaFTgbZQ6/02ilUG3hXNlfXExBvD8FYNLn9WwyJLI
	TENHATBUsQTNwoUot17E3evQuNrw/S68pVqBjcWHxe1pOaLX8MRg9VT0g2TSaQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Steam Lin" <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
In-Reply-To: <sashiko-outbox-272831@kernel.org> (sashiko-bot@kernel.org's
	message of "Wed, 16 Dec 2026 11:02:50 +0000")
References: <20261216-winbond-upstreaming-spi-nor-w25h-v2-0-3be65906a0e1@bootlin.com>
	<20261216-winbond-upstreaming-spi-nor-w25h-v2-5-3be65906a0e1@bootlin.com>
	<sashiko-outbox-272831@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 17:41:46 +0100
Message-ID: <87h5gd6uut.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_084156_653959_65AD65B9 
X-CRM114-Status: UNSURE (   4.73  )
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

On 16/12/2026 at 11:02:50 GMT, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mtd: spi-nor: winbond: missing w25q128_fixups for
> W25H12RV-M

No, already answered.

> - [Medium] mtd: spi-nor: winbond: missing SPI_NOR_QUAD_PP flag for
>   W25H12RV-M

Fine like that.

I don't plan a v3.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
