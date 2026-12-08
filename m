Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09727606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 11:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCcincxC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9FhLAfOUPP1hNmCnYxO0j821QZOAk62BB4Y0vJYjPGA=; b=VCcincxCoCbyD79KnDZ7/72biY
	6AcWFnEcxTesTFtNm3Ndoi/cTOAh2loZEFR19oH3uPhDODaSSToKJhOeAAv6/6mhB4HHFmSSdUaez
	3v9zXyYCtFp6Y5A4noedfiOJnyIBcOB4R/AcdCKOv3i8WXyg6A73aSMftGBMUkuaW8AycaBX9t9CD
	qcxlRGJcNsAoZeZO7mWw0+u/FTb0lio1AJUgcry/SemPY5GlEYza6NXAWxVZIlt4KMKdHgx12F7ii
	f31gCOj1TfzG5+Odx//lnU2cXa81aHwJ3X53I8ioaEFNU2uijow4afhgVu881KM/rkbFlaZdp1PAe
	4qcViLcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatVv-00000008s6L-1MoZ;
	Tue, 08 Dec 2026 11:37:43 +0000
Received: from aposti.net ([185.119.170.32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatVt-00000008s5w-3KY0
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 11:37:43 +0000
Message-ID: <8c674ab2a100d25c063f4238bd8b46fe17cd51f9.camel@crapouillou.net>
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
From: Paul Cercueil <paul@crapouillou.net>
To: Miquel Raynal <miquel.raynal@bootlin.com>, sashiko-bot@kernel.org
Cc: Lee Jones <lee@kernel.org>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Richard Weinberger
	 <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
	linux-mtd@lists.infradead.org, sashiko-reviews@lists.linux.dev
Date: Tue, 08 Dec 2026 12:37:35 +0100
In-Reply-To: <874ico83w4.fsf@bootlin.com>
References: <20261207133948.3527519-1-lee@kernel.org>
		<20261207133948.3527519-2-lee@kernel.org>
		<sashiko-outbox-254194@kernel.org> <874ico83w4.fsf@bootlin.com>
Autocrypt: addr=paul@crapouillou.net; prefer-encrypt=mutual;
 keydata=mQENBF0KhcEBCADkfmrzdTOp/gFOMQX0QwKE2WgeCJiHPWkpEuPH81/HB2dpjPZNW03ZM
 LQfECbbaEkdbN4YnPfXgcc1uBe5mwOAPV1MBlaZcEt4M67iYQwSNrP7maPS3IaQJ18ES8JJ5Uf5Uz
 FZaUawgH+oipYGW+v31cX6L3k+dGsPRM0Pyo0sQt52fsopNPZ9iag0iY7dGNuKenaEqkYNjwEgTtN
 z8dt6s3hMpHIKZFL3OhAGi88wF/21isv0zkF4J0wlf9gYUTEEY3Eulx80PTVqGIcHZzfavlWIdzhe
 +rxHTDGVwseR2Y1WjgFGQ2F+vXetAB8NEeygXee+i9nY5qt9c07m8mzjABEBAAG0JFBhdWwgQ2VyY
 3VlaWwgPHBhdWxAY3JhcG91aWxsb3UubmV0PokBTgQTAQoAOBYhBNdHYd8OeCBwpMuVxnPua9InSr
 1BBQJdCoXBAhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEHPua9InSr1BgvIH/0kLyrI3V0f
 33a6D3BJwc1grbygPVYGuC5l5eMnAI+rDmLR19E2yvibRpgUc87NmPEQPpbbtAZt8On/2WZoE5OIP
 dlId/AHNpdgAtGXo0ZX4LGeVPjxjdkbrKVHxbcdcnY+zzaFglpbVSvp76pxqgVg8PgxkAAeeJV+ET
 4t0823Gz2HzCL/6JZhvKAEtHVulOWoBh368SYdolp1TSfORWmHzvQiCCCA+j0cMkYVGzIQzEQhX7U
 rf9N/nhU5/SGLFEi9DcBfXoGzhyQyLXflhJtKm3XGB1K/pPulbKaPcKAl6rIDWPuFpHkSbmZ9r4KF
 lBwgAhlGy6nqP7O3u7q23hRU=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_033742_034941_151B88DD 
X-CRM114-Status: GOOD (  18.98  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlxdcOobCwKCkxlIG1hcmRpIDA4IGTDqWNlbWJyZSAyMDI2IMOgIDExOjI2ICswMTAwLCBN
aXF1ZWwgUmF5bmFsIGEgw6ljcml0wqA6Cj4gT24gMDcvMTIvMjAyNiBhdCAxNDowMzoyNyBHTVQs
IHNhc2hpa28tYm90QGtlcm5lbC5vcmfCoHdyb3RlOgo+IAo+ID4gVGhhbmsgeW91IGZvciB5b3Vy
IGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgbm8gbmV3Cj4gPiBpc3N1ZXMK
PiA+IGluIHRoaXMgcGF0Y2gsIGJ1dCBub3RpY2VkIDEgcmVsYXRlZCBwcmUtZXhpc3RpbmcgaXNz
dWUgaXQgZG9lcyBub3QKPiA+IGludHJvZHVjZToKPiA+IC0gW0hpZ2hdIG10ZDogcmF3bmFuZDog
aW5nZW5pYzogano0NzI1Yl9jb3JyZWN0KCkgcmV0dXJucyAwIGluc3RlYWQKPiA+IG9mCj4gPiDC
oCBiaXRmbGlwIGNvdW50IFsxXQo+ID4gLS0KPiA+IAo+ID4gY29tbWl0IGY1NjI4Y2VhMjY0ODAx
MTE5MzI2OTc0NTlhMGI2NWE5ODQ1NmVjOWEKPiA+IEF1dGhvcjogTGVlIEpvbmVzIDxsZWVAa2Vy
bmVsLm9yZz4KPiA+IAo+ID4gbXRkOiByYXduYW5kOiBpbmdlbmljOiBGaXggQkNIX0JIRVJSbiBy
ZWdpc3RlciBvZmZzZXQgaW4KPiA+IGp6NDcyNWJfY29ycmVjdCgpCj4gPiAKPiA+IFRoaXMgY29t
bWl0IGZpeGVzIHRoZSBCQ0hfQkhFUlJuIHJlZ2lzdGVyIG9mZnNldCBjYWxjdWxhdGlvbiBpbgo+
ID4gano0NzI1Yl9jb3JyZWN0KCkgc28gdGhhdCBldmVuIGl0ZXJhdGlvbnMgYWR2YW5jZSBieSA0
IGJ5dGVzIHBlcgo+ID4gcmVnaXN0ZXIKPiA+IHBhaXIgaW5zdGVhZCBvZiA4Lgo+ID4gCj4gPiA+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9pbmdlbmljL2p6NDcyNWJfYmNoLmMK
PiA+ID4gYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9pbmdlbmljL2p6NDcyNWJfYmNoLmMKPiA+ID4g
aW5kZXggZjJlMDQ4ZWZlOTFjOC4uN2UwZTRjOWM0M2IwNCAxMDA2NDQKPiA+ID4gLS0tIGEvZHJp
dmVycy9tdGQvbmFuZC9yYXcvaW5nZW5pYy9qejQ3MjViX2JjaC5jCj4gPiA+ICsrKyBiL2RyaXZl
cnMvbXRkL25hbmQvcmF3L2luZ2VuaWMvano0NzI1Yl9iY2guYwo+ID4gPiBAQCAtMjU1LDcgKzI1
NSw3IEBAIHN0YXRpYyBpbnQgano0NzI1Yl9jb3JyZWN0KHN0cnVjdCBpbmdlbmljX2VjYwo+ID4g
PiAqYmNoLAo+ID4gPiDCoAkJaWYgKGkgJiAxKSB7Cj4gPiA+IMKgCQkJYml0ID0gKHJlZyAmIEJD
SF9CSEVSUl9JTkRFWDFfTUFTSykgPj4KPiA+ID4gQkNIX0JIRVJSX0lOREVYMV9TSElGVDsKPiA+
ID4gwqAJCX0gZWxzZSB7Cj4gPiA+IC0JCQlyZWcgPSByZWFkbChiY2gtPmJhc2UgKyBCQ0hfQkhF
UlIwICsgKGkKPiA+ID4gKiA0KSk7Cj4gPiA+ICsJCQlyZWcgPSByZWFkbChiY2gtPmJhc2UgKyBC
Q0hfQkhFUlIwICsgKGkKPiA+ID4gLyAyKSAqIDQpOwo+ID4gPiDCoAkJCWJpdCA9IChyZWcgJiBC
Q0hfQkhFUlJfSU5ERVgwX01BU0spID4+Cj4gPiA+IEJDSF9CSEVSUl9JTkRFWDBfU0hJRlQ7Cj4g
PiA+IMKgCQl9Cj4gPiAKPiA+IFtTZXZlcml0eTogSGlnaF0KPiA+IFRoaXMgcHJvYmxlbSB3YXNu
J3QgaW50cm9kdWNlZCBieSB0aGlzIHBhdGNoLCBidXQgZG9lcwo+ID4gano0NzI1Yl9jb3JyZWN0
KCkKPiA+IFsxXSByZXR1cm4gMCBpbnN0ZWFkIG9mIHRoZSBudW1iZXIgb2YgY29ycmVjdGVkIGJp
dGZsaXBzPwo+ID4gCj4gPiBBZnRlciB0aGUgY29ycmVjdGlvbiBsb29wLCBqejQ3MjViX2NvcnJl
Y3QoKSByZXR1cm5zIHJldCwgd2hpY2gKPiA+IHN0YXlzIDAKPiA+IGZyb20gano0NzI1Yl9iY2hf
d2FpdF9jb21wbGV0ZSgpIGluc3RlYWQgb2YgYmVpbmcgc2V0IHRvIGVycm9ycy4KPiAKPiBEb2Vz
IHRoaXMgbWVhbiBwYXRjaCAyIHNob3VsZCBiZSBmaW5lIHR1bmVkPyBJJ20gbm90IHN1cmUuCgpJ
IHRoaW5rIGl0J3MganVzdCBhIGNhc2Ugb2YgU2FzaGlrbyBjb21wbGFpbmluZyBhYm91dCBzb21l
dGhpbmcgaW4KcGF0Y2ggMSB0aGF0J3MgdGhlbiBhZHJlc3NlZCBpbiBwYXRjaCAyLgoKQ2hlZXJz
LAotUGF1bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
