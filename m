Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D34606A32D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 10:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wUVs3rGm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KDWLcG5F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w10BGw0wecFhNPyCqgGjvAzwnR+Nm3ON5ykaFA6NOQA=; b=wUVs3rGmREdxwVubPsM3MIMTX1
	C0ViRTvyxWlvkxOPX8yrkakX2mS1Kt9OfPQc05gE1GmeNGEXUtcNsW4vuZPsBgGBvp9dHO+QlrhDl
	4OrL0AlYxdg+Cx0LSqC4c8scSOgUq4iM/9KDaGMEWrpgjZhJgxO/f+Jkkf16ljpI8IBC6koo6HWxG
	zDfeTro0YwkXGtXOyxukHmxPigwWwlyWhciuK2hdszND0EE+er/g2UKoleMpHtkg6Ni/QIqfjx8d9
	0Ad+WJUlVIy0BdXlCWTj0c0dhG0f/BhP62wyYb5aMpKffSIIkOyGi3AS889NMpkxDZ+JPLYDy1E6d
	+AVqY11w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasQO-00000008kzb-2Esm;
	Tue, 08 Dec 2026 10:27:56 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasOw-00000008kx1-2gQk
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 10:27:56 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C0F8A4E41909;
	Tue,  8 Dec 2026 10:26:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8E37760259;
	Tue,  8 Dec 2026 10:26:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4FBFA11EA15EC;
	Tue, 08 Dec 2026 11:26:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725583; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=sETx5Ml5qUUKA4UCLqtN1IHz2ZNOknQxcGaQHg3eYCg=;
	b=KDWLcG5FoDAybdhOTqDx40f0gm/x3Ino/TTDaooRy/kmt2ZRhxsBK44ohWiNs0lcuy06Re
	oszgUmEOlEo5Rq9Yq00wRDwmESa9S5Xskb7/IlgPXwvU03iz2RwOeWqBuFXYHrxMuNcYNj
	fK5a1GYtVAPwatVHErTnTH7+hCP6K4mnwAqiaKQku7+drQr169hBKMoXVATUhztWamwHTT
	Y+Q3cS0QvzSnIBmbJQTwDOZllX2FO0Z9yQuILmDXRCrpDG4mgE8vxSNOL461wJKlygko24
	bmgXzcsr5RC4NzEVswPHSBZtrJlPjpTBjMJbT4jrpOrwP3hSRGzQ7gSfqpbrNw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Lee Jones" <lee@kernel.org>,  "Harvey Hunt"
 <harveyhuntnexus@gmail.com>,  "Paul Cercueil" <paul@crapouillou.net>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
