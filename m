Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96DC606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 11:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g9/7n9Hf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWxfjnEM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yAQRyKJo43qoErFvXNeUaRYk7dSd1Tgz71+hBUTxIVs=; b=g9/7n9HfbwzqSd2SCwcW7WqnVl
	OA4DeFr/0dy/m8teakKxAFf7G2bHSR8RJmy0W4/TVC0o9+BlGxCe+EnnBsI+vLuppjLAZEepbU+n+
	ekNsPbIoVWpeKXbqIfBPUZ5uVxE7Y+hFWz953HTqTdlA647hBGg4Bvj1Tb74vpQoB0Asv3owfGZ/Q
	2IkBa6cw0slk1OOWP2qVpvzx2DZ+aY+JIKzu9vYDbIZYvivuKnt1fZ1FY8pNn+K59tM/J/n7RMagV
	dVSEgO0RzQ+iKp8xLBVaOwDdYkS5Z/COuo3T6hmT9On4p/G1E/rBgsDBl5tI4o/Zt2x/ZLBrkOOsO
	UmStI92g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbckX-0000000ErpY-2Uoj;
	Thu, 10 Dec 2026 11:55:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbckW-0000000Erp8-3ARu
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 11:55:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83FA96186F;
	Thu, 10 Dec 2026 11:55:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36FE01F0092B;
	Thu, 10 Dec 2026 11:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903747;
	bh=oNvde7E9lKKrA57J3Ox2H11a7vT21CJBNPtha6SqGJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWxfjnEMm8lsK8bRnscE8vhe38TCG1GIYjsPrZp7ic586plYipsNlwijF/7SgHNoq
	 UeYAFFyJ3B5NarhHMQ3W0mmlDfjGz5bWigSVt3atnUHTf/IpwgpafuIDjE3Ekwd3Ou
	 ydHURVIZHQduGtSW3sJq470FDbN9WfWS+g7bxRMrwuOqjHeNBwuxuTEae3z/GOVLYW
	 bF0W1zOngm4PTn3uPzluFjOSvnelOmk+uj0dNB0lF2ZTPxWqVtcXcDNYa3TWnz9UbR
	 iNtcerVGB2sF+McB79LeR+w7mrnajMtC1RU6FZkZCLovUJFFROewjaCw36ogt9jCIl
	 Tu+WPVY+cOTBg==
Message-ID: <sashiko-outbox-260957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] mtd: rawnand: cadence: Size the bounce buffer
 correctly
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Niravkumar L Rabara" <niravkumarlaxmidas.rabara@altera.com>, "Piotr
 Sroka" <piotrs@cadence.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261210-perso-upstreaming-rawnand-fixes-v4-3-242fb5974d29@bootlin.com>
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
 <20261210-perso-upstreaming-rawnand-fixes-v4-3-242fb5974d29@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:55:45 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBjYWRlbmNlOiB1
