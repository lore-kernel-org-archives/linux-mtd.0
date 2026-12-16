Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C06606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mnYtWsj4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdUnNrRa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9XTCVnp9zaaGx0Cjoki69CKqRxY1KJD5FOY91DQ7H0E=; b=mnYtWsj4xFLE2b7WcZdH/jeEyS
	M99CMiy09A+TQUPXfS1tJyn6BPC3Ox8+87i8R8USXOOQRH1KiB8IT9Pgn9GY8zUohx57CIYc860LI
	0anGe6Kz20EH+KkvYbbWJa9oqraxJO088156Fu6X95tJTUK+mLLqKTCb8+/mrVGJd+FySYMAFxLru
	YGXBEKk0+bV8KnAhN7UhV3Iug32okOr1rCX1R46PJ1rLTtCpE/H4HTYx4Tzp/RH3Rbp9+t0TQ5Xuw
	amLKqolFPG3fQ+WNrxHXlI/JFJ8IhZWEQlMSkp5cptNUPILo3fqXRdi3+daIO0heMymqntGFUgmKg
	J29OQvWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm4k-0000000DLqv-0v0s;
	Wed, 16 Dec 2026 10:17:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdm4i-0000000DLqY-4B0d
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:17:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4424F60EFE;
	Wed, 16 Dec 2026 10:17:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0B51F01562;
	Wed, 16 Dec 2026 10:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416252;
	bh=YSWUMlDPsA+/9+nDiTnW5kC62lh1nUrGcRIS9kQzIw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BdUnNrRarAbe8nJAddtbz95RK4sXxCmPwjEENAQq8d3AyH9EKcbuZGb91qBD6ciSZ
	 UUKVZIlUbY0p11HXtgHDq8LSil1tKs2QKzSieyUJXmiQiZWjKcju8geKGiXN3UJ/iS
	 Q/vjRzplTkQ0bvQhy7swR1oyB1gjyQsGA5dybUTtpJRPWPmvAWmHyM/3Gabh2hAva4
	 +R2x2GTj3w85c1+BDhKgcKIl05SHwlkb8ztkH28lpE48Wpaj2tU9scY619bOyXncfW
	 6r5t6DYHz39E6bBSrIbUW1p61j6Ai5wW/5xRtPeuK3d/4F3S8+Kzk57sQXaOePmb1B
	 xohB5qHiMxk6w==
Message-ID: <sashiko-outbox-272728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] mtd: rawnand: cadence: Size the bounce buffer
 correctly
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Niravkumar L Rabara" <niravkumarlaxmidas.rabara@altera.com>, "Piotr
 Sroka" <piotrs@cadence.com>, "Jacky Huang" <ychuang3@nuvoton.com>, "Shan-Chun
 Hung" <schung@nuvoton.com>, "Hui-Ping Chen" <hpchen0nvt@gmail.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Lee Jones" <lee@kernel.org>, linux-mtd@lists.infradead.org
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-3-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
 <20261216-perso-upstreaming-rawnand-fixes-v5-3-bf3743f7ce32@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:17:31 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogcmF3bmFuZDog
