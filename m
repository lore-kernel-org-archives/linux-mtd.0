Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E588F606A330
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c/SjqGl2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QxW05iVS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ak+prcDnfBTuOXuREP8w2nd7quLh2424YsihoPjRT50=; b=c/SjqGl2Nu4eTaBH6Ar8/zm49O
	hnroyuZQIP05Hgc8/rLmmHkAJOGuZ5Io0TwyAM4WjZflbf18FKZ8WkbIM0008Yo+uoiqchM4SkoYT
	aA6ywNCNBnvnPJA2KDdFTRhXqbYpUm5EqxnFv/WTvyhp2PKPCG1GIJfnmEi0cNurjuapLcezIax4q
	dG/3fyj+qcGI46S2Nnv2cSJdtAPYetORP1yMe7BYJNd7LrQA2agmLIE/kyvRux2g+X7jk7h10Ixop
	L/x/mdrlBwJrH0xwcw6Ewh5NlU3ihNRa0vHwFlQ8ENH9VjgQ2F/imgbwvAr/b2p2U6Wq6f1MUHNqH
	gnQRNIMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMI-0000000BhqL-26x6;
	Wed, 09 Dec 2026 10:57:14 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMD-0000000Bhm0-12lt
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:57:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 08DA4C08C9F;
	Wed,  9 Dec 2026 10:57:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 00579601DE;
	Wed,  9 Dec 2026 10:57:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3020111ED0A3A;
	Wed, 09 Dec 2026 11:57:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813826; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=29Ozb/g1PQFchHYXWVe1OcCgdMnhzfmyMIK0hY2ZcUo=;
	b=QxW05iVSLSzzLw/xvls3B4fcMlAaHSXdAdGt8gXo9VYRTbCfyxA6EaCQ5f3S0V6bSjiw+H
	r1AMy9SKlP2FYq9HJ2kNEac3AhHLuaRc8HCXY5vv2LjTWnJgruL/iSIgaHL2pLyC8eKURh
	8UMZnch+tb9EqSYt35Z4PABku/BxjIi27GpweP60ia6Mvno1d+KdOqq+bxnwz9S3Z2yKQf
	3eLp4PQgH0OMVziA+ls+d5oS/TkbpnfSqjruFrTSnE8THSB5b+jxNohJV8gJvZY5O/av0e
	W7vrYLHLGFtWhPXuNJTKmBD3h8MLZDWN+q6QDV6XIDt7hfvj10ygNh8gQTPUQg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Kyungmin Park <kyungmin.park@samsung.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205-submit-onenand-oob-write-progress-v1-v1-1-dca24721ddf6@gmail.com>
References: <20261205-submit-onenand-oob-write-progress-v1-v1-1-dca24721ddf6@gmail.com>
Subject: Re: [PATCH] mtd: onenand: report OOB write progress after
 programming
Message-Id: <179681382501.2410270.8738639508497784344.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025709_818724_633F8442 
X-CRM114-Status: UNSURE (   8.77  )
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

T24gU2F0LCAwNSBEZWMgMjAyNiAwMDoxNjozNyAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gV2hlbiBhIHBhZ2UgcHJvZ3JhbSBmYWlscywgYSBjb21iaW5lZCBkYXRhIGFuZCBPT0Igd3Jp
dGUgY2FuIHJlcG9ydAo+IHNwYXJlIGJ5dGVzIGFzIHdyaXR0ZW4gZXZlbiB0aG91Z2ggdGhleSB3
ZXJlIG9ubHkgc3RhZ2VkIGluIEJ1ZmZlclJBTS4KPiBXaXRoIHBpcGVsaW5lZCB3cml0ZXMgdGhl
IGNvdW50IGNhbiBpbmNsdWRlIHRoZSBuZXh0IHBhZ2UsIGZvciB3aGljaAo+IG5vIHByb2dyYW0g
Y29tbWFuZCB3YXMgaXNzdWVkLgo+IAo+IEFkdmFuY2UgdGhlIE9PQiBjb3VudCBhdCB0aGUgc2Ft
ZSBwb2ludCBhcyB0aGUgZGF0YSBjb3VudC4gSW4gdGhlCj4gcGlwZWxpbmVkIHBhdGgsIHVzZSB0
aGUgY291bnQgc2F2ZWQgYmVmb3JlIHN0YWdpbmcgdGhlIG5leHQgcGFnZS4KPiAKPiBbLi4uXQoK
QXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogb25lbmFuZDogcmVwb3J0
IE9PQiB3cml0ZSBwcm9ncmVzcyBhZnRlciBwcm9ncmFtbWluZwogICAgICBjb21taXQ6IDA1ODcw
ZGQ3NTQ0MDgyNGNhMWY4MTZlMTY3OGIyYWJlMzBjYjFmOTkKClBhdGNoZShzKSBzaG91bGQgYmUg
YXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQ
UiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2Fy
ZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
