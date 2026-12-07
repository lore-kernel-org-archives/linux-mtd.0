Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39005606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1GyX9WHP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yd04F+mJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ByeE1vdeSPmIglwDMGav2uslIzh8xdW7qbVZdPZwmws=; b=1GyX9WHPCGP9aeZiDmv9RaiEid
	7z6k2zWTNxToxdY14LDwogvDu+wU5K/6EFODxc+GnlYMigpKfxaomXM7hNP6+ABzuIdH1+qr05XbB
	2K9zi7MsmwSNGHBZ7MefwHiYCndSK9wafGUIfkZEzQVxCLpspY8Nc8awFfTJk1a3BLpbrQkr485Aj
	kMfgulsBLWpFj1fM6xaBgXQcHOp8xHSuP2lY2A3gVGx9kPiAfWy1J1c9wCwyyw2eynrPmcwZNh3wj
	Vw0GUkKruEXad0CiQF4XEVHxe3hntUgNfgZL4NpnzzkAnVms7lzatYPxsOuGWWYlhYMD2BV/bqtjX
	SG07fQng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUJ3-00000004yhg-26Uy;
	Mon, 07 Dec 2026 08:42:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUJ2-00000004yhN-1HqY
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:42:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C82BA4129F;
	Mon,  7 Dec 2026 08:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555221F00936;
	Mon,  7 Dec 2026 08:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632963;
	bh=KjHwICYCt5rYm37/4+vEOyBye0elm3YcMWXT/gTcoMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yd04F+mJUOp2coBDZsDurH2G3+FLXa8vFfzROOE+le4VdKcAONlVrbczNmrN2jQUm
	 x5rjymxRCGjzqxiEpnexZKuMizHpR+VMlazLFr20V2HYqWFiIolOvz7XGoNsYiGgeS
	 5Po+cra4QZKvjmyCZGLhzZUES6UGgCGbJzOysuLHdfjPC5N0nB8RiruK3VndHNPlPT
	 M8J01esmTK+9sPfn4SKph4PL23WdVh+V8FLRNVjIotU/26XNfJzrQdesWjvuVeM4lj
	 9Y+ib4ALhx0/oCsrni2nIt5ggX1bkHn7aarn47Z965mWvPf42IHojQfv+elW4xXdvd
	 HfwG9++fmG5jg==
Message-ID: <sashiko-outbox-253603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261207-b4-cs7542-nand-v10-3-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
 <20261207-b4-cs7542-nand-v10-3-cf1eeb051708@gmail.com>
