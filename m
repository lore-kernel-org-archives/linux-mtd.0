Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEDD606A690
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 14:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yuOTQ3Wz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oLSUgDlj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LCZNseJjJm7beQi11pY+Q9tSM9mZ8ru4+KMpqf+3AHo=; b=yuOTQ3WzIMlHMt8oyPX79EX99J
	vG36/q3s5y/OIucfnmr7+EQYFkIZis3bpcAYGxXv9Msg/gs4ZLg8IeCIaldyOTLL5QctsnklTAmx0
	Mei1uRd2NUE7nFsUlp37OSJkfERBUIXvTYMRUB7WQO5lsw5Bp1qSB6VCVfbiz4myNfIssamQzZtA+
	fIYRi+bfyw1mFLk4e9MZ+crw8l0nIoyHCZ9LsLsBuCJZQwRpWETxp9+iCmkfHle1r3HxA38pXzD08
	IP3mT7Dp2LaaqXk721CecyGioT00zubIF8G/Kf8bacCgjkXUPUKn4t/flf9bv7Vvzt4bc8MYTr7yM
	F89jc8aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0rR-0000000Ar1e-0w7H;
	Tue, 22 Dec 2026 14:29:05 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0rO-0000000Ar0e-0wRB
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 14:29:03 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6A54CC072AA;
	Tue, 22 Dec 2026 14:28:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0EFAA602E5;
	Tue, 22 Dec 2026 14:28:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33D78103C1951;
	Tue, 22 Dec 2026 15:28:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797949738; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=aU0tO7fYLZo9v35k7wvkSs2aB8CGJCxb910G7LKh4l8=;
	b=oLSUgDljs9OlFBx4W1R2JBS7UFPuVEdmTfUOdk1SG8puTB26u65Y12ZHfjrojDUQM+nPUu
	NvphkscDd5EvvQ26KRYSMcJTlJmvEWT44a6gioZkWDklrQMjAOr/4q8qrycXurSMjwCpB3
	XlXC1olbaV14IKTA2l0u0y57OW2d1p04Rk9lgdNWm/3WkC7t7UycoLGaiVmWcV7lwJScNW
	hyiWG3TqZJa6hZjB0aZlq0dXmpGVctVe2J+mowwN02DeWs+b0WNGagUegquMi/Q+jTVMS2
	tUmMxgT5PG91kKuMUPccXpQNxaHViYhsjD2nI8w3kuV7Bx+6+EvK5R4cffnXDw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>
Cc: Vignesh Raghavendra <vigneshr@ti.com>,  Michael Walle
 <michael@walle.cc>,  Pratyush Yadav <pratyush@kernel.org>,  Takahiro
 Kuwano <takahiro.kuwano@infineon.com>,  linux-mtd@lists.infradead.org
Subject: Re: [GIT PULL] mtd: nand: Changes for 7.5
In-Reply-To: <8733rqa8ls.fsf@bootlin.com> (Miquel Raynal's message of "Mon, 21
	Dec 2026 17:42:23 +0100")
References: <8733rqa8ls.fsf@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 15:28:56 +0100
Message-ID: <87bj6d75jr.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_062902_413677_06852C4E 
X-CRM114-Status: UNSURE (   3.63  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> This is the NAND PR for 7.5.

Pulled into mtd/next.


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
