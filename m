Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99126606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 22:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MRWkgRwE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Zp79n6xt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Eip1tN3FObrlQVFALKwlsi1uuoMkr5H/DGGkcgqYOTc=; b=MRWkgRwEOjes0psXLyYw9C1Kxf
	JkEhdOf2G6OyWU/vHmPAORGqoCi+0jsoxxHV8zpbbCGntoJsl7VwFJcsOZG4TmDKmJYRL/5TydG37
	B4Fgk8Gj9m+NMhqZPmzZ+gpcXRtjcy8TrSYnSRlLFAS2yhlMvnhZ0cUmyVXPt6+ZRryZDNqKEHLnw
	y9OcN64IMSacusEiJALNtEmib8ZqaPm2jc8TDqs6ZPpJV8fx25xNFFw90kDSgjMuCQR7TIPMdT9u1
	zXWwcKsURNcV4tcl7UzzUfXfQTIlqRIgPAt5QBXFZTLyRTVe4Emj4qwMdztJHab3v+V7pyLa/4v92
	B9IYWfpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3Hx-0000000ATCa-07JU;
	Tue, 08 Dec 2026 22:03:57 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3Hr-0000000ATCE-311z
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 22:03:53 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 20D1F1A19CF;
	Tue,  8 Dec 2026 22:03:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DA15660259;
	Tue,  8 Dec 2026 22:03:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 053C611ED0139;
	Tue, 08 Dec 2026 23:03:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796767423; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ID5kmdfF+2UA2P/xi+urB1rrKN6+Mg+QB+r+cyxF/2c=;
	b=Zp79n6xtmeZ8thCft9nEEuZfHiUKrSs6Dt4jzTJH9McNAQ8mlMvx05LQnu4XK9lIr75Aek
	Ud7hAkZXBmx5Gj8w4nXSWQvAtk96IhU8QMCdX+ogh2OGVtgyvXRdQeteqEYNiK+/XbOSHm
	CrgqYYsxTc3CtRdk6mUNEM1Il5ikwSucqBijBX0rHUVzzT+NixiwDxf17qvMmMLqV4+UT7
	Y//JAHp1/aPM49ckfxJcLEkAuC99iaGX+aUYWOBgrEMtpfwwgl7s2iWgeS1fF6B16Rrc8o
	8pJRNQNBL+Scp8Uk9bLiiXuPDV7ZgvTKVjHCbYnUDzlaqu4+sLvGeN9vMj+vsQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH v3] mtd: serialize dynamic partition registration with
 removal
