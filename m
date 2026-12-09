Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25527606A338
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CVUg+lD2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=K07dOCDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UEmWBZ1jsS2+NugBhC5dLEukJhDNxoq5aUSvIfnK6WA=; b=CVUg+lD2YKF9Mrx2WyZ41trb72
	obJD7MIMu+arbjIyVFkv3g2KcYpEyqZugf+hMS8qKFGJr0JYt1V+XHizCB6zAEW9EZFidZFADPJ/o
	KxacM6DLrCfZADxGyoXhhJgWhevNfiZ1WvGxtgj1oxLeZ1nUHyPVjHPmLQ/BQ1tFWXS5L4f6rOnso
	rZh6cwrqz0AjurJ+nRgoO492Jl8MfE7mrpW4WNKEM9Cjwq+IgJGO5/8bwNOruHcXRgoEGQRFCYoxF
	rk9PJ9SyoFq+CdC0orPKqfgneMMX4V2+bGUQdOvrCQR4VSPh84Ce+slGhhe5qy2pimhx2+0KGaDhJ
	runc2BYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFB-0000000Behw-3eb5;
	Wed, 09 Dec 2026 10:49:53 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFF7-0000000Bee4-0Jl1
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:49:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8D31DC08CA0
	for <linux-mtd@lists.infradead.org>; Wed,  9 Dec 2026 10:50:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 844B1601DE;
	Wed,  9 Dec 2026 10:49:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F25EF11ED0A2D;
	Wed, 09 Dec 2026 11:49:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813387; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BwPPQWX/bNGNmoautdEiMuhY8xU1jPDV/HVAjUPArYE=;
	b=K07dOCDW2YaUpylOciW1wsgNIkau877POLCJaqdZBNcqO0dDF3MmfZ8l9VZgwaNQJk5pqh
	XyOc7o9PGwdkE7yhHWuPnpaG/ejVfotzL6MgNoXp/eYlMzRdrgBTelnsdhLJrlQx8NFK9G
	V2MPpJbisYBUqbS8IBaJBvXrPq6mfltnjGOscjA4ns0/Ncqfwi5LB9eD0sbuHug/Biv9WS
	Q7ouTf/g538LqP4J/uVbrWW0VLHgUfCjd2YVUx7zyNhiS5Fsd6aPcWxAr/0fUZqpWKWmOL
	bKLigWnKMh5k7gH0lVEBGWdQAwSffzGtgl9aiIm6o5h7rgCPe87BUuZEKr6F4A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-mtd-master-open-reference-v1-v3-1-8db0cbd1fe62@gmail.com>
References: <20261204-submit-mtd-master-open-reference-v1-v3-1-8db0cbd1fe62@gmail.com>
Subject: Re: [PATCH v3] mtd: take a reference when opening an unpartitioned
 master
Message-Id: <179681338584.2394714.5352054143718181028.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024949_262009_E9CE7791 
X-CRM114-Status: GOOD (  12.18  )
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

T24gRnJpLCAwNCBEZWMgMjAyNiAxNToyOTozNiAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gV2l0aCBDT05GSUdfTVREX1BBUlRJVElPTkVEX01BU1RFUiBkaXNhYmxlZCwgYSBmbGFzaCBk
ZXZpY2Ugd2l0aCBubwo+IHBhcnRpdGlvbnMgc3RpbGwgZ2V0cyBhIC9kZXYvbXRkWCBub2RlLiBP
cGVuaW5nIHRoYXQgbm9kZSBkb2VzIG5vdCB0YWtlCj4gYSByZWZlcmVuY2Ugb24gdGhlIG1hc3Rl
ciBNVEQuIElmIHRoZSBkcml2ZXIgdW5yZWdpc3RlcnMgdGhlIGZsYXNoCj4gYmVmb3JlIHRoZSBm
aWxlIGlzIGNsb3NlZCwgdGhlIGNvcmUgY2FuIHVucmVnaXN0ZXIgdGhlIE1URCBkZXZpY2UgYW5k
Cj4gaXRzIE5WTUVNIHByb3ZpZGVyIHdoaWxlIHRoZSBmaWxlIGlzIHN0aWxsIG9wZW4uCj4gCj4g
VGFrZSBhIG1hc3RlciByZWZlcmVuY2UgZm9yIGEgaGFuZGxlIG9uIHRoZSBtYXN0ZXIgYW5kIGRy
b3AgaXQgd2hlbiB0aGUKPiBoYW5kbGUgaXMgcmVsZWFzZWQuIEEgaGFuZGxlIG9uIGEgcGFydGl0
aW9uIHN0aWxsIHRha2VzIGEgbWFzdGVyCj4gcmVmZXJlbmNlIG9ubHkgd2hlbiBDT05GSUdfTVRE
X1BBUlRJVElPTkVEX01BU1RFUiBpcyBlbmFibGVkLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG10
ZC9uZXh0LCB0aGFua3MhCgpbMS8xXSBtdGQ6IHRha2UgYSByZWZlcmVuY2Ugd2hlbiBvcGVuaW5n
IGFuIHVucGFydGl0aW9uZWQgbWFzdGVyCiAgICAgIGNvbW1pdDogZDRkNmJlNDBlZGM4MzUyMDc5
ZjVjN2ZjY2QzOTFkNzVmY2I5ZjgwYQoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24g
bXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0
aGF0IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
