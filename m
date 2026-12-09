Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6685B606A330
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOtlT640;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uBJztx94
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hO/Z1QwEikeQMpgEaTif/B7vGloFamODJmRomROriNc=; b=QOtlT640uGz0L7UmU+fY3Zs1Rz
	+bTIWuOw0Y5iNycTHL+Mk29hmBtgco6RHzJlwm6VWXmerjKv704mAODU3ZDwrIY5xy7ZpaHSkWyX9
	rFhCHxRwWwO+0qYLtQOW2y9Hp4QVHp5k97NUawi5pl2o4Iay2H3wfVeVqjM/3/7Dclam6h0WU6I1L
	yuO25bDhFbYyK72Gof2TdTwEfzrWwmAOvInUqJ8unUZzMwEp0sc699F03XK0bbtvbR5swMVdDfAj9
	NeVIkdI2wHwkziWXJQdyPv/jhZKK2OvKrMAmgysDhi6fLzxCLInvkbZhqVrZOJtjD11pySGXkszPU
	jePTQNTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMI-0000000Bhq8-0UqM;
	Wed, 09 Dec 2026 10:57:14 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMB-0000000BhlT-1B8l
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:57:09 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C9B161A19E4;
	Wed,  9 Dec 2026 10:57:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9E7A5601DE;
	Wed,  9 Dec 2026 10:57:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5AB7511ED0A32;
	Wed, 09 Dec 2026 11:57:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813824; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=EkJ2DOv4BIXw7c3z3c1wh1dEeR7G89qPdT8CS4R5hyc=;
	b=uBJztx94oR3u34bEoIjSs5okgEyt7po1ccmeScUD443vBa6sWJaBOf12LHUduYRCRMLLWU
	shma3jPbweK84xH8i3LUKuj2YU7dztV3mw0iulqp8rD2P7MRCVQo5fOK36HEl6ehY27pLN
	dVMKA3UKowTQFM8D+TpODx/kUThG1R/jDvC2HGzI2z9Dj3Ng6uAbOyGDqDeJBiMXn+0BHn
	6fu7dPKPN4TJmbWPN/Dm5QgJeC4CP66cr2DJwksSpLGA0syWpQfnYJ30ozlSQcdFi6ScB6
	yOXybU/kZWEM9mqDw+pVO0gbp1PabfFhlINhGzJVxmHcWDw9OP6E1hCzpNPFpA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
References: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
Subject: Re: [PATCH v4 0/2] mtd: rawnand: serialize OTP and BBT recovery
 operations
Message-Id: <179681382218.2410270.3990057382876710896.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025707_832062_72423B24 
X-CRM114-Status: UNSURE (   8.62  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAwNCBEZWMgMjAyNiAxNToyODowMCAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gTWFjcm9uaXggT1RQIHJlYWRzIGFuZCB3cml0ZXMgc3dpdGNoIHRoZSBjaGlwIGludG8gYSBz
cGVjaWFsIG1vZGUuCj4gQW5vdGhlciBOQU5EIG9wZXJhdGlvbiBjYW4gcmVhY2ggdGhlIGNoaXAg
YmVmb3JlIGl0IGxlYXZlcyB0aGF0IG1vZGUuCj4gUnVuIE9UUCBjYWxsYmFja3MgdW5kZXIgdGhl
IHNhbWUgY2hpcCBhbmQgY29udHJvbGxlciBsb2NrcyBhcyBub3JtYWwKPiBJL08sIGluY2x1ZGlu
ZyB0aGUgd2FpdCBmb3IgYSBzdXNwZW5kZWQgY2hpcCB0byByZXN1bWUuCj4gCj4gQmFkLWJsb2Nr
IHRhYmxlIHJlY292ZXJ5IGFsc28gaXNzdWVzIE5BTkQgY29tbWFuZHMgb3V0c2lkZSB0aGUgbm9y
bWFsCj4gcmVhZC93cml0ZSB3cmFwcGVycy4gVGFrZSB0aGUgc2FtZSBsb2NrcyB3aGVuIHdyaXRp
bmcgYSBiYWQtYmxvY2sgbWFya2VyCj4gYWZ0ZXIgYSB0YWJsZSB3cml0ZSBvciBlcmFzZSBmYWls
cy4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEKClsxLzJdIG10ZDog
cmF3bmFuZDogc2VyaWFsaXplIE9UUCBvcGVyYXRpb25zIGluIHRoZSBjb3JlCiAgICAgIGNvbW1p
dDogZWQ2NjUyNWIzYmU4NTBiMzA5Yzk1OTg0M2MwZDMyZGIzMWMyNDU5NwpbMi8yXSBtdGQ6IHJh
d25hbmQ6IHNlcmlhbGl6ZSBiYWQtYmxvY2sgbWFya2VyIHdyaXRlcyBkdXJpbmcgQkJUIHJlY292
ZXJ5CiAgICAgIGNvbW1pdDogNGQ5NjcyMTU5N2IyMjI2MDQzNmNiYzhmN2YxNWRmNDYwMWQ0Nzhj
OAoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQgd2ls
bCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlu
cyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBt
YWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1tdGQvCg==
