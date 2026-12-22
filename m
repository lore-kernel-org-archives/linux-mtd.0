Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB1B606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LXcYwgs8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+zcpWPS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WOQk5wqqfGgU0dV+qT5ZPgxiuxZJP4tzTrB2PUbeDK4=; b=LXcYwgs8bwfLm7MokGbynhC295
	0kmN8FOTG49/ApFJEHR47Ah5I5nOSkyGNxh8kSBNos0iizCA+Kgf4K1+jsMrXB0R0J2Qvb/keP3Ie
	DjllXxuCAZym6gJznFKXequdxfwmo/oOjDv1VBtjrDMfh1cx9e1+/Mz4ATdhTHciHxbu+OUSUmJdG
	UwClXzTy6sAOMbeXogl1ITnFf2Uf/YQ6FFjvkHOxnyRqgXfXhAvssXJN5XuNVA/odps9cKTrnYiNh
	rodVjscgdkAPgjoOa2WKQmIV+fqdrZgTDJfPXzBNN9jzANAQkMy37HhKzQ3v562OYNbwMAvlY1I3a
	BhFAvKRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwrN-0000000AMcx-2mAg;
	Tue, 22 Dec 2026 10:12:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwrM-0000000AMcq-2NAN
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:12:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0436C4068A;
	Tue, 22 Dec 2026 10:12:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9581F000DC;
	Tue, 22 Dec 2026 10:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934363;
	bh=NgR/7UdekK3GxOhqsmYXv5StfYDplSdu6mp3d37kN8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T+zcpWPSk6/Axtm9CTaYuUMfTq/1iXf86XGpMLeuqEqfhGhvptqS4xpTKTo6hcUo2
	 2bI2LTZSd4aNJn8VLeNjJ3EWpw7IMJzImSY3rr5L8hvhZIaHtprrrCkVaeU6T+wBrh
	 2JLdvP5UHE5rxUbBmFl0WI/kjqtxx+BgP0JWTHzbpImLv8RnFnfGZSJJ/4/UCWCaer
	 cCw3EaUZfkwxqlaEbzUg1eCWytwr0jN4qyWmx+6GLvqyowBREK9qOY9ltcCtxOsFKt
	 gPTX9spunjQayLFFIAgCnFLKnmzHmh8COoY3wD0D0m9U3nsjwS6u04aEHpTLSJmW96
	 LwupxGm9lA/FQ==
Message-ID: <sashiko-outbox-284118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: rawnand: nuvoton: only check BCH status of
 configured ECC steps