In-Reply-To: <sashiko-outbox-254194@kernel.org> (sashiko-bot@kernel.org's
	message of "Mon, 07 Dec 2026 14:03:27 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-2-lee@kernel.org>
	<sashiko-outbox-254194@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:26:19 +0100
Message-ID: <874ico83w4.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_022626_843521_D7C31D5E 
X-CRM114-Status: GOOD (  13.91  )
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

T24gMDcvMTIvMjAyNiBhdCAxNDowMzoyNyBHTVQsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3Jv
dGU6Cgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3
IGZvdW5kIG5vIG5ldyBpc3N1ZXMKPiBpbiB0aGlzIHBhdGNoLCBidXQgbm90aWNlZCAxIHJlbGF0
ZWQgcHJlLWV4aXN0aW5nIGlzc3VlIGl0IGRvZXMgbm90Cj4gaW50cm9kdWNlOgo+IC0gW0hpZ2hd
IG10ZDogcmF3bmFuZDogaW5nZW5pYzogano0NzI1Yl9jb3JyZWN0KCkgcmV0dXJucyAwIGluc3Rl
YWQgb2YKPiAgIGJpdGZsaXAgY291bnQgWzFdCj4gLS0KPgo+IGNvbW1pdCBmNTYyOGNlYTI2NDgw
MTExOTMyNjk3NDU5YTBiNjVhOTg0NTZlYzlhCj4gQXV0aG9yOiBMZWUgSm9uZXMgPGxlZUBrZXJu
ZWwub3JnPgo+Cj4gbXRkOiByYXduYW5kOiBpbmdlbmljOiBGaXggQkNIX0JIRVJSbiByZWdpc3Rl
ciBvZmZzZXQgaW4gano0NzI1Yl9jb3JyZWN0KCkKPgo+IFRoaXMgY29tbWl0IGZpeGVzIHRoZSBC
Q0hfQkhFUlJuIHJlZ2lzdGVyIG9mZnNldCBjYWxjdWxhdGlvbiBpbgo+IGp6NDcyNWJfY29ycmVj
dCgpIHNvIHRoYXQgZXZlbiBpdGVyYXRpb25zIGFkdmFuY2UgYnkgNCBieXRlcyBwZXIgcmVnaXN0
ZXIKPiBwYWlyIGluc3RlYWQgb2YgOC4KPgo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFu
ZC9yYXcvaW5nZW5pYy9qejQ3MjViX2JjaC5jIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvaW5nZW5p
Yy9qejQ3MjViX2JjaC5jCj4+IGluZGV4IGYyZTA0OGVmZTkxYzguLjdlMGU0YzljNDNiMDQgMTAw
NjQ0Cj4+IC0tLSBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L2luZ2VuaWMvano0NzI1Yl9iY2guYwo+
PiArKysgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9pbmdlbmljL2p6NDcyNWJfYmNoLmMKPj4gQEAg
LTI1NSw3ICsyNTUsNyBAQCBzdGF0aWMgaW50IGp6NDcyNWJfY29ycmVjdChzdHJ1Y3QgaW5nZW5p
Y19lY2MgKmJjaCwKPj4gIAkJaWYgKGkgJiAxKSB7Cj4+ICAJCQliaXQgPSAocmVnICYgQkNIX0JI
RVJSX0lOREVYMV9NQVNLKSA+PiBCQ0hfQkhFUlJfSU5ERVgxX1NISUZUOwo+PiAgCQl9IGVsc2Ug
ewo+PiAtCQkJcmVnID0gcmVhZGwoYmNoLT5iYXNlICsgQkNIX0JIRVJSMCArIChpICogNCkpOwo+
PiArCQkJcmVnID0gcmVhZGwoYmNoLT5iYXNlICsgQkNIX0JIRVJSMCArIChpIC8gMikgKiA0KTsK
Pj4gIAkJCWJpdCA9IChyZWcgJiBCQ0hfQkhFUlJfSU5ERVgwX01BU0spID4+IEJDSF9CSEVSUl9J
TkRFWDBfU0hJRlQ7Cj4+ICAJCX0KPgo+IFtTZXZlcml0eTogSGlnaF0KPiBUaGlzIHByb2JsZW0g
d2Fzbid0IGludHJvZHVjZWQgYnkgdGhpcyBwYXRjaCwgYnV0IGRvZXMgano0NzI1Yl9jb3JyZWN0
KCkKPiBbMV0gcmV0dXJuIDAgaW5zdGVhZCBvZiB0aGUgbnVtYmVyIG9mIGNvcnJlY3RlZCBiaXRm
bGlwcz8KPgo+IEFmdGVyIHRoZSBjb3JyZWN0aW9uIGxvb3AsIGp6NDcyNWJfY29ycmVjdCgpIHJl
dHVybnMgcmV0LCB3aGljaCBzdGF5cyAwCj4gZnJvbSBqejQ3MjViX2JjaF93YWl0X2NvbXBsZXRl
KCkgaW5zdGVhZCBvZiBiZWluZyBzZXQgdG8gZXJyb3JzLgoKRG9lcyB0aGlzIG1lYW4gcGF0Y2gg
MiBzaG91bGQgYmUgZmluZSB0dW5lZD8gSSdtIG5vdCBzdXJlLgoKVGhhbmtzLApNaXF1w6hsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
