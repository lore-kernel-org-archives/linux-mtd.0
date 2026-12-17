Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED70606A32C
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R7iDX6FP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v/ytYhvd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7Y5sJOxDngB5BFRZ+DVCQQmrjjRUOMFFy4q6Ewvt74M=; b=R7iDX6FP+P/2PtrU3NcTixdlUr
	nfIBPx1pys0/91lFs4xDdx0bu9okM881RT2X8H+UqLc564DzxIwMzBSDhL8/lt896rGZnZINoFdaX
	aKmyA0bMYg/ypCvaqdSrl4o+VHtgXU/a+rx5QgkbOUKN5G47IebTp75suryBDx8cjnZC60u0jB58/
	bk1khsAsZWZ718eYQ58wCvGVU1l6UHXuEPskddGuMa4ArqXhscvsOI/M+y/dlAUA/JgC6y/NLcZdY
	uJQmw38kCxaY5VICeNzqE11PtDNULFD7k4gwyv4qV66CLgNW7Q5uTgenAg0BRh1Xo1oqzIHMvZi/m
	UHEdjV4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9u5-0000000GdJt-3GgN;
	Thu, 17 Dec 2026 11:44:09 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9u3-0000000GdIS-1LPT
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:44:08 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 763764E419FA
	for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 11:44:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4C0A9604ED;
	Thu, 17 Dec 2026 11:44:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 79F5C103C133D;
	Thu, 17 Dec 2026 12:44:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507840; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=KZvI7fsTJNfFpTF31UeS0gye2cmNN8D2XZhk7I87gEc=;
	b=v/ytYhvdN3WIelxwDK5Sx0KA1KncWrUQoWWRF7SMjtghsVHhrf5+C9FLGHCU7qy05qNjlp
	mMDkFUqrrCCXU8b5BpltXfB8euH1udw1qY9Eyi117b9tgtu/w8VbOpPmB5eIRPKzXxhynN
	p034l8bSfKr1JBCif6vohi1HuepMY2F8pFaM9LgE9WnyfDAnDGcxrt26jffEtqZw56Xmjd
	Ws7o1ni/s7ftmX8Rvb/t+FnI2Bm1qJGjjM7OIbDZtXP6vAQszQ2ZLtG06Mmj09qDMCyNI5
	+aCmqZOya2ShHaJxtYxvY5bjIL4upRFnOLyZTPtIw1elaMdLmck6mPv6ewkmPA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: patchwork-bot+linux-mtd@kernel.org
Cc: linux-mtd@lists.infradead.org
Subject: Re: [PATCH v4 0/4] mtd: rawnand: cadence: Misc fixes
In-Reply-To: <179750701389.2333304.3501788923301773574.git-patchwork-notify@kernel.org>
	(patchwork-bot's message of "Thu, 17 Dec 2026 11:30:13 +0000")
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
	<179750701389.2333304.3501788923301773574.git-patchwork-notify@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:43:59 +0100
Message-ID: <87fqvwdtds.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034407_520250_DD4F3B13 
X-CRM114-Status: UNSURE (   6.24  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> Here is the summary with links:
>   - [v4,1/4] mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
>     https://git.kernel.org/mtd/c/968644bc0520
>   - [v4,2/4] mtd: rawnand: cadence: Only copy the delivered OOB bytes
>     https://git.kernel.org/mtd/c/7cdb978f3428
>   - [v4,3/4] mtd: rawnand: cadence: Size the bounce buffer correctly
>     https://git.kernel.org/mtd/c/8c9e6137b848
>   - [v4,4/4] mtd: rawnand: cadence: Serialize the bounce buffer resize
>     (no matching commit)
>
> You are awesome, thank you!

Somehow the patchwork bot has taken v4 whereas I applied v5.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
