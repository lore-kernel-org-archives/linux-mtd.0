Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DF4606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 09:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CIZbZMya;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jThKCuAs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BC2W64xsum3pbnCbD21ddKTXaBxzoAVboZSEmhtRo/8=; b=CIZbZMyaoPTtPBx53L7X6IG322
	R51pbI+R1PAQaASuj6ulHVDjQ3iD+KwUSdpVUHawV+BirUlk+QbF9tuae9cQRObILwBl7fQhD/rpb
	EnFRy2U6d3BkJ2brOBWDgMC2cv1HrtqvD4+E0l4LNBtbxeeUxqOYPcGsNrqAuYZpxlh7oEvsV5EZF
	x4R4G47ArSUUIUQrQhR/j0qiK5n2VXMVkAOodugnmoCi9HdLznFTXJbMZGZg8G3LdOUrvM+a4Lzch
	2WhXy4ixeG1wyHqay9UVFkjt88ld8e3UTw888E7K45f4ErdvCymX6OP7FwuJpnSBkZ+HaFf6rwl+D
	iPuS0P5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl8e-0000000D6U8-3ENw;
	Wed, 16 Dec 2026 09:17:32 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdl8c-0000000D6Sk-1IzK
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 09:17:31 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3AC294E419E0;
	Wed, 16 Dec 2026 09:17:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1049860887;
	Wed, 16 Dec 2026 09:17:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 457E0103C1ED1;
	Wed, 16 Dec 2026 10:17:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797412647; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ee0VoMY3T3T+nryh0427Ngd8Yzon8mdgNCueDajBQ6s=;
	b=jThKCuAsgK8L2T0LUeKcEjUs220QZdd+A9IZP5XhiJAvCyVy6/+J2XKrhkeezI7MrHFOrb
	Mkw+b+zcY2uEoQX953cTtI4Ruo825MJ/8e3uY7l3fD0NoFqtjodYrQuURO6WcXyVBvxGrk
	hPqIpDiRaBbq8kJhHhukG7lX49YDec3JrFB4JjA1KXuZGwZO6RQD1dG44ytFJbYBPz/nVU
	L/4LtcaSEDFd17SD4VSr0i7+KlJiIZKcJkQloRX/iB3Jo72ndbqH9eOGeQLSyqu2NoMmXj
	sPK52RpDiToNi+w4+HSSTDE7ewiItOivDwrPPg4NCI+cKdcjDwRIGOb1niy7qg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Niravkumar L Rabara"
 <niravkumarlaxmidas.rabara@altera.com>,  "Piotr Sroka"
 <piotrs@cadence.com>,  sashiko-reviews@lists.linux.dev,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v4 3/4] mtd: rawnand: cadence: Size the bounce buffer
 correctly
In-Reply-To: <sashiko-outbox-260957@kernel.org> (sashiko-bot@kernel.org's
	message of "Thu, 10 Dec 2026 11:55:45 +0000")
References: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
	<20261210-perso-upstreaming-rawnand-fixes-v4-3-242fb5974d29@bootlin.com>
	<sashiko-outbox-260957@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 10:17:22 +0100
