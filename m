Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF79606A333
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 11:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0goHu2uO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H1RdoVn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EwzWqc+LtDGAW62Jsi52HmBuwBQlWL54zc6wVND0Zec=; b=0goHu2uOrKMdz2vT06W5iQYrvQ
	hTxUuRKDxSSq47tEKe8lykCM2HNPLBG07s/b3cPqbz6CSVf1C+sqM83WOr4/sMm3AAyStMfGq25eR
	ockChkIakuFbB/IgZmOLFmg0dnnp76L75HN30Eheha9URzkh8Ggfdvz3TBezO3dIo0TKK9SBkm5gj
	WZCnoy6ShGg94unNHaXj43IYV/lFt5K85+arpjMW/2NGDF4yWp5IU7Rp7M3jcXLR2IO+zwpC/IU4O
	5caIh+FZHwIW7B9AVffbQVLLsHeEWj12M4aHbTrdX5QMOSmBNXWoXM3BbS+SAPkW5Mhej1QoyS9wM
	3EnoRdtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxq9-0000000ATWm-0OdJ;
	Tue, 22 Dec 2026 11:15:33 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxq6-0000000ATWL-1ls4
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 11:15:32 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EFB6E1A1BA9;
	Tue, 22 Dec 2026 11:15:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BC161602E5;
	Tue, 22 Dec 2026 11:15:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8F967103C1255;
	Tue, 22 Dec 2026 12:15:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797938126; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=AXq5n0kwdrbJakIV02Tf4P9TxYW/Kw/ZVv8iuOKZt4E=;
	b=H1RdoVn5jQiXCEbQ3F4uFdoZ06YmNsChqiB/6nzVanLzn3h3J8Rz/20tsivKQB0G+m9ByM
	ESBctw5K9cuDuAgppk27saN/4MX5brZ1fNx4bjaOmYFDMIFJShMjZa/6tZsIL/hxFxxuDn
	1Sfd2Ii6PS71npADji3vF6uDQ7qxi3sjb6j9lVg0tNnC6PLHu0Icl+KlLLuigxDwdC+XUZ
	ccnK2vCjv5Rf9cJ72FLv7fyenf1jXMgl3oE3Uem0Gb5Mm7XFzJz3QV+C10sjaHfOwZG9Fa
	ofcqCyoNaS2QdCZ6DzlUSkCXiY7FUNZcIbek3oKq8fACJkZ4KfL5/pUPZt8KxQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Fang Xieyan" <fangxy@xiaopeng.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,
  sashiko-reviews@lists.linux.dev,  linux-mtd@lists.infradead.org,  "Lin
 Qiaojie" <linqj@xiaopeng.com>
Subject: Re: [PATCH v2] mtd: rawnand: nuvoton: only check BCH status of
 configured ECC steps
In-Reply-To: <sashiko-outbox-284172@kernel.org> (sashiko-bot@kernel.org's
	message of "Tue, 22 Dec 2026 10:54:33 +0000")
References: <20261222104338.96842-1-fangxy@xiaopeng.com>
	<sashiko-outbox-284172@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 12:15:21 +0100
Message-ID: <87v74l7eie.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_031530_602741_7B0033EC 
X-CRM114-Status: GOOD (  11.88  )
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


>> Stop the inner loop once j * 4 + i reaches chip->ecc.steps.  This
>> skips the unused status fields and is a small performance improvement
>> for this uncommon configuration.
>
> [Severity: Medium]
> Is this commit message accurate in describing the change as a small
> performance improvement rather than a bug fix?
>
> On clean reads (status == 0), ma35_nfi_ecc_check() already skips the
> inner loop via "if (!status) continue;", so the added break is never
> reached on the error-free path.
>
> When chip->ecc.steps is 2 and both configured steps have correctable
> errors, the previous loop continued to i = 2 where an unused 0x00 status
> field entered the else branch and falsely returned -EBADMSG.  Describing
> this as a bug fix would also make its stable-backport relevance clear.

Ah, that's right, previously this configuration was not working at
all. But actually I am wondering if that logic ever worked. Any time
where there would be error-free (0x00) bytes in the status register and
at least one step with bitflips, we would report -EBADMSG. So this is
very wrong.

Sashiko is wrong on one aspect: it requires one of the two steps to be
error free and the other to contain correctable bitflips, but it does
not matter, the logic leads to a failure.

I believe the fix should be slightly bigger than your current proposal?

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