bnplcm9lZCBib3VuY2UgYnVmZmVyIGZyb20ga21hbGxvYygpIGFuZAogIGtyZWFsbG9jKCkKLS0K
CmNvbW1pdCA2ODZmMzI3ZTBhYTA4NTJkNmRhNjYwMWU3ZDczM2YwYTAxMmI0NDk4CkF1dGhvcjog
TWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4KCm10ZDogcmF3bmFuZDog
Y2FkZW5jZTogU2l6ZSB0aGUgYm91bmNlIGJ1ZmZlciBjb3JyZWN0bHkKClRoaXMgY29tbWl0IHJl
ZHVjZXMgdGhlIGluaXRpYWwgYm91bmNlIGJ1ZmZlciBhbGxvY2F0aW9uIGluCmNhZGVuY2VfbmFu
ZF9pbml0KCkgZnJvbSAxNmtpQiB0byAya2lCICsgNjRCIGFuZCByZXNpemVzIGl0IHZpYSBrcmVh
bGxvYygpCmluIGNhZGVuY2VfbmFuZF9hdHRhY2hfY2hpcCgpIGJlZm9yZSBCQlQgc2Nhbm5pbmcs
IHJlbW92aW5nIHRoZSBwb3N0LWluaXQKa3phbGxvYygpIHJlYWxsb2NhdGlvbi4KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NhZGVuY2UtbmFuZC1jb250cm9sbGVyLmMgYi9k
cml2ZXJzL210ZC9uYW5kL3Jhdy9jYWRlbmNlLW5hbmQtY29udHJvbGxlci5jCj4gaW5kZXggMzQ2
ZDQ3NzVmNmVmNS4uNDljNTAwMTE4ODE5ZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5k
L3Jhdy9jYWRlbmNlLW5hbmQtY29udHJvbGxlci5jCj4gKysrIGIvZHJpdmVycy9tdGQvbmFuZC9y
YXcvY2FkZW5jZS1uYW5kLWNvbnRyb2xsZXIuYwo+IEBAIC0yOTczLDggKzI5NzMsMTcgQEAgc3Rh
dGljIGludCBjYWRlbmNlX25hbmRfYXR0YWNoX2NoaXAoc3RydWN0IG5hbmRfY2hpcCAqY2hpcCkK
PiAgCWNoaXAtPmVjYy5yZWFkX29vYl9yYXcgPSBjYWRlbmNlX25hbmRfcmVhZF9vb2JfcmF3Owo+
ICAJY2hpcC0+ZWNjLndyaXRlX29vYl9yYXcgPSBjYWRlbmNlX25hbmRfd3JpdGVfb29iX3JhdzsK
PiAgCj4gLQlpZiAoKG10ZC0+d3JpdGVzaXplICsgbXRkLT5vb2JzaXplKSA+IGNkbnNfY3RybC0+
YnVmX3NpemUpCj4gKwlpZiAoKG10ZC0+d3JpdGVzaXplICsgbXRkLT5vb2JzaXplKSA+IGNkbnNf
Y3RybC0+YnVmX3NpemUpIHsKPiArCQl1OCAqYnVmOwo+ICsKPiArCQlidWYgPSBrcmVhbGxvYyhj
ZG5zX2N0cmwtPmJ1ZiwgbXRkLT53cml0ZXNpemUgKyBtdGQtPm9vYnNpemUsCj4gKwkJCSAgICAg
ICBHRlBfS0VSTkVMKTsKPiArCQlpZiAoIWJ1ZikKPiArCQkJcmV0dXJuIC1FTk9NRU07Cj4gKwo+
ICsJCWNkbnNfY3RybC0+YnVmID0gYnVmOwo+ICAJCWNkbnNfY3RybC0+YnVmX3NpemUgPSBtdGQt
PndyaXRlc2l6ZSArIG10ZC0+b29ic2l6ZTsKPiArCX0KPiAgCj4gIAkvKiBJcyAzMi1iaXQgRE1B
IHN1cHBvcnRlZD8gKi8KPiAgCXJldCA9IGRtYV9zZXRfbWFzayhjZG5zX2N0cmwtPmRldiwgRE1B
X0JJVF9NQVNLKDMyKSk7Cj4gQEAgLTMxMzksNyArMzE0OCwxMiBAQCBzdGF0aWMgaW50IGNhZGVu
Y2VfbmFuZF9pbml0KHN0cnVjdCBjZG5zX25hbmRfY3RybCAqY2Ruc19jdHJsKQo+ICAJaWYgKCFj
ZG5zX2N0cmwtPmNkbWFfZGVzYykKPiAgCQlyZXR1cm4gLUVOT01FTTsKPiAgCj4gLQljZG5zX2N0
cmwtPmJ1Zl9zaXplID0gU1pfMTZLOwo+ICsJLyoKPiArCSAqIEFsbG9jYXRlIGEgc2NyYXRjaCBi
dWZmZXIgZm9yIHRoZSBpZGVudGlmaWNhdGlvbiBwaGFzZSB3aGljaCBhbHJlYWR5Cj4gKwkgKiBj
b3ZlcnMgdGhlIHR5cGljYWwgY2FzZSBvZiBhIDJraUIgcGFnZXMgY2hpcC4gVGhpcyBidWZmZXIg
Y2FuIChvbmx5KQo+ICsJICogZ3JvdyB3aGVuIGNoaXBzIHdpdGggYSBiaWdnZXIgZ2VvbWV0cnkg
YXJlIGF0dGFjaGVkLgo+ICsJICovCj4gKwljZG5zX2N0cmwtPmJ1Zl9zaXplID0gU1pfMksgKyBT
Wl82NDsKPiAgCWNkbnNfY3RybC0+YnVmID0ga21hbGxvYyhjZG5zX2N0cmwtPmJ1Zl9zaXplLCBH
RlBfS0VSTkVMKTsKPiAgCWlmICghY2Ruc19jdHJsLT5idWYpIHsKPiAgCQlyZXQgPSAtRU5PTUVN
Owo+IEBAIC0zMTk3LDEzICszMjExLDYgQEAgc3RhdGljIGludCBjYWRlbmNlX25hbmRfaW5pdChz
dHJ1Y3QgY2Ruc19uYW5kX2N0cmwgKmNkbnNfY3RybCkKPiAgCQlnb3RvIHVubWFwX2RtYV9yZXNv
dXJjZTsKPiAgCX0KPiAgCj4gLQlrZnJlZShjZG5zX2N0cmwtPmJ1Zik7Cj4gLQljZG5zX2N0cmwt
PmJ1ZiA9IGt6YWxsb2MoY2Ruc19jdHJsLT5idWZfc2l6ZSwgR0ZQX0tFUk5FTCk7Cj4gLQlpZiAo
IWNkbnNfY3RybC0+YnVmKSB7Cj4gLQkJcmV0ID0gLUVOT01FTTsKPiAtCQlnb3RvIHVubWFwX2Rt
YV9yZXNvdXJjZTsKPiAtCX0KCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIHJlbW92aW5nIHRoaXMg
a3phbGxvYygpIGxlYXZlIHVuaW5pdGlhbGl6ZWQga2VybmVsIG1lbW9yeSBpbgpjZG5zX2N0cmwt
PmJ1Zj8KCldpdGggY2FkZW5jZV9uYW5kX2luaXQoKSB1c2luZyBrbWFsbG9jKCkgYW5kIGNhZGVu
Y2VfbmFuZF9hdHRhY2hfY2hpcCgpCmdyb3dpbmcgdGhlIGJ1ZmZlciB3aXRoIGtyZWFsbG9jKC4u
LiwgR0ZQX0tFUk5FTCksIGJ5dGVzIHRoYXQgYXJlIG5ldmVyCm92ZXJ3cml0dGVuIHJlbWFpbiB1
bmluaXRpYWxpemVkLgoKT24gYSByYXcgcGFnZStPT0Igd3JpdGUgaW4gY2FkZW5jZV9uYW5kX3dy
aXRlX3BhZ2VfcmF3KCksIG1lbXNldCgpIGlzCnNraXBwZWQgd2hlbiBib3RoIGJ1ZiBhbmQgb29i
X3JlcXVpcmVkIGFyZSBzZXQuICBTaW5jZSB0cmFpbGluZyBPT0IgYnl0ZXMKcGFzdCB3cml0ZXNp
emUgKyBlY2Nfc2l6ZSArIGF2YWlsX29vYl9zaXplICsgYmJtX2xlbiBhcmUgbmV2ZXIgcG9wdWxh
dGVkLApjYWRlbmNlX25hbmRfY2RtYV90cmFuc2ZlcigpIERNQXMgdW5pbml0aWFsaXplZCBzbGFi
IGJ5dGVzIHRvIE5BTkQgZmxhc2guCgpTd2l0Y2hpbmcgdGhlIGluaXRpYWwgYWxsb2NhdGlvbiB0
byBremFsbG9jKCkgYW5kIHBhc3NpbmcKR0ZQX0tFUk5FTCB8IF9fR0ZQX1pFUk8gdG8ga3JlYWxs
b2MoKSB3b3VsZCBwcmVzZXJ2ZSB6ZXJvLWluaXRpYWxpemF0aW9uLgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC1wZXJzby11
cHN0cmVhbWluZy1yYXduYW5kLWZpeGVzLXY0LTAtMjQyZmI1OTc0ZDI5QGJvb3RsaW4uY29tP3Bh
cnQ9MwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
