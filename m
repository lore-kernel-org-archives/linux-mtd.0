Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8382606BBDE
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 07:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xkg9rskC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPMTSFbB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vR9nUXudFoCpa+M9nCw+Ei+ZibnwgRVl/IZIoHPDRws=; b=Xkg9rskCmZbfeaPifFx7WMZGol
	LrskzFq+TXbB2XVYNseH2IiaToLU8+h2yXncUrhVD9rO51tl1k0EmcBjbY1aYcL0sjTdptdEG30Dg
	jmjNgW5IVEg2h2tef1Vl2Gln2k5ypPFP/3tNA21ETe2GkYn+3NwXmKvTcJra+++dz+ksIRXQIsK87
	nftaK7qEg79paakDqSCnWpoCSN96TYzksotqH/HTKobXAkuD/57dyijAqKb3jyl0bbJmvuRMNRQhL
	cQfzQtakRysU3a7gLA4qggrz3Flc4aNnIDZCC20ET8R95/CU8qtVjkEzesKwy2RGawg1ub6iTO4HX
	r4OvAAog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYCl-00000007OMf-1NQ3;
	Mon, 21 Dec 2026 07:53:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYCe-00000007OLn-2sAF
	for linux-mtd@lists.infradead.org;
	Mon, 21 Dec 2026 07:53:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6949D61B73;
	Mon, 21 Dec 2026 07:53:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF1F1F00AE7;
	Mon, 21 Dec 2026 07:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839583;
	bh=l7X23ObGfgQiZ6jcaENHE2S30bL65sXYU2ppacDWxJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LPMTSFbBBKFi6K0nzJe04Eic2EMBLNdub4dGyrO6zCkn8LoChcgglrhWgi4OPorZ5
	 wfR79kkD+fVeUH3gOgPrc4oRoZH6R/OZmnfH6yjiJpSfreliH0toBVgLEuVZ5s5eAC
	 3PEB6wFoBJpuSVTAWKo03cuKKZ+d01IV2j53QidohzE0eAWa2gidX8cLLuL9+aq08t
	 k701SPonVHw5S/aEfUKnExAo5gcQBJHManrkhZr8vsG5Wn4qlf4IbgTpR9Z27Csb37
	 uZiwWzxrlRsL03C4407u2gDDX0e8kBvdHZ2laM9TrIyNW9N62eIL5DrqZqFyyRUmTK
	 L4xIJNXNFGSTg==
