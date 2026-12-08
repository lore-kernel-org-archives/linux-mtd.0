Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D0D606A32D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 22:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pp7uRGbD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Y0hkpydf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lQ72k7cgLb/kM5EkGv+P5sosV1qQXd/jpAH/VKSspLo=; b=pp7uRGbD0RumtTNYFGgiJ1tg+Z
	LLGk/S/fjBLXUfT7jYPZwb5zMSo7ZD8zu2+/f7NFYoXBMuJB0NzNf2ze9WlPz3m4przaFV2pdJo5j
	3uA9BTgHc8qEFYZ0PSPJSRF5mJcbBP1cfTVMuaDh5K2tPI9WK8TjJMfsrxeNz0ek3bYT8WcDmp7//
	vFd0agUI8OdNL6Su5qfF97IA5mQ0bgY41VD4ZCH93mwXzYu5MrhxIoxk9Z4IoKGdft7a9ooYAcrJH
	Cjqs8iYak0MZPBiN+KebRvcKTROHcL6Kc3Mfn5lofgGKnkm+a58PhSxk191h9waq6r7hKctQzI6T3
	8fJJzWcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3dw-0000000AV4W-0KB4;
	Tue, 08 Dec 2026 22:26:40 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3dr-0000000AV3T-2PkG
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 22:26:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 42843C08C98
	for <linux-mtd@lists.infradead.org>; Tue,  8 Dec 2026 22:26:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64D5D60259;
	Tue,  8 Dec 2026 22:26:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C05C811ED0183;
	Tue, 08 Dec 2026 23:26:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796768788; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pzbkB3tQQjVaX+LlV/YrdRPnAkeGmTMR65niKt5vUn0=;
	b=Y0hkpydf6aJQWD8vaMQsTaY10p9vctTKr0Krap68lgzaJlnlR+NOEmHIx6ONpvhs8DeSla
	ExwLANrLQ7JISgQXjIBEFkBrOT1LVRvs+q6ILPojWgPi+dnlyhRvtQxRY5MqJeqVHFX/Uf
	pl4gJNdvjednjczdkhwH4N+2WlFhDCM8uei50ElzlEa3UkQ+J0ObrUWrrDpOooGpu+UuEi
	baGJ2nnzY45TV9ZSBGRDuYGmjV3bhvzazvD0Egp+fYLsRjYGK+sEu2tsvla9swWnARvQkk
	Wwjted+pEkWleXK25nhysL/EJqPmjsqHezaeBt/ndTkBJmX1pqJvm/alCCr6gg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,  Thomas Gleixner
 <tglx@cruncher.tec.linutronix.de>,  Robert Jarzmik
 <robert.jarzmik@free.fr>,  Kyungmin Park <kyungmin.park@samsung.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH v4 5/9] mtdchar: keep MEMREAD data and OOB on their
 backing pages
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
	(James Hilliard's message of "Sun, 06 Dec 2026 02:58:50 -0700")
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
	<20261206-submit-mtdchar-page-chunking-v1-v4-5-5b23c7487d38@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:26:25 +0100
Message-ID: <87o6av5rzi.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_142635_762869_BF523AA5 
X-CRM114-Status: UNSURE (   6.48  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDYvMTIvMjAyNiBhdCAwMjo1ODo1MCAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gQSBNRU1SRUFEIGNhbiByZXR1cm4gdGhlIHNhbWUg
c3BhcmUgYnl0ZXMgdHdpY2UgaWYgYSBjaHVuayByZWFkcyBwYXN0Cj4gaXRzIGxhc3QgZGF0YSBw
YWdlCgpJIGRvbid0IHRoaW5rIHNvLiBJJ20gc29ycnksIEknbSBub3QgZ29ubmEgYm90aGVyIHJl
YWRpbmcgdGhlIHJlc3QuIElmCnRoYXQgaGFwcGVucywgdGhlbiB0aGUgZml4IHNob3VsZCBiZSB0
byBwcmV2ZW50IGl0LgoKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