In-Reply-To: <20261129-submit-mtd-partition-publication-v1-v3-1-add0dd55fbc8@gmail.com>
	(James Hilliard's message of "Sun, 29 Nov 2026 10:22:54 -0700")
References: <20261129-submit-mtd-partition-publication-v1-v3-1-add0dd55fbc8@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:03:39 +0100
Message-ID: <875wx377lw.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_140352_087228_E20CE8FB 
X-CRM114-Status: GOOD (  24.26  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjkvMTEvMjAyNiBhdCAxMDoyMjo1NCAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gSWYgYSBmbGFzaCBkcml2ZXIgaXMgdW5ib3VuZCBk
dXJpbmcgQkxLUEdfQUREX1BBUlRJVElPTiwgcmVtb3ZhbCBjYW4KPiBmaW5kIGEgbmV3IHBhcnRp
dGlvbiBiZWZvcmUgaXRzIGRldmljZSBpcyByZWdpc3RlcmVkIG9yIHdoaWxlIHRoZSBpb2N0bAoK
SSBhbSBzbyB0aXJlZCBvZiB0aG9zZSBlbmRsZXNzIHN0dXBpZGx5IGZ1enplZCBzaXR1YXRpb25z
LgoKPiBpcyBjcmVhdGluZyBpdHMgc3lzZnMgZmlsZXMuIEFuIG9wZW4gbWFzdGVyIGNhbiBhbHNv
IGFjY2VwdCBhIG5ldwo+IHBhcnRpdGlvbiBhZnRlciB0ZWFyZG93bi4gV2l0aCBDT05GSUdfTVRE
X1BBUlRJVElPTkVEX01BU1RFUiwgdGhlIHNhbWUKPiByYWNlIGlzIHBvc3NpYmxlIGlmIHBhcnRp
dGlvbiBwYXJzaW5nIGZhaWxzIGFmdGVyIHRoZSBtYXN0ZXIgaXMgdmlzaWJsZS4KPgo+IEFsbG93
IGR5bmFtaWMgcGFydGl0aW9uIHVwZGF0ZXMgb25seSBhZnRlciByZWdpc3RyYXRpb24gc3VjY2Vl
ZHMuIFVzZQo+IHRoZSBtYXN0ZXIncyBpb2N0bCBtdXRleCB0byBmaW5pc2ggYW55IGFjdGl2ZSB1
cGRhdGUgYW5kIGNsb3NlIGFkbWlzc2lvbgo+IGJlZm9yZSB0ZWFyZG93biwgd2l0aG91dCBob2xk
aW5nIHRoZSBwYXJ0aXRpb24tbGlzdCBtdXRleCBhY3Jvc3MgdGhlCj4gYmFkLWJsb2NrIHNjYW4g
b3IgYWRkIG5vdGlmaWVycy4gQm90aCBuYXRpdmUgYW5kIGNvbXBhdCBCTEtQRyBhbHJlYWR5Cj4g
aG9sZCB0aGUgaW9jdGwgbXV0ZXg7IGRpcmVjdCBjYWxsZXJzIHRha2UgaXQgaW4gdGhlIGV4cG9y
dGVkIGhlbHBlcnMuCj4KCi4uLgoKPiAtLS0gYS9kcml2ZXJzL210ZC9tdGRjb3JlLmMKPiArKysg
Yi9kcml2ZXJzL210ZC9tdGRjb3JlLmMKPiBAQCAtNjkyLDcgKzY5Miw3IEBAIHN0YXRpYyB2b2lk
IG10ZF9jaGVja19vZl9ub2RlKHN0cnVjdCBtdGRfaW5mbyAqbXRkKQo+ICB9Cj4gIAo+ICAvKioK
PiAtICoJYWRkX210ZF9kZXZpY2UgLSByZWdpc3RlciBhbiBNVEQgZGV2aWNlCj4gKyAqCV9fYWRk
X210ZF9kZXZpY2UgLSByZWdpc3RlciBhbiBNVEQgZGV2aWNlCgpXZSBhbHJlYWR5IGhhdmUgYWRk
X210ZF9kZXZpY2UsIG10ZF9kZXZpY2VfYWRkIGFuZCB5ZXQgYW5vdGhlciB2ZXJzaW9uLApJIGRv
bid0IHRoaW5rIEkgY2FuIHN1cnZpdmUgYW5vdGhlciBzbyBiYWRseSBuYW1lZCBoZWxwZXIuIFBs
ZWFzZSBkb24ndAp1c2UgX18gYXMgYSBwcmVmaXguCiAKPiAgICoJQG10ZDogcG9pbnRlciB0byBu
ZXcgTVREIGRldmljZSBpbmZvIHN0cnVjdHVyZQo+ICAgKgo+ICAgKglBZGQgYSBkZXZpY2UgdG8g
dGhlIGxpc3Qgb2YgTVREIGRldmljZXMgcHJlc2VudCBpbiB0aGUgc3lzdGVtLCBhbmQKPiBAQCAt
NzAwLDcgKzcwMCw3IEBAIHN0YXRpYyB2b2lkIG10ZF9jaGVja19vZl9ub2RlKHN0cnVjdCBtdGRf
aW5mbyAqbXRkKQo+ICAgKgl6ZXJvIG9uIHN1Y2Nlc3Mgb3Igbm9uLXplcm8gb24gZmFpbHVyZS4K
PiAgICovCj4gIAo+IC1pbnQgYWRkX210ZF9kZXZpY2Uoc3RydWN0IG10ZF9pbmZvICptdGQpCj4g
K3N0YXRpYyBpbnQgX19hZGRfbXRkX2RldmljZShzdHJ1Y3QgbXRkX2luZm8gKm10ZCkKPiAgewo+
ICAJc3RydWN0IGRldmljZV9ub2RlICpucCA9IG10ZF9nZXRfb2Zfbm9kZShtdGQpOwo+ICAJc3Ry
dWN0IG10ZF9pbmZvICptYXN0ZXIgPSBtdGRfZ2V0X21hc3RlcihtdGQpOwo+IEBAIC04NjYsNyAr
ODY2LDcgQEAgaW50IGFkZF9tdGRfZGV2aWNlKHN0cnVjdCBtdGRfaW5mbyAqbXRkKQo+ICB9Cj4g
IAo+ICAvKioKPiAtICoJZGVsX210ZF9kZXZpY2UgLSB1bnJlZ2lzdGVyIGFuIE1URCBkZXZpY2UK
PiArICoJX19kZWxfbXRkX2RldmljZSAtIHVucmVnaXN0ZXIgYW4gTVREIGRldmljZQo+ICAgKglA
bXRkOiBwb2ludGVyIHRvIE1URCBkZXZpY2UgaW5mbyBzdHJ1Y3R1cmUKPiAgICoKPiAgICoJUmVt
b3ZlIGEgZGV2aWNlIGZyb20gdGhlIGxpc3Qgb2YgTVREIGRldmljZXMgcHJlc2VudCBpbiB0aGUg
c3lzdGVtLAo+IEBAIC04NzUsNyArODc1LDcgQEAgaW50IGFkZF9tdGRfZGV2aWNlKHN0cnVjdCBt
dGRfaW5mbyAqbXRkKQo+ICAgKglpZiB0aGUgcmVxdWVzdGVkIGRldmljZSBkb2VzIG5vdCBhcHBl
YXIgdG8gYmUgcHJlc2VudCBpbiB0aGUgbGlzdC4KPiAgICovCj4gIAo+IC1pbnQgZGVsX210ZF9k
ZXZpY2Uoc3RydWN0IG10ZF9pbmZvICptdGQpCj4gK3N0YXRpYyBpbnQgX19kZWxfbXRkX2Rldmlj
ZShzdHJ1Y3QgbXRkX2luZm8gKm10ZCkKPiAgewo+ICAJaW50IHJldDsKPiAgCXN0cnVjdCBtdGRf
bm90aWZpZXIgKm5vdDsKPiBAQCAtOTE0LDEwICs5MTQsNjQgQEAgc3RhdGljIHZvaWQgbXRkX3Nl
dF9kZXZfZGVmYXVsdHMoc3RydWN0IG10ZF9pbmZvICptdGQpCj4gIAl9IGVsc2Ugewo+ICAJCXBy
X2RlYnVnKCJtdGQgZGV2aWNlIHdvbid0IHNob3cgYSBkZXZpY2Ugc3ltbGluayBpbiBzeXNmc1xu
Iik7Cj4gIAl9Cj4gK30KPiArCj4gK3N0YXRpYyB2b2lkIG10ZF9zZXRfcGFydGl0aW9uX3VwZGF0
ZXMoc3RydWN0IG10ZF9pbmZvICptYXN0ZXIsIGJvb2wgYWxsb3dlZCkKPiArewo+ICsJZ3VhcmQo
bXV0ZXgpKCZtYXN0ZXItPm1hc3Rlci5jaHJkZXZfbG9jayk7Cj4gKwltYXN0ZXItPm1hc3Rlci5w
YXJ0aXRpb25fdXBkYXRlc19hbGxvd2VkID0gYWxsb3dlZDsKPiArfQo+ICsKPiArc3RhdGljIHZv
aWQgbXRkX2luaXRfcGFydGl0aW9uX3VwZGF0ZXMoc3RydWN0IG10ZF9pbmZvICptYXN0ZXIpCj4g
K3sKPiArCWlmICghbWFzdGVyLT5tYXN0ZXIucGFydGl0aW9uc19pbml0aWFsaXplZCkgewo+ICsJ
CUlOSVRfTElTVF9IRUFEKCZtYXN0ZXItPnBhcnRpdGlvbnMpOwo+ICsJCW11dGV4X2luaXQoJm1h
c3Rlci0+bWFzdGVyLnBhcnRpdGlvbnNfbG9jayk7Cj4gKwkJbXV0ZXhfaW5pdCgmbWFzdGVyLT5t
YXN0ZXIuY2hyZGV2X2xvY2spOwo+ICsJCW1hc3Rlci0+bWFzdGVyLnBhcnRpdGlvbnNfaW5pdGlh
bGl6ZWQgPSB0cnVlOwo+ICsJfQo+ICsJbXRkX3NldF9wYXJ0aXRpb25fdXBkYXRlcyhtYXN0ZXIs
IGZhbHNlKTsKPiArfQo+ICsKPiArLyogQSBkaXJlY3RseSByZWdpc3RlcmVkIG1hc3RlciBoYXMg
bm8gcGFydGl0aW9uIHBhcnNlciB0byB3YWl0IGZvci4gKi8KPiAraW50IGFkZF9tdGRfZGV2aWNl
KHN0cnVjdCBtdGRfaW5mbyAqbXRkKQo+ICt7Cj4gKwlpbnQgcmV0Owo+ICsKPiArCWlmIChtdGRf
aXNfcGFydGl0aW9uKG10ZCkpCj4gKwkJcmV0dXJuIF9fYWRkX210ZF9kZXZpY2UobXRkKTsKPiAr
CWlmIChkZXZpY2VfaXNfcmVnaXN0ZXJlZCgmbXRkLT5kZXYpKQo+ICsJCXJldHVybiAtRUVYSVNU
Owo+ICsKPiArCW10ZF9pbml0X3BhcnRpdGlvbl91cGRhdGVzKG10ZCk7Cj4gKwlyZXQgPSBfX2Fk
ZF9tdGRfZGV2aWNlKG10ZCk7Cj4gKwlpZiAoIXJldCkKPiArCQltdGRfc2V0X3BhcnRpdGlvbl91
cGRhdGVzKG10ZCwgdHJ1ZSk7Cj4gKwo+ICsJcmV0dXJuIHJldDsKPiArfQo+ICsKPiArc3RhdGlj
IGludCBtdGRfZGVsX21hc3RlcihzdHJ1Y3QgbXRkX2luZm8gKm1hc3RlcikKPiArewo+ICsJaW50
IHJldDsKPiArCj4gKwlyZXQgPSBkZWxfbXRkX3BhcnRpdGlvbnMobWFzdGVyKTsKPiArCWlmIChy
ZXQgfHwgIWRldmljZV9pc19yZWdpc3RlcmVkKCZtYXN0ZXItPmRldikpCj4gKwkJcmV0dXJuIHJl
dDsKPiArCj4gKwlyZXR1cm4gX19kZWxfbXRkX2RldmljZShtYXN0ZXIpOwo+ICt9CgpNYXliZSB5
b3UgY2FuIHNwbGl0IHRoaXMgaW50byBzbWFsbGVyIGNodW5rcyBiZWNhdXNlIGl0J3MgaGFyZCB0
bwpyZXZpZXcuIEkgcHJvYmFibHkgbWFrZXMgc2Vuc2UgbGlrZSB0aGF0LCBidXQgSSB3b3VsZCBs
aWtlIHRvIHNlcGFyYXRlCnRoZSBjb2RlIHJlZmFjdG9yaW5nIGZyb20gdGhlIGZpeGVzLiBGaW5l
IHRvIGhhdmUgdGhlIGZpeGVzIGluIGEgc2Vjb25kCm9yIHRoaXJkIHBhdGNoIG9ubHkuCgpUaGFu
a3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