Message-ID: <87ecbhfuu5.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_011730_489065_A7BADC0C 
X-CRM114-Status: GOOD (  20.52  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTAvMTIvMjAyNiBhdCAxMTo1NTo0NSBHTVQsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3Jv
dGU6Cgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3
IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVtXSBtdGQ6
IGNhZGVuY2U6IHVuemVyb2VkIGJvdW5jZSBidWZmZXIgZnJvbSBrbWFsbG9jKCkgYW5kCj4gICBr
cmVhbGxvYygpCj4gLS0KPgo+IGNvbW1pdCA2ODZmMzI3ZTBhYTA4NTJkNmRhNjYwMWU3ZDczM2Yw
YTAxMmI0NDk4Cj4gQXV0aG9yOiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4u
Y29tPgo+Cj4gbXRkOiByYXduYW5kOiBjYWRlbmNlOiBTaXplIHRoZSBib3VuY2UgYnVmZmVyIGNv
cnJlY3RseQo+Cj4gVGhpcyBjb21taXQgcmVkdWNlcyB0aGUgaW5pdGlhbCBib3VuY2UgYnVmZmVy
IGFsbG9jYXRpb24gaW4KPiBjYWRlbmNlX25hbmRfaW5pdCgpIGZyb20gMTZraUIgdG8gMmtpQiAr
IDY0QiBhbmQgcmVzaXplcyBpdCB2aWEga3JlYWxsb2MoKQo+IGluIGNhZGVuY2VfbmFuZF9hdHRh
Y2hfY2hpcCgpIGJlZm9yZSBCQlQgc2Nhbm5pbmcsIHJlbW92aW5nIHRoZSBwb3N0LWluaXQKPiBr
emFsbG9jKCkgcmVhbGxvY2F0aW9uLgo+Cj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5k
L3Jhdy9jYWRlbmNlLW5hbmQtY29udHJvbGxlci5jIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvY2Fk
ZW5jZS1uYW5kLWNvbnRyb2xsZXIuYwo+PiBpbmRleCAzNDZkNDc3NWY2ZWY1Li40OWM1MDAxMTg4
MTllIDEwMDY0NAo+PiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9jYWRlbmNlLW5hbmQtY29u
dHJvbGxlci5jCj4+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NhZGVuY2UtbmFuZC1jb250
cm9sbGVyLmMKPj4gQEAgLTI5NzMsOCArMjk3MywxNyBAQCBzdGF0aWMgaW50IGNhZGVuY2VfbmFu
ZF9hdHRhY2hfY2hpcChzdHJ1Y3QgbmFuZF9jaGlwICpjaGlwKQo+PiAgCWNoaXAtPmVjYy5yZWFk
X29vYl9yYXcgPSBjYWRlbmNlX25hbmRfcmVhZF9vb2JfcmF3Owo+PiAgCWNoaXAtPmVjYy53cml0
ZV9vb2JfcmF3ID0gY2FkZW5jZV9uYW5kX3dyaXRlX29vYl9yYXc7Cj4+ICAKPj4gLQlpZiAoKG10
ZC0+d3JpdGVzaXplICsgbXRkLT5vb2JzaXplKSA+IGNkbnNfY3RybC0+YnVmX3NpemUpCj4+ICsJ
aWYgKChtdGQtPndyaXRlc2l6ZSArIG10ZC0+b29ic2l6ZSkgPiBjZG5zX2N0cmwtPmJ1Zl9zaXpl
KSB7Cj4+ICsJCXU4ICpidWY7Cj4+ICsKPj4gKwkJYnVmID0ga3JlYWxsb2MoY2Ruc19jdHJsLT5i
dWYsIG10ZC0+d3JpdGVzaXplICsgbXRkLT5vb2JzaXplLAo+PiArCQkJICAgICAgIEdGUF9LRVJO
RUwpOwo+PiArCQlpZiAoIWJ1ZikKPj4gKwkJCXJldHVybiAtRU5PTUVNOwo+PiArCj4+ICsJCWNk
bnNfY3RybC0+YnVmID0gYnVmOwo+PiAgCQljZG5zX2N0cmwtPmJ1Zl9zaXplID0gbXRkLT53cml0
ZXNpemUgKyBtdGQtPm9vYnNpemU7Cj4+ICsJfQo+PiAgCj4+ICAJLyogSXMgMzItYml0IERNQSBz
dXBwb3J0ZWQ/ICovCj4+ICAJcmV0ID0gZG1hX3NldF9tYXNrKGNkbnNfY3RybC0+ZGV2LCBETUFf
QklUX01BU0soMzIpKTsKPj4gQEAgLTMxMzksNyArMzE0OCwxMiBAQCBzdGF0aWMgaW50IGNhZGVu
Y2VfbmFuZF9pbml0KHN0cnVjdCBjZG5zX25hbmRfY3RybCAqY2Ruc19jdHJsKQo+PiAgCWlmICgh
Y2Ruc19jdHJsLT5jZG1hX2Rlc2MpCj4+ICAJCXJldHVybiAtRU5PTUVNOwo+PiAgCj4+IC0JY2Ru
c19jdHJsLT5idWZfc2l6ZSA9IFNaXzE2SzsKPj4gKwkvKgo+PiArCSAqIEFsbG9jYXRlIGEgc2Ny
YXRjaCBidWZmZXIgZm9yIHRoZSBpZGVudGlmaWNhdGlvbiBwaGFzZSB3aGljaCBhbHJlYWR5Cj4+
ICsJICogY292ZXJzIHRoZSB0eXBpY2FsIGNhc2Ugb2YgYSAya2lCIHBhZ2VzIGNoaXAuIFRoaXMg
YnVmZmVyIGNhbiAob25seSkKPj4gKwkgKiBncm93IHdoZW4gY2hpcHMgd2l0aCBhIGJpZ2dlciBn
ZW9tZXRyeSBhcmUgYXR0YWNoZWQuCj4+ICsJICovCj4+ICsJY2Ruc19jdHJsLT5idWZfc2l6ZSA9
IFNaXzJLICsgU1pfNjQ7Cj4+ICAJY2Ruc19jdHJsLT5idWYgPSBrbWFsbG9jKGNkbnNfY3RybC0+
YnVmX3NpemUsIEdGUF9LRVJORUwpOwo+PiAgCWlmICghY2Ruc19jdHJsLT5idWYpIHsKPj4gIAkJ
cmV0ID0gLUVOT01FTTsKPj4gQEAgLTMxOTcsMTMgKzMyMTEsNiBAQCBzdGF0aWMgaW50IGNhZGVu
Y2VfbmFuZF9pbml0KHN0cnVjdCBjZG5zX25hbmRfY3RybCAqY2Ruc19jdHJsKQo+PiAgCQlnb3Rv
IHVubWFwX2RtYV9yZXNvdXJjZTsKPj4gIAl9Cj4+ICAKPj4gLQlrZnJlZShjZG5zX2N0cmwtPmJ1
Zik7Cj4+IC0JY2Ruc19jdHJsLT5idWYgPSBremFsbG9jKGNkbnNfY3RybC0+YnVmX3NpemUsIEdG
UF9LRVJORUwpOwo+PiAtCWlmICghY2Ruc19jdHJsLT5idWYpIHsKPj4gLQkJcmV0ID0gLUVOT01F
TTsKPj4gLQkJZ290byB1bm1hcF9kbWFfcmVzb3VyY2U7Cj4+IC0JfQo+Cj4gW1NldmVyaXR5OiBN
ZWRpdW1dCj4gRG9lcyByZW1vdmluZyB0aGlzIGt6YWxsb2MoKSBsZWF2ZSB1bmluaXRpYWxpemVk
IGtlcm5lbCBtZW1vcnkgaW4KPiBjZG5zX2N0cmwtPmJ1Zj8KPgo+IFdpdGggY2FkZW5jZV9uYW5k
X2luaXQoKSB1c2luZyBrbWFsbG9jKCkgYW5kIGNhZGVuY2VfbmFuZF9hdHRhY2hfY2hpcCgpCj4g
Z3Jvd2luZyB0aGUgYnVmZmVyIHdpdGgga3JlYWxsb2MoLi4uLCBHRlBfS0VSTkVMKSwgYnl0ZXMg
dGhhdCBhcmUgbmV2ZXIKPiBvdmVyd3JpdHRlbiByZW1haW4gdW5pbml0aWFsaXplZC4KPgo+IE9u
IGEgcmF3IHBhZ2UrT09CIHdyaXRlIGluIGNhZGVuY2VfbmFuZF93cml0ZV9wYWdlX3JhdygpLCBt
ZW1zZXQoKSBpcwo+IHNraXBwZWQgd2hlbiBib3RoIGJ1ZiBhbmQgb29iX3JlcXVpcmVkIGFyZSBz
ZXQuICBTaW5jZSB0cmFpbGluZyBPT0IgYnl0ZXMKPiBwYXN0IHdyaXRlc2l6ZSArIGVjY19zaXpl
ICsgYXZhaWxfb29iX3NpemUgKyBiYm1fbGVuIGFyZSBuZXZlciBwb3B1bGF0ZWQsCj4gY2FkZW5j
ZV9uYW5kX2NkbWFfdHJhbnNmZXIoKSBETUFzIHVuaW5pdGlhbGl6ZWQgc2xhYiBieXRlcyB0byBO
QU5EIGZsYXNoLgo+Cj4gU3dpdGNoaW5nIHRoZSBpbml0aWFsIGFsbG9jYXRpb24gdG8ga3phbGxv
YygpIGFuZCBwYXNzaW5nCj4gR0ZQX0tFUk5FTCB8IF9fR0ZQX1pFUk8gdG8ga3JlYWxsb2MoKSB3
b3VsZCBwcmVzZXJ2ZSB6ZXJvLWluaXRpYWxpemF0aW9uLgoKVGhpcyBpcyBoYWxsdWNpbmF0ZWQu
CgpGaXJzdCBvZiBhbGwsIGlmIHRoZXJlIHdhcyBhIHByb2JsZW0gd2l0aCB1bmluaXRpYWxpemVk
IGJ5dGVzLCB3ZSB3b3VsZApmYWNlIGl0IGF0IHJ1bnRpbWUgZXZlcnkgbm93IGFuZCB0aGVuLCB6
ZXJvaW5nIGF0IHByb2JlIHRpbWUgd291bGQgb25seQpjb3ZlciBhIHNpbmdsZSBjYXNlLgoKQnV0
IG1vcmUgaW1wb3J0YW50bHksIHRoZSBieXRlcyB0aGF0IGFyZSBub3QgY292ZXJlZCBhcmUgbm90
IGNvdmVyZWQKYmVjYXVzZSB0aGV5IGFyZSBFQ0MgYnl0ZXMsIGFuZCB0aG9zZSBhcmUgd3JpdHRl
biBieSB0aGUgRUNDIGVuZ2luZSBhbmQKbm90IGJ5IHRoZSBOQU5EIGNvbnRyb2xsZXIuIEJ5dGVz
IGJleW9uZCB0aGUgd3JpdGVzaXplK29vYnNpemUgYm91bmRhcnkKZG8gbm90IG1hdHRlciBhbnl3
YXkgc2luY2UgdGhlIGNhbGxiYWNrcyBhcmUgcGFnZSBvcmllbnRlZC4KClRoaXMgYW5hbHlzaXMg
aXMgdGhlcmVmb3JlIGluY29ycmVjdCBhbmQgSSB3aWxsIGlnbm9yZSBpdC4gVGhlcmUgbWF5IGJl
Cmlzc3VlcyBpbiB0aGUgY2FsbGJhY2tzLCBidXQgaWYgdGhlcmUgYXJlLCB0aGV5IGFyZSBjb21w
bGV0ZWx5Cm9ydGhvZ29uYWwgdG8gdGhvc2UgZml4ZXMgYW5kIGFyZSBub3QgZXZlbiB1bmNvdmVy
ZWQgYnkgdGhlc2UgZml4ZXMuCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBt
YWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1tdGQvCg==
