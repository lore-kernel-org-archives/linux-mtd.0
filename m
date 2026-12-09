Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665AD606A338
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 07:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4NiE0HqB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKup/hzh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LtLKFTXgI3U6upzfrz2kn+INBToy6u6hWpnmxK6m+ds=; b=4NiE0HqBd6/0F/Qej79ZUxN44T
	LEt/WNRFO6JALg262SKmlxeaItX5N5fsahDGuWwz3Ek+5/0hNbdcCqEjEyCVs+ItxzauAEd7PiBHR
	n5TsMciG8odY7gBTZjrqNbJnGoXKRlBNfxijV7GWDBOudTZDRUz7fmeNnqL7l4IykGOb3LMaIGQ4C
	gTGloWbgoOBj/lzA6Li/K+MxCETRSNEcyYOwJ/+dtN2K6d7m1AgaXiSnWQTskCkwnl2FVGmylEq4m
	zZTYgsB1bJG0sTu2+ogVVlYic/3imH5yzrY1eGkdQvWLmFgyJRgD3BBzVolub/wAzeTSR5XYnuIHx
	JyPihvVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC2l-0000000B4Ay-0cmE;
	Wed, 09 Dec 2026 07:24:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC2i-0000000B49o-0z78
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 07:24:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 03A2C438F7;
	Wed,  9 Dec 2026 07:24:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1BC81F00936;
	Wed,  9 Dec 2026 07:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801087;
	bh=1TQV2p8H4uiR+AdGZzb8u+diuQv1LqFuZgeiLa3HLWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKup/hzh3EF79QSLiGOmVwv/O6YEN37bERb8mqk7sWzHF4kkvKKcs8V8JBjevyxHQ
	 9QR4gR/pL359r9B+n5OgceFrivB5ku/zBxwm+Yogs5NqqGz52AHhxXLVnPrayX9ctc
	 WZEXGsb+w2MzV7stN8EnKAekEyo0dTBs0Wgm2Auj4ZtMGdZb2wohJrHUQ+d8q7jdEF
	 AKd2YV99TIwzle3xBJIbHjXHE9+LCzmJTRSVFmk4TsypCX4w1wv8nAgxtDI13yNzij
	 3ALaACyhItjri1/ZzKFAxrX7sTyOc12wN9g6mXgZlKuvHqqSk41spQYlg5OuYWllgb
	 a0isrOkm4shFg==
Message-ID: <sashiko-outbox-258233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] mtdchar: bound OOB reads to the data in
 intermediate chunks
To: "James Hilliard" <james.hilliard1@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>,
 =?utf-8?b?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-1-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
 <20261209-submit-mtdchar-page-chunking-v1-v5-1-bc0f54822071@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:24:47 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkY2hhcjogYWRqdXN0