Message-ID: <sashiko-outbox-281139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
To: "Ziheng Wei" <zihengw03@163.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261221074024.318639-1-zihengw03@163.com>
References: <20261220130422.209542-1-zihengw03@163.com>
 <20261221074024.318639-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:53:02 +0000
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtdGQ6IHJhd25hbmQ6IHJl
Y2xhaW0gZGVhZGxvY2sgaW4KICB0b3NoaWJhX25hbmRfYmVuYW5kX3JlYWRfZWNjc3RhdHVzX29w
KCkKLSBbTWVkaXVtXSBtdGQ6IHJhd25hbmQ6IHBlci1wYWdlIGtjYWxsb2MoKSBpbgogIHRvc2hp
YmFfbmFuZF9iZW5hbmRfcmVhZF9lY2NzdGF0dXNfb3AoKQotLQoKY29tbWl0IDUwZDAwYzc4ZWIz
OGM3M2M1MWU2YmMzOWIyNjcwOGRhZjYyNTUxYzIKQXV0aG9yOiBaaWhlbmcgV2VpIDx6aWhlbmd3
MDNAMTYzLmNvbT4KCm10ZDogcmF3bmFuZDogdG9zaGliYTogaGFuZGxlIE5WLUREUiBpbiBCRU5B
TkQgRUNDIHN0YXR1cyByZWFkCgpUaGlzIGNvbW1pdCB1cGRhdGVzIHRvc2hpYmFfbmFuZF9iZW5h
bmRfcmVhZF9lY2NzdGF0dXNfb3AoKSB0byB1c2UKTkFORF9DT01NT05fVElNSU5HX05TKCkgZm9y
IHRBRExfbWluLCB2YWxpZGF0ZSBjaGlwLT5lY2Muc3RlcHMsIGFuZCByZWFkCmRvdWJsZWQgRUND
IHN0YXR1cyBieXRlcyBpbnRvIGEga2NhbGxvYygpLWFsbG9jYXRlZCBidWZmZXIgd2hlbiB0aGUK
aW50ZXJmYWNlIGlzIGNvbmZpZ3VyZWQgZm9yIE5WLUREUi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvbXRkL25hbmQvcmF3L25hbmRfdG9zaGliYS5jIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvbmFu
ZF90b3NoaWJhLmMKPiBpbmRleCAzMjA2MmIyNmExZjZjLi4wMzAyZGU3NDAzYzJjIDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L25hbmRfdG9zaGliYS5jCj4gKysrIGIvZHJpdmVy
cy9tdGQvbmFuZC9yYXcvbmFuZF90b3NoaWJhLmMKClsgLi4uIF0KCj4gQEAgLTMyLDE2ICszNCw0
MCBAQCBzdGF0aWMgaW50IHRvc2hpYmFfbmFuZF9iZW5hbmRfcmVhZF9lY2NzdGF0dXNfb3Aoc3Ry
dWN0IG5hbmRfY2hpcCAqY2hpcCwKPiAgCXU4ICplY2Nfc3RhdHVzID0gYnVmOwo+ICAKPiAgCWlm
IChuYW5kX2hhc19leGVjX29wKGNoaXApKSB7CgpbIC4uLiBdCgo+ICsJCS8qIEVDQyBzdGF0dXMg
Ynl0ZXMgYXJlIHJlY2VpdmVkIHR3aWNlIGluIE5WLUREUiBtb2RlICovCj4gKwkJaWYgKG5hbmRf
aW50ZXJmYWNlX2lzX252ZGRyKGNvbmYpKSB7Cj4gKwkJCWRkcmJ1ZiA9IGtjYWxsb2MoMiwgY2hp
cC0+ZWNjLnN0ZXBzLCBHRlBfS0VSTkVMKTsKPiArCQkJaWYgKCFkZHJidWYpCj4gKwkJCQlyZXR1
cm4gLUVOT01FTTsKCltTZXZlcml0eTogSGlnaF0KQ2FuIHRoaXMgR0ZQX0tFUk5FTCBhbGxvY2F0
aW9uIGRlYWRsb2NrIGluIGRpcmVjdCBtZW1vcnkgcmVjbGFpbT8KCnRvc2hpYmFfbmFuZF9iZW5h
bmRfcmVhZF9lY2NzdGF0dXNfb3AoKSBydW5zIG9uIGV2ZXJ5IG5vbi1yYXcgcGFnZSBhbmQKc3Vi
cGFnZSByZWFkIHdoaWxlIG5hbmRfcmVhZF9vb2IoKSAtPiBuYW5kX2dldF9kZXZpY2UoKSBob2xk
cyBjaGlwLT5sb2NrCmFuZCBjaGlwLT5jb250cm9sbGVyLT5sb2NrLCBhbmQgd2l0aG91dCBhIG1l
bWFsbG9jX25vaW9fc2F2ZSgpIG9yCm1lbWFsbG9jX25vZnNfc2F2ZSgpIHNjb3BlLiAgT24gSkZG
UzIsIGpmZnMyX3JlYWRfZm9saW8oKSBhbHNvIGhvbGRzCmYtPnNlbSBhY3Jvc3MgbXRkX3JlYWQo
KToKCmpmZnMyX3JlYWRfZm9saW8oKQogIG11dGV4X2xvY2soJmYtPnNlbSkKICAuLi4KICBuYW5k
X3JlYWRfb29iKCkKICAgIG5hbmRfZ2V0X2RldmljZSgpICAgICAgICAgICAgICAgLyogbG9ja3Mg
Y2hpcC0+bG9jaywgY29udHJvbGxlci0+bG9jayAqLwogICAgLi4uCiAgICB0b3NoaWJhX25hbmRf
YmVuYW5kX3JlYWRfZWNjc3RhdHVzX29wKCkKICAgICAga2NhbGxvYyguLi4sIEdGUF9LRVJORUwp
CiAgICAgICAgPGRpcmVjdCByZWNsYWltIChfX0dGUF9GUyk+CiAgICAgICAgICBqZmZzMl9ldmlj
dF9pbm9kZSgpCiAgICAgICAgICAgIGpmZnMyX2RvX2NsZWFyX2lub2RlKCkKICAgICAgICAgICAg
ICBtdXRleF9sb2NrKCZmLT5zZW0pICAgPC0tIGRlYWRsb2NrCgpSZWNsYWltIHdyaXRlYmFjayB0
YXJnZXRpbmcgdGhlIHNhbWUgTkFORCBjaGlwIG9yIGFub3RoZXIgY2hpcCBzaGFyaW5nCmNoaXAt
PmNvbnRyb2xsZXItPmxvY2sgYWxzbyBkZWFkbG9ja3MgaW4gbmFuZF9nZXRfZGV2aWNlKCkuICBV
c2luZwpHRlBfTk9JTywgb3IgcHJlLWFsbG9jYXRpbmcgYSAxNi1ieXRlIERNQS1zYWZlIGJ1ZmZl
ciBpbgp0b3NoaWJhX25hbmRfYmVuYW5kX2luaXQoKSwgYXZvaWRzIGVudGVyaW5nIGZpbGVzeXN0
ZW0gb3IgSS9PIHJlY2xhaW0KaGVyZS4KCj4gKwo+ICsJCQlpbnN0cnNbMV0uY3R4LmRhdGEubGVu
ICo9IDI7Cj4gKwkJCWluc3Ryc1sxXS5jdHguZGF0YS5idWYuaW4gPSBkZHJidWY7Cj4gKwkJfQo+
ICAKPiAtCQlyZXR1cm4gbmFuZF9leGVjX29wKGNoaXAsICZvcCk7Cj4gKwkJcmV0ID0gbmFuZF9l
eGVjX29wKGNoaXAsICZvcCk7Cj4gKwkJaWYgKCFyZXQgJiYgZGRyYnVmKSB7Cj4gKwkJCWZvciAo
aSA9IDA7IGkgPCBjaGlwLT5lY2Muc3RlcHM7IGkrKykKPiArCQkJCWVjY19zdGF0dXNbaV0gPSBk
ZHJidWZbaSAqIDJdOwo+ICsJCX0KPiArCj4gKwkJa2ZyZWUoZGRyYnVmKTsKCltTZXZlcml0eTog
TWVkaXVtXQpTaG91bGQgdGhpcyBidWZmZXIgYmUgYWxsb2NhdGVkIG9uY2UgcGVyIGNoaXAgaW5z
dGVhZCBvZiBvbiBldmVyeSBOVi1ERFIKcGFnZSByZWFkPwoKbmFuZF9kb19yZWFkX29wcygpIGNh
bGxzIHRvc2hpYmFfbmFuZF9yZWFkX3BhZ2VfYmVuYW5kKCkgb3IKdG9zaGliYV9uYW5kX3JlYWRf
c3VicGFnZV9iZW5hbmQoKSBmb3IgZXZlcnkgcGFnZSBvciBzdWJwYWdlIHdoaWxlIGhvbGRpbmcK
Y2hpcC0+bG9jayBhbmQgdGhlIHNoYXJlZCBjaGlwLT5jb250cm9sbGVyLT5sb2NrLiAgQWxsb2Nh
dGluZyBhbmQgZnJlZWluZwpkZHJidWYgb24gZWFjaCByZWFkIGFkZHMgcGVyLXBhZ2Ugc2xhYiBj
aHVybiwgcmlza3MgcmVjbGFpbSBzdGFsbHMKYmxvY2tpbmcgc2libGluZyBjaGlwcyBvbiB0aGUg
c2FtZSBjb250cm9sbGVyLCBhbmQgb24gLUVOT01FTSBmb3JjZXMKdG9zaGliYV9uYW5kX2JlbmFu
ZF9lY2NzdGF0dXMoKSB0byBmYWxsIGJhY2sgdG8gYW4gZXh0cmEgbmFuZF9zdGF0dXNfb3AoKQp0
cmFuc2FjdGlvbiB3aXRoIGNvYXJzZSBtdGQtPmJpdGZsaXBfdGhyZXNob2xkIHJlcG9ydGluZy4K
CkJlY2F1c2UgdGhlIGJ1ZmZlciBpcyBhdCBtb3N0IDIgKiBUT1NISUJBX05BTkRfTUFYX0VDQ19T
VEVQUyAoMTYpIGJ5dGVzCmFuZCBhY2Nlc3NlcyBhcmUgc2VyaWFsaXplZCBieSBjaGlwLT5sb2Nr
LCBwcmUtYWxsb2NhdGluZyBhIHNtYWxsIERNQS1zYWZlCmJ1ZmZlciBpbiB0b3NoaWJhX25hbmRf
YmVuYW5kX2luaXQoKSBhdm9pZHMgYm90aCB0aGUgaG90LXBhdGggYWxsb2NhdGlvbgphbmQgdGhl
IC1FTk9NRU0gZmFsbGJhY2suCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIxMDc0MDI0LjMxODYzOS0xLXppaGVuZ3cwM0AxNjMu
Y29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