Date: Mon, 07 Dec 2026 08:42:43 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiByYXduYW5kOiBjczc1
MnhfbmFuZF9hdHRhY2hfY2hpcCgpIGRpc2FibGVzIHN1YnBhZ2Ugd3JpdGVzCiAgZm9yIEhXIEVD
QwotLQoKY29tbWl0IDgxN2QwY2UwMmViNDFkZDA2ZGQzNGI5NDdhZjQ2ZTk4MzI5OTc1NjYKQXV0
aG9yOiBGaWwgRHVuc2t5IDxmaWxpcHAuZHVuc2t5QGdtYWlsLmNvbT4KCm10ZDogcmF3bmFuZDog
QWRkIENvcnRpbmEgQ1M3NTQyIGNvbnRyb2xsZXIgc3VwcG9ydAoKVGhpcyBjb21taXQgYWRkcyBh
IHJhdyBOQU5EIGNvbnRyb2xsZXIgZHJpdmVyIGZvciB0aGUgQ29ydGluYSBDUzc1NDIKdXNpbmcg
cHJvZ3JhbW1lZCBJL08sIHNvZnR3YXJlIEVDQywgYW5kIG9uLWhvc3QgMjU2LWJ5dGUgSGFtbWlu
ZyBFQ0MuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9jczc1MnhfbmFuZC5j
IGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvY3M3NTJ4X25hbmQuYwo+IG5ldyBmaWxlIG1vZGUgMTAw
NjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uMWMwZjBjNTY1ZTUzMAo+IC0tLSAvZGV2L251bGwK
PiArKysgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9jczc1MnhfbmFuZC5jCj4gQEAgLTAsMCArMSw3
NjMgQEAKClsgLi4uIF0KCj4gK3N0YXRpYyBpbnQgY3M3NTJ4X25hbmRfYXR0YWNoX2NoaXAoc3Ry
dWN0IG5hbmRfY2hpcCAqY2hpcCkKPiArewoKWyAuLi4gXQoKPiArCWVjY190b3RhbCA9IG10ZC0+
d3JpdGVzaXplIC8gMjU2ICogMzsKPiArCS8qIFRoZSBzdGFuZGFyZCBIYW1taW5nIGxheW91dCBy
ZXNlcnZlcyB0aGUgbGFzdCAyNCBvciA0OCBPT0IgYnl0ZXMuICovCj4gKwlpZiAoZWNjX3RvdGFs
ID4gKG10ZC0+b29ic2l6ZSA9PSA2NCA/IDI0IDogNDgpKQo+ICsJCXJldHVybiAtRUlOVkFMOwo+
ICsJY2hpcC0+b3B0aW9ucyB8PSBOQU5EX05PX1NVQlBBR0VfV1JJVEU7Cj4gKwljaGlwLT5lY2Mu
cGxhY2VtZW50ID0gTkFORF9FQ0NfUExBQ0VNRU5UX09PQjsKCltTZXZlcml0eTogTG93XQpBcyBy
ZXBvcnRlZCBieSBNaXF1ZWwgUmF5bmFsIG9uIHY3IFsxXSwgZG9lcyBjczc1MnhfbmFuZF9hdHRh
Y2hfY2hpcCgpCnN0aWxsIG5lZWQgdG8gc2V0IE5BTkRfTk9fU1VCUEFHRV9XUklURSBmb3Igb24t
aG9zdCBIYW1taW5nIEVDQz8KRGlzYWJsaW5nIHN1YnBhZ2Ugd3JpdGVzIHByZXZlbnRzIFNMQyBz
dWJwYWdlIGZlYXR1cmVzIHN1Y2ggYXMgY29tcGFjdApVQkkgRUMvVklEIGhlYWRlciBwbGFjZW1l
bnQgaW4gdGhlIHByaW1hcnkgRUNDIG1vZGUuCgpJbiBjczc1MnhfbmFuZF9od2VjY19vcCgpIGFu
ZCBmaWxsX2hhbW1pbmdfb29iX2RhdGEoKSwgc29mdHdhcmUgcmVhZHMKZWFjaCAyNTYtYnl0ZSBz
dGVwIGZyb20gRkxBU0hfTkZfRUNDX0dFTjAgKyA0ICogaSBpbnRvIGNoaXAtPm9vYl9wb2kKYW5k
IHdyaXRlcyBpdCB0byBGTEFTSF9ORl9EQVRBIHZpYSBjczc1MnhfbmFuZF93b3JkcygpLgoKU2lu
Y2UgaGFyZHdhcmUgZG9lcyBub3QgYXV0by1pbnNlcnQgRUNDIGludG8gdGhlIE9PQiBzdHJlYW0s
IGNvdWxkIGEKY3VzdG9tIGVjYy53cml0ZV9zdWJwYWdlIGNhbGxiYWNrIG1hc2sgdW50b3VjaGVk
IHN1YnBhZ2UgRUNDIGJ5dGVzIHRvCjB4ZmYgaW5zdGVhZD8gIElmIGEgaGFyZHdhcmUgcXVpcmsg
b3IgQWxtb25kKyBjb21wYXRpYmlsaXR5IGNvbnN0cmFpbnQKcHJldmVudHMgc3VicGFnZSB3cml0
ZXMsIGl0IHdvdWxkIGhlbHAgdG8gZG9jdW1lbnQgdGhhdCBoZXJlLgoKWzFdIGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL3IvODdtcnFtazY5MS5mc2ZAYm9vdGxpbi5jb20KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDctYjQtY3M3
NTQyLW5hbmQtdjEwLTAtY2YxZWViMDUxNzA4QGdtYWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlz
Y3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1tdGQvCg==
