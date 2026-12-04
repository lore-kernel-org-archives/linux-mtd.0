Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B9B606A334
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWbtNiwm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F+P1jyuS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sdHHjP+UYQc/zHFUw7G90AcszqwrwSN98Ml/KM+XeIk=; b=HWbtNiwmTu1fElyXLoeMrVZU11
	XYklyYZV32DvVYfoOP3lm4EAaMtPfMA93GC7EEwqp62zxZxtf1ZClQ173Q0DxTrRJQ2Ygmy96MDsR
	FBA0Lwi4cwQ7vV6vXqZKLf+Z2Q4sM/x0xDC7K6GBja29AFGSjrKVwWnWOhJm1t5RmSUfb8ULvS29X
	GHDKrHHIE2PJNaOUQJTrQvJtqJKGgZA96JeTiVp+7q6NwTgZ39RJsBdKMdmCk2oY4fp6aGncRH+0L
	YdIXg567cYy5o2IVDXXAH28442wquqCxGm03IiMVZYTJ/ZIGNrFk5nKzKTiBX7QTRO8jnJiFIND8y
	LfFP7Adg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav1-00000001XbV-15dd;
	Fri, 04 Dec 2026 21:34:15 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaud-00000001XMv-2Gyj
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:58 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1112AC026DF;
	Fri,  4 Dec 2026 21:34:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 12011603C4;
	Fri,  4 Dec 2026 21:33:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E5E5411EA1870;
	Fri, 04 Dec 2026 22:33:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420029; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mD00K1mjYvcmHDWA8lDiaHybtOuS7qqEB3FzR3byiCE=;
	b=F+P1jyuSx6BX8OiwXhlKmzTq2f7s0Wwxse8Lu4xsjRQbttv61D30ScS0zFSVR1mbOWU0zC
	1SacYdUJk1hk6eFW89pNX9wKEIW653rjAYR+GdUIw/qCDmhNnuBukq+aKcTA2G0jT01K8/
	m8QmEqnDQ/uj9sAby6tmLsoyFgVoUDcnBxeXxB0/+6EYmuXSmEgnUTyb67rk6y8iEfMbLd
	Mdm7J27teGau0asHOYzM3hNdCCbaGCEkTtBO1/wOOaYrV0CotgFIgacwQKxCYMstOkmR4v
	WOVe9wGmbCv2JeDM42ZZqA0x7SbMizG1fuV8DGksWU907Rn4MWqoDfJHsZj6LQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
In-Reply-To: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
References: <20261120-submit-atmel-nand-irq-teardown-v1-v2-1-7460e7c8c163@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: atmel: keep the HSMC clock on until
 the NFC IRQ is freed
Message-Id: <179642002749.1379194.9675713372416004917.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133353_000065_0A219215 
X-CRM114-Status: GOOD (  10.42  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMCBOb3YgMjAyNiAwOTowMDo1MyAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gV2hlbiB0aGUgQXRtZWwgTkFORCBkcml2ZXIgaXMgdW5ib3VuZCBvbiBhIHN5c3RlbSB1c2lu
ZyB0aGUgbGVnYWN5IERUCj4gYmluZGluZywgYW5vdGhlciBkZXZpY2Ugb24gdGhlIHNoYXJlZCBp
bnRlcnJ1cHQgbGluZSBjYW4gc3RpbGwgY2F1c2UgdGhlCj4gTkZDIGhhbmRsZXIgdG8gcmVhZCBy
ZWdpc3RlcnMgYWZ0ZXIgdGhlIEhTTUMgY2xvY2sgaGFzIGJlZW4gZGlzYWJsZWQuCj4gVGhlIHJl
bW92ZSBjYWxsYmFjayB0dXJucyBvZmYgdGhlIGNsb2NrLCBidXQgZGV2cmVzIHJlbGVhc2VzIHRo
ZSBJUlEKPiBvbmx5IGFmdGVyIHRoZSBjYWxsYmFjayByZXR1cm5zLgo+IAo+IFJlZ2lzdGVyIGEg
Y2xvY2sgY2xlYW51cCBhY3Rpb24gYmVmb3JlIHJlcXVlc3RpbmcgdGhlIElSUS4gRGV2cmVzIHRo
ZW4KPiBkcmFpbnMgdGhlIGhhbmRsZXIgYmVmb3JlIGRpc2FibGluZyBhbmQgcmVsZWFzaW5nIHRo
ZSBjbG9jaywgYm90aCBvbgo+IHJlbW92YWwgYW5kIHdoZW4gcHJvYmUgZmFpbHMgYWZ0ZXIgcmVx
dWVzdGluZyB0aGUgSVJRLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtz
IQoKWzEvMV0gbXRkOiByYXduYW5kOiBhdG1lbDoga2VlcCB0aGUgSFNNQyBjbG9jayBvbiB1bnRp
bCB0aGUgTkZDIElSUSBpcyBmcmVlZAogICAgICBjb21taXQ6IDlhYzJiMmVhODNlMDZlNTg2MzQx
Yzk0YmI3ZjQxNzY1ZGI3ZDYyM2YKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10
ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhh
dCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