To: "Fang Xieyan" <fangxy@xiaopeng.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, "Lin Qiaojie" <linqj@xiaopeng.com>
In-Reply-To: <20261222100159.78793-1-fangxy@xiaopeng.com>
References: <20261222100159.78793-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:12:43 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogbWEzNV9uZmlfZWNj
X2NoZWNrKCkgdHJlYXRzIDB4MDAgc3RlcHMgYXMgdW5jb3JyZWN0YWJsZSBvbgogIHNwYXJlIGJp
dHMKLS0KCmNvbW1pdCA4NjYyZmYyMDI1NWI4NGZjNDA5YWJmOGQ0NzFiMDVlMjE4OWI4NzA4CkF1
dGhvcjogRmFuZyBYaWV5YW4gPGZhbmd4eUB4aWFvcGVuZy5jb20+CgptdGQ6IHJhd25hbmQ6IG51
dm90b246IG9ubHkgY2hlY2sgQkNIIHN0YXR1cyBvZiBjb25maWd1cmVkIEVDQyBzdGVwcwoKVGhp
cyBwYXRjaCBzdG9wcyB0aGUgaW5uZXIgbG9vcCBpbiBtYTM1X25maV9lY2NfY2hlY2soKSBvbmNl
IHRoZSBFQ0Mgc3RlcAppbmRleCByZWFjaGVzIGNoaXAtPmVjYy5zdGVwcyBzbyB1bmNvbmZpZ3Vy
ZWQgc3RhdHVzIGZpZWxkcyBpbiBOQU5ERUNDRVN4CnJlZ2lzdGVycyBhcmUgbm90IGNoZWNrZWQu
Cgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9udXZvdG9uLW1hMzVkMS1uYW5k
LWNvbnRyb2xsZXIuYyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L251dm90b24tbWEzNWQxLW5hbmQt
Y29udHJvbGxlci5jCj4gaW5kZXggMWEzNmIyMjdkZGViMi4uNjNmMjczOGJmNDhlZSAxMDA2NDQK
PiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9udXZvdG9uLW1hMzVkMS1uYW5kLWNvbnRyb2xs
ZXIuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L251dm90b24tbWEzNWQxLW5hbmQtY29u
dHJvbGxlci5jCj4gQEAgLTQwMCw2ICs0MDAsOSBAQCBzdGF0aWMgaW50IG1hMzVfbmZpX2VjY19j
aGVjayhzdHJ1Y3QgbmFuZF9jaGlwICpjaGlwLCB1OCAqYWRkcikKPiAgCQkJY29udGludWU7Cj4g
IAo+ICAJCWZvciAoaSA9IDA7IGkgPCA0OyBpKyspIHsKPiArCQkJaWYgKGogKiA0ICsgaSA+PSBj
aGlwLT5lY2Muc3RlcHMpCj4gKwkJCQlicmVhazsKPiArCj4gIAkJCWlmICgoc3RhdHVzICYgRUND
X1NUQVRVU19NQVNLKSA9PSAweDAxKSB7Cj4gIAkJCQkvKiBDb3JyZWN0YWJsZSBlcnJvciAqLwo+
ICAJCQkJY250ID0gKHN0YXR1cyA+PiAyKSAmIEVDQ19FUlJfQ05UX01BU0s7CgpbU2V2ZXJpdHk6
IEhpZ2hdCkRvZXMgdGhpcyBzdGlsbCBhYm9ydCByZWFkcyB3aXRoIC1FQkFETVNHIHdoZW4gYW4g
dW5jb25maWd1cmVkIHNwYXJlIGZpZWxkCmlzIG5vbi16ZXJvIGFuZCBhIGNvbmZpZ3VyZWQgc3Rl
cCBoYXMgbm8gZXJyb3I/CgpUaGUgaWYgKCFzdGF0dXMpIGNoZWNrIGFib3ZlIHRoZSBsb29wIHRl
c3RzIGFsbCAzMiBiaXRzIG9mIHRoZSBOQU5ERUNDRVN4CnJlZ2lzdGVyIHdpdGhvdXQgbWFza2lu
ZyBvdXQgc3BhcmUgZmllbGRzLiAgV2l0aCBjaGlwLT5lY2Muc3RlcHMgPT0gMiwgaWYKYSBzcGFy
ZSBmaWVsZCBpcyBub24temVybyB3aGlsZSBzdGVwIDAgaXMgZXJyb3ItZnJlZSAoMHgwMCksIGV4
ZWN1dGlvbgpzdGlsbCBlbnRlcnMgdGhlIGxvb3AgZm9yIGkgPSAwIGJlZm9yZSB0aGUgbmV3IGJy
ZWFrIGNhbiBmaXJlLgoKQmVjYXVzZSB0aGUgbG9vcCBvbmx5IGhhbmRsZXMgMHgwMSBhbmQgdHJl
YXRzIGV2ZXJ5IG90aGVyIHZhbHVlIGluIHRoZQplbHNlIGJyYW5jaCBhcyB1bmNvcnJlY3RhYmxl
LCBzdGVwIDAgaW5jcmVtZW50cyBtdGQtPmVjY19zdGF0cy5mYWlsZWQgYW5kCnJldHVybnMgLUVC
QURNU0cuICBUaGUgc2FtZSBlbHNlIGJyYW5jaCBhbHNvIGZhaWxzIHJlYWRzIHdoZW4gb25lCmNv
bmZpZ3VyZWQgc3RlcCBoYXMgYSBjb3JyZWN0YWJsZSBlcnJvciAoMHgwMSkgYW5kIGFub3RoZXIg
aXMgY2xlYW4gKDB4MDApLgoKRXhwbGljaXRseSBza2lwcGluZyAoc3RhdHVzICYgRUNDX1NUQVRV
U19NQVNLKSA9PSAweDAwIHdoaWxlIHN0aWxsCnNoaWZ0aW5nIHN0YXR1cyA+Pj0gOCAoYW5kIG9w
dGlvbmFsbHkgbWFza2luZyBzdGF0dXMgdG8gdGhlIGNvbmZpZ3VyZWQKc3RlcHMpIHdvdWxkIGZp
eCBib3RoIGNhc2VzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIyMjEwMDE1OS43ODc5My0xLWZhbmd4eUB4aWFvcGVuZy5jb20/
cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
