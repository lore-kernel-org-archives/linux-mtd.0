Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147F1606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 23:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o8OYQFk/;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDiulYb6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aNwyfxZZCn1n8/r77Hf7yAbP0jV/l8636ve6T+Fi3Yw=; b=o8OYQFk/EizkGddM8x/J/QH1+v
	e+MmtA/wnyVyJwfKKQJzO+cEC79F8yEQR9595D48lpZ7zHMHqONsB8CBVaGuouIf7iysaHM4TgMAi
	YRX/VDzWJ0KL6DedwtOIpB2CDXaGozZ8wZQ7YvxgfpbWwf3rpwWmOE8jYbUKPkkqKy8cb0eMyijJQ
	6tg8lYBvsACE4RnhO+88a7VAN25SbN9I8EyBeDJrpJJra1AZgKdF8V+y4H0vwWXi7ulPZQwoLvU7n
	7DQDpOpU9ufDb+Q7dIxqg3fGvyrcr3ebN9S8ygu5/QZF+fPk1h4Jl+JwVvDMpDXjnswQBYKKwzxYS
	Ooy0vZKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZccf-00000001k8u-3l8b;
	Fri, 04 Dec 2026 23:23:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZccX-00000001k7a-3FEO
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 23:23:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3560740C31;
	Fri,  4 Dec 2026 23:23:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30021F00936;
	Fri,  4 Dec 2026 23:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426597;
	bh=p1tnl4E6lIKeNFdKLzEodZIdRBZpuXIZ7YsNXzpLAGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDiulYb6u8dI+ITmMQi6j4DAnOXh3YjwNChWMJMPMIbWu5sjP8OfQ7FK3IvvkYJHI
	 c1jYUly5T5V/9VUvKShbnzTi2xPizv1VNutcd5YieiltfHbWtVw8XFsnrmot6ZfFYy
	 odnyvGEs9Fo9Ogt1oBCJbRZdxOHcbqTzcT4l/hK3U9czH5JKNGByyzOcZX+VRlLzZi
	 pcMRg31QHDy3EArkXCvmni9UN1ZntfMgbYVGQsGKO2QDm6WzW9uj5QRUpMXmmZ7UFL
	 FFinNymAwUYeQ9b2HWNikYpl77b+KNSva1/lsVsm6cFwQoDN3JWg9Kd7aMsilWxRjx
	 a6CosBOn0Zbaw==
Message-ID: <sashiko-outbox-250799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] mtdchar: bound OOB reads to the data in
 intermediate chunks
To: "James Hilliard" <james.hilliard1@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>,
 =?utf-8?b?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261204-submit-mtdchar-page-chunking-v1-v3-2-2f36958a6e8d@gmail.com>
References: <20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com>
 <20261204-submit-mtdchar-page-chunking-v1-v3-2-2f36958a6e8d@gmail.com>
