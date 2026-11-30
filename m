Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C294606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 22:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=spJ3uXbD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/iIG1R8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4TypXPcsDpz4i0IBmRbfhLU9DsO4/p2CrpRBmezqm9o=; b=spJ3uXbDMkU4HtZKloYLfVM0Km
	8G/rHkM8aZ5jeS9d9ceuSu6TFfu9tqwdVnbreZFLkUVmCCfZhesXW7mU+tjHoeH8O7LdkW3eqcbnY
	IRrhyDCMdZPook52W1FBl8Eo5vZfkt7edxt9S3dxvVzMowPt/LoRvdNzIIaopZyCiSCldcPna74D8
	AS19nT1rDVLfMJ9OHclIaBStHTgn3hsE6QtM+xB5fsc7hzrGOWBCnFlZBaWy8wojVPfHbL0OybuVm
	7nmjxPrkVwLfC9ctmHLfKYFEHhW0pOOpQtwsU7hHdxDfrARaFvLUYEvIeEwzcLlIX+ezcX4we+cMd
	IsRtoNBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAI2-000000061M4-3GlH;
	Mon, 30 Nov 2026 22:56:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAHy-000000061L1-2kai
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 22:56:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6AAA545194;
	Mon, 30 Nov 2026 22:56:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38E61F00923;
	Mon, 30 Nov 2026 22:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079362;
	bh=kOitBGGh7u4QqFPCgBjxXa9ORut/PPojxt8q8KqAh8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m/iIG1R8H9+L+NBP7NcRF96s2TZuBc5GB3917WxtzgrOokpB15nRTC+v33qhdg9Km
	 zB8+QIOpGzKGZ4+0KLWA3uf48M/DbpGxum6TA5qkEZUqLshW9dlRZ4HF4Fcn2986e2
	 cP7GHDaGvPgAYlr/RDpxJveUD2OCa9JBRjphPVZCAzdxpDWvYF1hR+r0A3rYAxZCQa
	 F3o7VYIRmjIEP+Nqoe6+fVlpshqWhdUepyU8CcoQd9JnozCfJoue1xNkc0zYzZlDeZ
	 vobYGtaBRNA0+0lK0h+MFjP4ZWxt8WLpzZiE91W47MXxiI72dkpNvPFksN42ga7eU6
	 bm5jDSZSQ8FPw==
Message-ID: <sashiko-outbox-242151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: nand: spi: fmsh: add FM25S01 support
To: "Florian Fainelli" <florian.fainelli@broadcom.com>, linux-mtd@lists.infradead.org
Cc: bcm-kernel-feedback-list@broadcom.com, "David Regan" <david.regan@broadcom.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Aleksandr Mineev" <sanderrrs@gmail.com>, "Ziyang
 Huang" <hzyitc@outlook.com>