X29vYl9sZW5ndGgoKSBpbiBtdGRjaGFyX3JlYWRfaW9jdGwoKSBieXBhc3NlcwogIE9PQiB2YWxp
ZGF0aW9uCi0tCgpjb21taXQgMTk1YzA1ZjdmYmE5MzA3ODVlZGMxMDRiMDMzNGY1MzMyMWRiYjk4
ZApBdXRob3I6IEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29tPgoKbXRk
Y2hhcjogYm91bmQgT09CIHJlYWRzIHRvIHRoZSBkYXRhIGluIGludGVybWVkaWF0ZSBjaHVua3MK
ClRoaXMgY29tbWl0IGNhbGxzIGFkanVzdF9vb2JfbGVuZ3RoKCkgb24gaW50ZXJtZWRpYXRlIGNo
dW5rcyBpbgptdGRjaGFyX3JlYWRfaW9jdGwoKSBzbyB0aGF0IGVhY2ggY2h1bmsncyBPT0IgcmVh
ZCBpcyBib3VuZGVkIHRvIHRoZQpwYWdlcyBjb3ZlcmVkIGJ5IGl0cyBkYXRhIHJlYWQuCgo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL210ZC9tdGRjaGFyLmMgYi9kcml2ZXJzL210ZC9tdGRjaGFyLmMK
PiBpbmRleCBjYmM3MTE0Njg2Yjk2Li5hZDhkNWNkYjc5ZTc5IDEwMDY0NAo+IC0tLSBhL2RyaXZl
cnMvbXRkL210ZGNoYXIuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL210ZGNoYXIuYwo+IEBAIC03NzAs
NiArNzcwLDkgQEAgbXRkY2hhcl9yZWFkX2lvY3RsKHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBzdHJ1
Y3QgbXRkX3JlYWRfcmVxIF9fdXNlciAqYXJncCkKPiAgCQlpZiAob3BzLmxlbiA9PSBtdGQtPmVy
YXNlc2l6ZSkKPiAgCQkJb3BzLmxlbiAtPSBtdGRfbW9kX2J5X3dzKHJlcS5zdGFydCArIG9wcy5s
ZW4sIG10ZCk7Cj4gIAo+ICsJCWlmIChvcHMubGVuIDwgcmVxLmxlbikKPiArCQkJYWRqdXN0X29v
Yl9sZW5ndGgobXRkLCByZXEuc3RhcnQsICZvcHMpOwo+ICsKPiAgCQlyZXQgPSBtdGRfcmVhZF9v
b2IobXRkLCAobG9mZl90KXJlcS5zdGFydCwgJm9wcyk7Cj4gIAo+ICAJCXJlcS5lY2Nfc3RhdHMu
dW5jb3JyZWN0YWJsZV9lcnJvcnMgKz0KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gYWRqdXN0X29v
Yl9sZW5ndGgoKSBoaWRlIGludmFsaWQgT09CIHJlcXVlc3RzIGZyb20gbXRkX2NoZWNrX29vYl9v
cHMoKQp1bnRpbCB0aGUgZmluYWwgY2h1bms/CgpXaGVuIG10ZF9vb2JhdmFpbCgpIGlzIDAgKGUu
Zy4sIE1URF9PUFNfQVVUT19PT0Igb24gdGVncmEtbmFuZCB3aGVuIEVDQwp1c2VzIHRoZSBmdWxs
IHNwYXJlIGFyZWEpLCBhZGp1c3Rfb29iX2xlbmd0aCgpIHNldHMgb3BzLm9vYmxlbiB0byAwIG9u
CmludGVybWVkaWF0ZSBjaHVua3MuCgpCZWNhdXNlIG10ZF9jaGVja19vb2Jfb3BzKCkgc2tpcHMg
aXRzIE9PQiBjaGVja3Mgd2hlbiBvcHMtPm9vYmxlbiBpcyAwLAplYXJsaWVyIGNodW5rcyBub3cg
cmVhZCBmbGFzaCwgY29weSBkYXRhIHRvIHVzcl9kYXRhLCBhbmQgdXBkYXRlIHJlcQppbnN0ZWFk
IG9mIGZhaWxpbmcgdXBmcm9udCB3aXRoIC1FSU5WQUwuCgpUaGUgc2FtZSByZWdyZXNzaW9uIG9j
Y3VycyB3aGVuIHJlcS5vb2JsZW4gZXhjZWVkcyB0aGUgcmVtYWluaW5nIHBhcnRpdGlvbgpPT0Ig
Y2FwYWNpdHk6IGNsYW1waW5nIG9wcy5vb2JsZW4gdG8gZWFjaCBpbnRlcm1lZGlhdGUgY2h1bmsn
cyBwYWdlcyBsZXRzCmVhcmxpZXIgY2h1bmtzIHBhc3MgbXRkX2NoZWNrX29vYl9vcHMoKSBhbmQg
Y29weSBwYXJ0aWFsIGRhdGEgYW5kIE9PQiB0bwp1c2Vyc3BhY2UgYmVmb3JlIHRoZSBsYXN0IGNo
dW5rIGZhaWxzIHdpdGggLUVJTlZBTC4KClZhbGlkYXRpbmcgcmVxLm9vYmxlbiBhZ2FpbnN0IG10
ZF9vb2JhdmFpbCgpIGFuZCB0aGUgcmVtYWluaW5nIGRldmljZSBPT0IKY2FwYWNpdHkgYmVmb3Jl
IHRoZSBsb29wIHdvdWxkIHByZXNlcnZlIHVwZnJvbnQgLUVJTlZBTCByZWplY3Rpb24gZm9yIGJv
dGgKY2FzZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzIwMjYxMjA5LXN1Ym1pdC1tdGRjaGFyLXBhZ2UtY2h1bmtpbmctdjEtdjUtMC1i
YzBmNTQ4MjIwNzFAZ21haWwuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
