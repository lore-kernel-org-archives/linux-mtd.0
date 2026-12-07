Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA016606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 22:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDKV2gD/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgXISDnt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JocYUtVCoNjP/zdZVZclBV0DjGKbvUVZP8EJPGzpW1U=; b=BDKV2gD/3z+2vufGTXcLayjQzL
	NCWyOsJFX3gRiO07ZXe8Aq7Nazsv2s20Z/KTadE52C6xa7ZjUd0LQZsHflK9quIRngU/CCNIwx8kV
	B6k7BwjQlehcDhTNQTtV7a9Mhjq2KVbEWC3bvLmk0WGNBYb6NGsA5zwXGRRmYTveGOx4D1RwqJ9jN
	r99LIXOdzYysGPCceljQtYr+LLDWDxRu/Xiw15kGhx6CVnWbKMvTzdHxgE2zn0vHKdtmmR8H41/96
	TVWb03FNqadLbPeCcYyzGXvHBZtl4qo0FTngqWTT7PWcUYq5sfEzNtQrPcDZ168NM6d8dePgTk4Qp
	M7sF8+zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahXf-00000007gqd-3lUt;
	Mon, 07 Dec 2026 22:50:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahXd-00000007gpv-3ut5
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 22:50:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22C0A61255;
	Mon,  7 Dec 2026 22:50:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3725A1F00936;
	Mon,  7 Dec 2026 22:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683840;
	bh=031SZQ0NO8CLcI8OrGp1nb36wZJee6/jUd1ILdlWKtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PgXISDntfKlp0bQ5CoUf7PXJ7SjbwjMLNB35i2cLxlw6bAOYoPJBYH2jKlw49FcUL
	 84WWUjybLN4y0fe/jJ0Z6+KYyDYpIy1cj7/thSj83qZAI6SVHAqTqbbZJEJMA1Wope
	 N0A4GFXxAWFX01QvU9qBpv0yjretwnuhqTnWXsRiMpni90NsNO4nGeylcB77ZRWAyo
	 eVp+U6sbxQyJwaIip5CR3l1hU5Eo7ep631luYpXx0ZGTAUlrKXaX+em6wSvnKqq9cD
	 3P8+iVVM9IOmLxn2eOki7F9pBGEgeTXdScTnOsI3Kmx1bBk1I3iOyP66+PIjyMXEB0
	 5OF78mkAzzOyw==
Message-ID: <sashiko-outbox-255335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] nvmem: disconnect cells before removing their
 layout
To: "James Hilliard" <james.hilliard1@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Mathieu
 Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Michael Walle" <mwalle@kernel.org>,
 =?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, "Michael Walle" <michael@walle.cc>, "Linus
 Walleij" <linusw@kernel.org>, "Khouloud Touil" <ktouil@baylibre.com>, "Bartosz
 Golaszewski" <brgl@kernel.org>
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Paul
 Cercueil" <paul@crapouillou.net>, linux-mtd@lists.infradead.org, stable+noautosel@kernel.org
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-6-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
 <20261207-submit-nvmem-provider-lifetime-v1-v4-6-97f75ffaee6d@gmail.com>