Date: Fri, 04 Dec 2026 23:23:16 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkY2hhcjogbXRkY2hh
cl9yZWFkX2lvY3RsKCkgY2xhbXBzIG9wcy5vb2JsZW4gYmVmb3JlIGJvdW5kcwogIHZhbGlkYXRp
b24KLS0KCmNvbW1pdCBhMWU3NTY4YTY4MzJkYWRiYjljZGMyOGIxMWY0MzQyM2Y1NWUwYmJiCkF1
dGhvcjogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+CgptdGRjaGFy
OiBib3VuZCBPT0IgcmVhZHMgdG8gdGhlIGRhdGEgaW4gaW50ZXJtZWRpYXRlIGNodW5rcwoKVGhp
cyBjb21taXQgY2FsbHMgYWRqdXN0X29vYl9sZW5ndGgoKSBvbiBpbnRlcm1lZGlhdGUgY2h1bmtz
IGluCm10ZGNoYXJfcmVhZF9pb2N0bCgpIHRvIGxpbWl0IG9wcy5vb2JsZW4gdG8gdGhlIHBhZ2Vz
IGNvdmVyZWQgYnkgZWFjaApjaHVuaydzIGRhdGEgcmVhZCwgbWF0Y2hpbmcgTUVNV1JJVEUgYW5k
IGF2b2lkaW5nIGR1cGxpY2F0ZSBPT0IgcmVhZHMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210
ZC9tdGRjaGFyLmMgYi9kcml2ZXJzL210ZC9tdGRjaGFyLmMKPiBpbmRleCA4N2ZmMDcxYWZjOTc0
Li4yNWM1OWNjN2YwOTc0IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL210ZGNoYXIuYwo+ICsr
KyBiL2RyaXZlcnMvbXRkL210ZGNoYXIuYwo+IEBAIC03NjksNiArNzY5LDkgQEAgbXRkY2hhcl9y
ZWFkX2lvY3RsKHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBzdHJ1Y3QgbXRkX3JlYWRfcmVxIF9fdXNl
ciAqYXJncCkKPiAgCQlpZiAob3BzLmxlbiA9PSBtdGQtPmVyYXNlc2l6ZSkKPiAgCQkJb3BzLmxl
biAtPSBtdGRfbW9kX2J5X3dzKHJlcS5zdGFydCArIG9wcy5sZW4sIG10ZCk7Cj4gIAo+ICsJCWlm
IChvcHMubGVuIDwgcmVxLmxlbikKPiArCQkJYWRqdXN0X29vYl9sZW5ndGgobXRkLCByZXEuc3Rh
cnQsICZvcHMpOwo+ICsKPiAgCQlyZXQgPSBtdGRfcmVhZF9vb2IobXRkLCAobG9mZl90KXJlcS5z
dGFydCwgJm9wcyk7Cj4gIAo+ICAJCXJlcS5lY2Nfc3RhdHMudW5jb3JyZWN0YWJsZV9lcnJvcnMg
Kz0KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gY2xhbXBpbmcgb3BzLm9vYmxlbiBoZXJlIGhpZGUg
YW4gb3V0LW9mLWJvdW5kcyByZXEub29ibGVuIGZyb20KbXRkX2NoZWNrX29vYl9vcHMoKSBkdXJp
bmcgaW50ZXJtZWRpYXRlIGl0ZXJhdGlvbnM/CgptdGRjaGFyX3JlYWRfaW9jdGwoKSBvbmx5IGNo
ZWNrcyByZXEuc3RhcnQgKyByZXEubGVuIGFnYWluc3QgbXRkLT5zaXplCnVwZnJvbnQgYW5kIHJl
bGllcyBvbiBtdGRfY2hlY2tfb29iX29wcygpIHRvIHJlamVjdCBvcHMub29ibGVuID4gbWF4b29i
bGVuLgpGb3IgYSBtdWx0aS1lcmFzZWJsb2NrIHJlYWQgbmVhciB0aGUgZW5kIG9mIGEgcGFydGl0
aW9uIHdoZXJlIG1heG9vYmxlbiBpcwpiZWxvdyBtaW4ocmVxLm9vYmxlbiwgbXRkLT5lcmFzZXNp
emUpLCBjbGFtcGluZyBvcHMub29ibGVuIGxldHMgaXQgcGFzcy4KCkJlZm9yZSB0aGlzIHBhdGNo
LCB0aGUgZmlyc3QgbXRkX3JlYWRfb29iKCkgY2FsbCByZXR1cm5lZCAtRUlOVkFMCmltbWVkaWF0
ZWx5IHdpdGggbm8gc2lkZSBlZmZlY3RzLiAgV2l0aCB0aGlzIGNoYW5nZSwgdGhlIGxvb3AgcmVh
ZHMgdGhlCmludGVybWVkaWF0ZSBlcmFzZWJsb2NrcywgY29waWVzIHBhcnRpYWwgZGF0YSBhbmQg
T09CIHRvIHVzZXJzcGFjZSwgYW5kCnVwZGF0ZXMgcmVxLnN0YXJ0LCByZXEubGVuLCByZXEub29i
bGVuLCBhbmQgcmVxLmVjY19zdGF0cyBiZWZvcmUgZmFpbGluZy4KClZhbGlkYXRpbmcgcmVxLm9v
YmxlbiBhZ2FpbnN0IHRoZSByZW1haW5pbmcgZGV2aWNlIE9PQiBjYXBhY2l0eSBiZWZvcmUKZW50
ZXJpbmcgdGhlIGxvb3Agd291bGQgcHJlc2VydmUgaW1tZWRpYXRlIC1FSU5WQUwgcmVqZWN0aW9u
LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIwNC1zdWJtaXQtbXRkY2hhci1wYWdlLWNodW5raW5nLXYxLXYzLTAtMmYzNjk1OGE2
ZThkQGdtYWlsLmNvbT9wYXJ0PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