In-Reply-To: <20261130224944.1690846-1-florian.fainelli@broadcom.com>
References: <20261130224944.1690846-1-florian.fainelli@broadcom.com>
Date: Mon, 30 Nov 2026 22:56:01 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGluYW5kOiBmbXNo
OiBmbTI1czAxX29vYmxheW91dCBkdXBsaWNhdGVzCiAgZm0yNWcwMWJfb29ibGF5b3V0Ci0tCgpj
b21taXQgMDFlYWM0MzUyYmE3NTg4ODg3MmY5ZWRlNzlkNGRmMDI0NWE3NzIzZQpBdXRob3I6IERh
dmlkIFJlZ2FuIDxkYXZpZC5yZWdhbkBicm9hZGNvbS5jb20+CgptdGQ6IG5hbmQ6IHNwaTogZm1z
aDogYWRkIEZNMjVTMDEgc3VwcG9ydAoKVGhpcyBjb21taXQgYWRkcyBTUEkgTkFORCBzdXBwb3J0
IGZvciB0aGUgRnVkYW5NaWNybyBGTTI1UzAxIGZsYXNoIGNoaXAsCmluY2x1ZGluZyBpdHMgT09C
IGxheW91dCBjYWxsYmFja3MgYW5kIGRldmljZSB0YWJsZSBlbnRyeS4KCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbXRkL25hbmQvc3BpL2Ztc2guYyBiL2RyaXZlcnMvbXRkL25hbmQvc3BpL2Ztc2gu
Ywo+IGluZGV4IDYzNTJlOWM5ZTUwMmYuLjJiZjczZTZkZmI3YTYgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy9tdGQvbmFuZC9zcGkvZm1zaC5jCj4gKysrIGIvZHJpdmVycy9tdGQvbmFuZC9zcGkvZm1z
aC5jCj4gQEAgLTExMiw2ICsxMTIsMzEgQEAgc3RhdGljIGludCBmbTI1ZzAxYl9lY2NfZ2V0X3N0
YXR1cyhzdHJ1Y3Qgc3BpbmFuZF9kZXZpY2UgKnNwaW5hbmQsCj4gIAlyZXR1cm4gLUVJTlZBTDsK
PiAgfQo+ICAKPiArc3RhdGljIGludCBmbTI1czAxX29vYmxheW91dF9lY2Moc3RydWN0IG10ZF9p
bmZvICptdGQsIGludCBzZWN0aW9uLAo+ICsJCQkJIHN0cnVjdCBtdGRfb29iX3JlZ2lvbiAqcmVn
aW9uKQo+ICt7Cj4gKwlpZiAoc2VjdGlvbikKPiArCQlyZXR1cm4gLUVSQU5HRTsKPiArCj4gKwly
ZWdpb24tPm9mZnNldCA9IDY0Owo+ICsJcmVnaW9uLT5sZW5ndGggPSA2NDsKPiArCj4gKwlyZXR1
cm4gMDsKPiArfQo+ICsKPiArc3RhdGljIGludCBmbTI1czAxX29vYmxheW91dF9mcmVlKHN0cnVj
dCBtdGRfaW5mbyAqbXRkLCBpbnQgc2VjdGlvbiwKPiArCQkJCSAgc3RydWN0IG10ZF9vb2JfcmVn
aW9uICpyZWdpb24pCj4gK3sKPiArCWlmIChzZWN0aW9uKQo+ICsJCXJldHVybiAtRVJBTkdFOwo+
ICsKPiArCS8qIHJlc2VydmUgMiBieXRlcyBmb3IgdGhlIEJCTSAqLwo+ICsJcmVnaW9uLT5vZmZz
ZXQgPSAyOwo+ICsJcmVnaW9uLT5sZW5ndGggPSA2MjsKPiArCj4gKwlyZXR1cm4gMDsKPiArfQo+
ICsKPiAgc3RhdGljIGludCBmbTI1czAxYV9vb2JsYXlvdXRfZWNjKHN0cnVjdCBtdGRfaW5mbyAq
bXRkLCBpbnQgc2VjdGlvbiwKPiAgCQkJCSAgc3RydWN0IG10ZF9vb2JfcmVnaW9uICpyZWdpb24p
Cj4gIHsKPiBAQCAtMTg1LDYgKzIxMCwxMSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG10ZF9vb2Js
YXlvdXRfb3BzIGZtMjVnMDFiX29vYmxheW91dCA9IHsKPiAgCS5mcmVlID0gZm0yNWcwMWJfb29i
bGF5b3V0X2ZyZWUsCj4gIH07Cj4gIAo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IG10ZF9vb2JsYXlv
dXRfb3BzIGZtMjVzMDFfb29ibGF5b3V0ID0gewo+ICsJLmVjYyA9IGZtMjVzMDFfb29ibGF5b3V0
X2VjYywKPiArCS5mcmVlID0gZm0yNXMwMV9vb2JsYXlvdXRfZnJlZSwKPiArfTsKPiArCj4gIHN0
YXRpYyBjb25zdCBzdHJ1Y3QgbXRkX29vYmxheW91dF9vcHMgZm0yNXMwMWFfb29ibGF5b3V0ID0g
ewo+ICAJLmVjYyA9IGZtMjVzMDFhX29vYmxheW91dF9lY2MsCj4gIAkuZnJlZSA9IGZtMjVzMDFh
X29vYmxheW91dF9mcmVlLAo+IEBAIC0yMTYsNiArMjQ2LDE1IEBAIHN0YXRpYyBjb25zdCBzdHJ1
Y3Qgc3BpbmFuZF9pbmZvIGZtc2hfc3BpbmFuZF90YWJsZVtdID0gewo+ICAJCSAgICAgU1BJTkFO
RF9IQVNfUUVfQklULAo+ICAJCSAgICAgU1BJTkFORF9FQ0NJTkZPKCZmbTI1ZzAxYl9vb2JsYXlv
dXQsCj4gIAkJCQkgICAgIGZtMjVnMDFiX2VjY19nZXRfc3RhdHVzKSksCj4gKwlTUElOQU5EX0lO
Rk8oIkZNMjVTMDEiLAo+ICsJCSAgICAgU1BJTkFORF9JRChTUElOQU5EX1JFQURJRF9NRVRIT0Rf
T1BDT0RFX0RVTU1ZLCAweGExKSwKPiArCQkgICAgIE5BTkRfTUVNT1JHKDEsIDIwNDgsIDEyOCwg
NjQsIDEwMjQsIDIwLCAxLCAxLCAxKSwKPiArCQkgICAgIE5BTkRfRUNDUkVRKDEsIDUxMiksCj4g
KwkJICAgICBTUElOQU5EX0lORk9fT1BfVkFSSUFOVFMoJnJlYWRfY2FjaGVfdmFyaWFudHMsCj4g
KwkJCQkJICAgICAgJndyaXRlX2NhY2hlX3ZhcmlhbnRzLAo+ICsJCQkJCSAgICAgICZ1cGRhdGVf
Y2FjaGVfdmFyaWFudHMpLAo+ICsJCSAgICAgMCwKPiArCQkgICAgIFNQSU5BTkRfRUNDSU5GTygm
Zm0yNXMwMV9vb2JsYXlvdXQsIE5VTEwpKSwKPiAgCVNQSU5BTkRfSU5GTygiRk0yNVMwMUEiLAo+
ICAJCSAgICAgU1BJTkFORF9JRChTUElOQU5EX1JFQURJRF9NRVRIT0RfT1BDT0RFX0RVTU1ZLCAw
eEU0KSwKPiAgCQkgICAgIE5BTkRfTUVNT1JHKDEsIDIwNDgsIDY0LCA2NCwgMTAyNCwgMjAsIDEs
IDEsIDEpLAoKW1NldmVyaXR5OiBMb3ddCkNhbiBGTTI1UzAxIHJldXNlIGZtMjVnMDFiX29vYmxh
eW91dCBpbnN0ZWFkIG9mIGRlZmluaW5nCmZtMjVzMDFfb29ibGF5b3V0X2VjYygpLCBmbTI1czAx
X29vYmxheW91dF9mcmVlKCksIGFuZCBmbTI1czAxX29vYmxheW91dD8KZm0yNWcwMWJfb29ibGF5
b3V0X2VjYygpIGFuZCBmbTI1ZzAxYl9vb2JsYXlvdXRfZnJlZSgpIGluIHRoaXMgZmlsZQphbHJl
YWR5IGltcGxlbWVudCB0aGUgc2FtZSA2NC82NCBPT0Igc3BsaXQgd2l0aCAyIGJ5dGVzIHJlc2Vy
dmVkIGZvciB0aGUKQkJNLCBhbmQgRk0yNUcwMkIgYWxyZWFkeSBzaGFyZXMgZm0yNWcwMWJfb29i
bGF5b3V0LgoKQWxzbywgdGhlIGNvbW1pdCBtZXNzYWdlIGRlc2NyaWJlcyBGTTI1UzAxIGFzIGEg
bG93ZXItZGVuc2l0eSBzaWJsaW5nIG9mCkZNMjVTMDFBIHdpdGggdGhlIHNhbWUgbWVtb3J5IGdl
b21ldHJ5LCB3aGVyZWFzIGJvdGggcGFydHMgaGF2ZSB0aGUgc2FtZQoxIEdiaXQgKDEyOCBNaUIp
IG1haW4gYXJyYXkgY2FwYWNpdHkgYW5kIEZNMjVTMDEgaGFzIGEgbGFyZ2VyIDEyOC1ieXRlIE9P
QgpzaXplIHBlciBwYWdlIGluIE5BTkRfTUVNT1JHIHRoYW4gRk0yNVMwMUEncyA2NCBieXRlcy4K
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjExMzAyMjQ5NDQuMTY5MDg0Ni0xLWZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tP3Bh
cnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