Date: Mon, 07 Dec 2026 22:50:39 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbnZtZW06IHJlZHVuZGFu
dCBzZWNvbmQgc3luY2hyb25pemVfc3JjdSgpIGR1cmluZwogIG52bWVtX3VucmVnaXN0ZXIoKQot
LQoKY29tbWl0IGZkZjE0NzBiOGM5OTM5MDk0NTIwYWNiOGZmM2NlNWNjYzk1ZDFkM2MKQXV0aG9y
OiBKYW1lcyBIaWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KCm52bWVtOiBkaXNj
b25uZWN0IGNlbGxzIGJlZm9yZSByZW1vdmluZyB0aGVpciBsYXlvdXQKClRoaXMgY29tbWl0IGRp
c2Nvbm5lY3RzIGxheW91dCBjZWxscyBmcm9tIGxvb2t1cCwgZHJhaW5zIFNSQ1UgcmVhZGVycywg
YW5kCnJlbW92ZXMgdGhlaXIgc3lzZnMgZmlsZXMgd2hlbiBhIGxheW91dCBpcyB1bnJlZ2lzdGVy
ZWQgb3IgZmFpbHMgdG8gcmVnaXN0ZXIuCkl0IGFsc28gcHVibGlzaGVzIHByb3ZpZGVyIHN5c2Zz
IGNlbGwgZmlsZXMgYmVmb3JlIGJpbmRpbmcgdGhlIGxheW91dCBhbmQKZHJvcHMgbGF5b3V0IG1v
ZHVsZSByZWZlcmVuY2UgY291bnRpbmcgb24gY2VsbCBoYW5kbGVzLgoKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9udm1lbS9jb3JlLmMgYi9kcml2ZXJzL252bWVtL2NvcmUuYwo+IGluZGV4IDZmYzFj
N2ZkMzM5NGYuLjk0OWZlMGViMDI2ZWQgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9udm1lbS9jb3Jl
LmMKPiArKysgYi9kcml2ZXJzL252bWVtL2NvcmUuYwoKWyAuLi4gXQoKPiAgdm9pZCBudm1lbV9s
YXlvdXRfdW5yZWdpc3RlcihzdHJ1Y3QgbnZtZW1fbGF5b3V0ICpsYXlvdXQpCj4gIHsKPiAtCS8q
IEtlZXAgdGhlIEFQSSBldmVuIHdpdGggYW4gZW1wdHkgc3R1YiBpbiBjYXNlIHdlIG5lZWQgaXQg
bGF0ZXIgKi8KPiArCXN0cnVjdCBudm1lbV9kZXZpY2UgKm52bWVtID0gbGF5b3V0LT5udm1lbTsK
PiArCXN0cnVjdCBudm1lbV9jZWxsX2VudHJ5ICpjZWxsLCAqbmV4dDsKPiArCUxJU1RfSEVBRChj
ZWxscyk7Cj4gKwo+ICsJc2NvcGVkX2d1YXJkKG11dGV4LCAmbnZtZW1fbXV0ZXgpIHsKPiArCQls
aXN0X2Zvcl9lYWNoX2VudHJ5X3NhZmUoY2VsbCwgbmV4dCwgJm52bWVtLT5jZWxscywgbm9kZSkg
ewo+ICsJCQlpZiAoY2VsbC0+bGF5b3V0ICE9IGxheW91dCkKPiArCQkJCWNvbnRpbnVlOwo+ICsJ
CQlXUklURV9PTkNFKGNlbGwtPmRpc2Nvbm5lY3RlZCwgdHJ1ZSk7Cj4gKwkJCWxpc3RfbW92ZV90
YWlsKCZjZWxsLT5ub2RlLCAmY2VsbHMpOwo+ICsJCX0KPiArCX0KPiArCj4gKwlpZiAobGlzdF9l
bXB0eSgmY2VsbHMpKQo+ICsJCXJldHVybjsKPiArCj4gKwkvKiBPbGQgY2VsbCBoYW5kbGVzIHJl
dGFpbiBkYXRhLCBuZXZlciBhIGRlcGFydGluZyBsYXlvdXQncyBjYWxsYmFja3MuICovCj4gKwlz
eW5jaHJvbml6ZV9zcmN1KCZudm1lbS0+c3JjdSk7Cj4gKwludm1lbV9yZW1vdmVfY2VsbF9saXN0
KCZjZWxscyk7Cj4gIH0KPiAgRVhQT1JUX1NZTUJPTF9HUEwobnZtZW1fbGF5b3V0X3VucmVnaXN0
ZXIpOwoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgbnZtZW1fbGF5b3V0X3VucmVnaXN0ZXIoKSBu
ZWVkIHRvIGNhbGwgc3luY2hyb25pemVfc3JjdSgmbnZtZW0tPnNyY3UpCndoZW4gdGhlIHByb3Zp
ZGVyIGhhcyBhbHJlYWR5IGJlZW4gZGlzY29ubmVjdGVkPwoKRHVyaW5nIG52bWVtX3VucmVnaXN0
ZXIoKSwgbnZtZW1fZGlzY29ubmVjdCgpIGNsZWFycyBudm1lbS0+b3BzIGFuZCBjYWxscwpzeW5j
aHJvbml6ZV9zcmN1KCZudm1lbS0+c3JjdSkgYmVmb3JlIG52bWVtX2Rlc3Ryb3lfbGF5b3V0KCkg
dHJpZ2dlcnMKbnZtZW1fbGF5b3V0X3VucmVnaXN0ZXIoKS4gIFNpbmNlIFNSQ1UgcmVhZGVycyBy
ZXR1cm4gZWFybHkgd2hlbiBudm1lbS0+b3BzCmlzIE5VTEwsIG5vIHJlYWRlciBjYW4gcmVhY2gg
bGF5b3V0IGNhbGxiYWNrcyBhZnRlciB0aGF0LgoKQSBiYWNrLXRvLWJhY2sgc3luY2hyb25pemVf
c3JjdSgpIG9uIHRoZSBzYW1lIG52bWVtLT5zcmN1IGhpdHMgU1JDVSdzCmV4cF9ob2xkb2ZmIHdp
bmRvdyAoMjUgdXMpLCBjYXVzaW5nIHNyY3Vfc2hvdWxkX2V4cGVkaXRlKCkgdG8gZmFsbCBiYWNr
IHRvIGEKbXVsdGktamlmZnkgbm9uLWV4cGVkaXRlZCBncmFjZSBwZXJpb2QuICBTZXF1ZW50aWFs
IHRlYXJkb3duIGxvb3BzIHN1Y2ggYXMKbXRkX2RldmljZV9yZWxlYXNlKCkgdGhlbiBwYXkgdGhh
dCBzdGFsbCBmb3IgZWFjaCBsYXlvdXQtYmFja2VkIGRldmljZS4KClRyYWNraW5nIHRoYXQgbnZt
ZW1fZGlzY29ubmVjdCgpIGhhcyBhbHJlYWR5IGRyYWluZWQgbnZtZW0tPnNyY3UgYW5kCnNraXBw
aW5nIHRoZSBzZWNvbmQgc3luY2hyb25pemVfc3JjdSgpIGluIHRoYXQgY2FzZSB3b3VsZCBhdm9p
ZCB0aGUgZXh0cmEKc3RhbGwuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA3LXN1Ym1pdC1udm1lbS1wcm92aWRlci1saWZldGlt
ZS12MS12NC0wLTk3Zjc1ZmZhZWU2ZEBnbWFpbC5jb20/cGFydD02CgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Np
b24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtbXRkLwo=