Y2FkZW5jZTogdW56ZXJvZWQga21hbGxvYygpL2tyZWFsbG9jKCkgYm91bmNlCiAgYnVmZmVyCi0g
W0xvd10gbXRkOiByYXduYW5kOiBjYWRlbmNlOiB1bmNoZWNrZWQgYm91bmNlIGJ1ZmZlciBsZW5n
dGggaW4KICBjYWRlbmNlX25hbmRfcmVhZF9idWYoKQotLQoKY29tbWl0IGU4Y2ZiY2ZmOTkyYWZl
ZTM3MmM3ZTg4NWFjYjkwZTNmYTIyNjY4YmUKQXV0aG9yOiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwu
cmF5bmFsQGJvb3RsaW4uY29tPgoKbXRkOiByYXduYW5kOiBjYWRlbmNlOiBTaXplIHRoZSBib3Vu
Y2UgYnVmZmVyIGNvcnJlY3RseQoKVGhpcyBjb21taXQgc2hyaW5rcyB0aGUgaW5pdGlhbCBib3Vu
Y2UgYnVmZmVyIGluIGNhZGVuY2VfbmFuZF9pbml0KCkgZnJvbQoxNmtpQiB0byAya2lCICsgNjRC
LCByZXNpemVzIGl0IHdpdGgga3JlYWxsb2MoKSBpbiBjYWRlbmNlX25hbmRfYXR0YWNoX2NoaXAo
KQpiZWZvcmUgQkJUIHNjYW5uaW5nLCBhbmQgZHJvcHMgdGhlIHBvc3QtaW5pdCBremFsbG9jKCkg
cmVhbGxvY2F0aW9uLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvY2FkZW5j
ZS1uYW5kLWNvbnRyb2xsZXIuYyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NhZGVuY2UtbmFuZC1j
b250cm9sbGVyLmMKPiBpbmRleCAzNDZkNDc3NWY2ZWY1Li40OWM1MDAxMTg4MTllIDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NhZGVuY2UtbmFuZC1jb250cm9sbGVyLmMKPiAr
KysgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9jYWRlbmNlLW5hbmQtY29udHJvbGxlci5jCgpbIC4u
LiBdCgo+IEBAIC0zMTM5LDcgKzMxNDgsMTIgQEAgc3RhdGljIGludCBjYWRlbmNlX25hbmRfaW5p
dChzdHJ1Y3QgY2Ruc19uYW5kX2N0cmwgKmNkbnNfY3RybCkKPiAgCWlmICghY2Ruc19jdHJsLT5j
ZG1hX2Rlc2MpCj4gIAkJcmV0dXJuIC1FTk9NRU07Cj4gIAo+IC0JY2Ruc19jdHJsLT5idWZfc2l6
ZSA9IFNaXzE2SzsKPiArCS8qCj4gKwkgKiBBbGxvY2F0ZSBhIHNjcmF0Y2ggYnVmZmVyIGZvciB0
aGUgaWRlbnRpZmljYXRpb24gcGhhc2Ugd2hpY2ggYWxyZWFkeQo+ICsJICogY292ZXJzIHRoZSB0
eXBpY2FsIGNhc2Ugb2YgYSAya2lCIHBhZ2VzIGNoaXAuIFRoaXMgYnVmZmVyIGNhbiAob25seSkK
PiArCSAqIGdyb3cgd2hlbiBjaGlwcyB3aXRoIGEgYmlnZ2VyIGdlb21ldHJ5IGFyZSBhdHRhY2hl
ZC4KPiArCSAqLwo+ICsJY2Ruc19jdHJsLT5idWZfc2l6ZSA9IFNaXzJLICsgU1pfNjQ7Cj4gIAlj
ZG5zX2N0cmwtPmJ1ZiA9IGttYWxsb2MoY2Ruc19jdHJsLT5idWZfc2l6ZSwgR0ZQX0tFUk5FTCk7
Cj4gIAlpZiAoIWNkbnNfY3RybC0+YnVmKSB7Cj4gIAkJcmV0ID0gLUVOT01FTTsKCltTZXZlcml0
eTogTG93XQpDYW4gc2hyaW5raW5nIGNkbnNfY3RybC0+YnVmIGhlcmUgd2lkZW4gYSBoZWFwIGJ1
ZmZlciBvdmVyZmxvdyBpbgpjYWRlbmNlX25hbmRfcmVhZF9idWYoKT8KCmNhZGVuY2VfbmFuZF9v
cF9wYXJzZXIgc3RpbGwgYWxsb3dzIERBVEFfSU4gYW5kIERBVEFfT1VUIHN1Yi1vcGVyYXRpb25z
IHVwIHRvCk1BWF9EQVRBX1NJWkUgKDY1NTMyIGJ5dGVzKSwgYW5kIGNhZGVuY2VfbmFuZF9yZWFk
X2J1ZigpIGFuZApjYWRlbmNlX25hbmRfd3JpdGVfYnVmKCkgbmV2ZXIgY2hlY2sgc2RtYV9zaXpl
IG9yIGxlbiBhZ2FpbnN0CmNkbnNfY3RybC0+YnVmX3NpemUgYmVmb3JlIERNQWluZyBpbnRvIGNk
bnNfY3RybC0+YnVmIGFuZCBjYWxsaW5nIG1lbWNweSgpLgoKRHVyaW5nIG5hbmRfc2Nhbl9pZGVu
dCgpLCBiZWZvcmUgY2FkZW5jZV9uYW5kX2F0dGFjaF9jaGlwKCkgZ3Jvd3MgdGhlIGJ1ZmZlciwK
bmFuZF9mbGFzaF9kZXRlY3RfZXh0X3BhcmFtX3BhZ2UoKSByZWFkcyBleHRfcGFyYW1fcGFnZV9s
ZW5ndGggKiAxNiBieXRlcyB2aWEKbmFuZF9jaGFuZ2VfcmVhZF9jb2x1bW5fb3AoKS4gIElmIGRp
cmVjdCBzbGF2ZSBETUEgZmFsbHMgYmFjayB0bwpjZG5zX2N0cmwtPmJ1ZiBmb3IgPiAyMTEyIGJ5
dGVzIChwcmV2aW91c2x5ID4gMTYzODQpLCBpdCBvdmVyZmxvd3MgdGhlIGJ1ZmZlci4KCkNoZWNr
aW5nIHNkbWFfc2l6ZSA8PSBjZG5zX2N0cmwtPmJ1Zl9zaXplIGluIHRoZSBib3VuY2UtYnVmZmVy
IGZhbGxiYWNrIHBhdGhzCihvciBjYXBwaW5nIHRoZSBwYXJzZXIncyBtYXggZGF0YSBsZW5ndGgp
IHdvdWxkIHByZXZlbnQgdGhpcy4KClsgLi4uIF0KCj4gQEAgLTMxOTcsMTMgKzMyMTEsNiBAQCBz
dGF0aWMgaW50IGNhZGVuY2VfbmFuZF9pbml0KHN0cnVjdCBjZG5zX25hbmRfY3RybCAqY2Ruc19j
dHJsKQo+ICAJCWdvdG8gdW5tYXBfZG1hX3Jlc291cmNlOwo+ICAJfQo+ICAKPiAtCWtmcmVlKGNk
bnNfY3RybC0+YnVmKTsKPiAtCWNkbnNfY3RybC0+YnVmID0ga3phbGxvYyhjZG5zX2N0cmwtPmJ1
Zl9zaXplLCBHRlBfS0VSTkVMKTsKPiAtCWlmICghY2Ruc19jdHJsLT5idWYpIHsKPiAtCQlyZXQg
PSAtRU5PTUVNOwo+IC0JCWdvdG8gdW5tYXBfZG1hX3Jlc291cmNlOwo+IC0JfQo+IC0KPiAgCXJl
dHVybiAwOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgZHJvcHBpbmcga3phbGxvYygpIGhlcmUg
bGVhdmUgdW5pbml0aWFsaXplZCBzbGFiIG1lbW9yeSBpbgpjZG5zX2N0cmwtPmJ1ZiB0aGF0IGNh
biBiZSBETUEnZCB0byBOQU5EIGZsYXNoPwoKV2l0aCBrbWFsbG9jKCkgaW4gY2FkZW5jZV9uYW5k
X2luaXQoKSBhbmQga3JlYWxsb2MoLi4uLCBHRlBfS0VSTkVMKSBpbgpjYWRlbmNlX25hbmRfYXR0
YWNoX2NoaXAoKSwgY2Ruc19jdHJsLT5idWYgaXMgbm8gbG9uZ2VyIHplcm8taW5pdGlhbGl6ZWQu
CldoZW4gY2FkZW5jZV9uYW5kX3dyaXRlX3BhZ2VfcmF3KCkgaGFzIGJvdGggYnVmIGFuZCBvb2Jf
cmVxdWlyZWQgc2V0LCBpdApza2lwcyBtZW1zZXQoKSBhbmQgRE1BcyB0aGUgZnVsbCB3cml0ZXNp
emUgKyBvb2JzaXplIGJ1ZmZlciB3aXRoIEVDQyBvZmYuCgpBbnkgdHJhaWxpbmcgdW51c2VkIE9P
QiBieXRlcyBhcmUgdGhlbiB3cml0dGVuIHRvIGZsYXNoIGFuZCB0cmlnZ2VyIEtNU0FOCkRNQV9U
T19ERVZJQ0UgY2hlY2tzLiAgU2ltaWxhcmx5LCBjYWRlbmNlX25hbmRfd3JpdGVfYnVmKCkgY29w
aWVzIG9ubHkgbGVuCmJ5dGVzIGludG8gY2Ruc19jdHJsLT5idWYgYmVmb3JlIHNlbmRpbmcgc2Rt
YV9zaXplIGJ5dGVzIHdoZW4gc2RtYV9zaXplID4gbGVuLApsZWFraW5nIHVuaW5pdGlhbGl6ZWQg
cGFkZGluZyBvdmVyIERNQSBvciBQSU8uCgpVc2luZyBremFsbG9jKCkgaW4gY2FkZW5jZV9uYW5k
X2luaXQoKSBhbmQgR0ZQX0tFUk5FTCB8IF9fR0ZQX1pFUk8gaW4Ka3JlYWxsb2MoKSB3b3VsZCBw
cmVzZXJ2ZSB0aGUgcHJldmlvdXMgemVyby1pbml0aWFsaXphdGlvbi4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTYtcGVyc28t
dXBzdHJlYW1pbmctcmF3bmFuZC1maXhlcy12NS0wLWJmMzc0M2Y3Y2UzMkBib290bGluLmNvbT9w
YXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
