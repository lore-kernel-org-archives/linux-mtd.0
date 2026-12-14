Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95677606A327
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0DY8iqIQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dV3oHTCl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AoafmKMCWXMwe5reDSAnx/Xzg94P+/11D4eX53KxGis=; b=0DY8iqIQLya35QBBPzSaEeOXso
	nhhhE4WRJqeHckb4wwRFA48oJm4lz+ZHesK456UVHRWczjZQuly1GtbrFGTMl4xcDh5ohY4GzncX2
	R6/ZArutgdBvBOIDDQdPbTxL4bTjIp0eLyiIDlSB+4T0h5HGOIL35clK36X0YTrsuCpVIBxxz9UAE
	PGA/3k0WWNtNTz5n/iKgUW41HwjmvTOHmDOZ9Y4SJYcHlypy93nkCT6ze/Toov/X7UoUwsAAb6Z7w
	Q2ie8PIEZpF5I0Nh9sIYSbkezvMTK+NF6nNLWz8nmG793TxzZGv3xbZl5aHfFAsNDhQ+zpVPcVxbK
	M791fINw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Iw-000000076S2-2fX8;
	Mon, 14 Dec 2026 10:29:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Iv-000000076RW-3o2u
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:29:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59F1C4024D;
	Mon, 14 Dec 2026 10:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D78A1F01563;
	Mon, 14 Dec 2026 10:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244153;
	bh=B1w6SZGFummuaKyI2f9h2uB0g62NscDsbdLthPrup9I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dV3oHTClL0bDyfTWamaE3+XN5fzBkVDJP1ZxkmUYy0NmGHTH1ou3AjwUnZbHrTjQz
	 96074pd0qUnpqct1RY8JjWEyS21OyzdgwNmAG8feIsov5jQDEXnVrViMUApHL6hIlU
	 9vvwJaMjXKmtJ7U0DZyNU3LRvOaH8ue9XVZ5G44W+s0/GeGHOkXmE2knFUJKJdJCIU
	 7BjhIZXLtqUEkHNW/hojrz8YHX78gIT1bDtjIoeZgw2udmmyK4ZoC46mEc+d9eH0EP
	 epqxs/LfW0L4mhMEyllR+kGGZslXrve6clU6OC2mmqXc9yK9B9D3hbzJgzGeH8Vg95
	 4VmvABkB4TgQQ==
Message-ID: <sashiko-outbox-268306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/7] nvmem: disconnect cells before removing their
 layout
To: "James Hilliard" <james.hilliard1@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Mathieu
 Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Michael Walle" <mwalle@kernel.org>,
 =?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, "Michael Walle" <michael@walle.cc>, "Linus
 Walleij" <linusw@kernel.org>, "Khouloud Touil" <ktouil@baylibre.com>, "Bartosz
 Golaszewski" <brgl@kernel.org>
Cc: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Paul
 Cercueil" <paul@crapouillou.net>, linux-mtd@lists.infradead.org, stable+noautosel@kernel.org
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-6-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
 <20261214-submit-nvmem-provider-lifetime-v1-v6-6-6d0b64fc971f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:29:12 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG52bWVtOiBsb29rdXAt
dGFibGUgY2VsbCBnZXQgbWlzc2VzIHByb3ZpZGVyIGRpc2Nvbm5lY3QgYW5kCiAgbGF5b3V0IGNo
ZWNrcwotIFtMb3ddIG52bWVtOiBjbGVhcmluZyBudm1lbS0+bGF5b3V0IG9uIGRldmljZV9hZGQo
KSBlcnJvciByYWNlcyB3aXRoCiAgY2VsbCBsb29rdXAKLS0KCmNvbW1pdCBiMjc3N2M2MzFkZWNj
ZDBkN2VkOWIxZDBmZmQ5Y2VjNDg2NDU1ZWIwCkF1dGhvcjogSmFtZXMgSGlsbGlhcmQgPGphbWVz
LmhpbGxpYXJkMUBnbWFpbC5jb20+Cgpudm1lbTogZGlzY29ubmVjdCBjZWxscyBiZWZvcmUgcmVt
b3ZpbmcgdGhlaXIgbGF5b3V0CgpUaGlzIGNvbW1pdCB1bmxpbmtzIGFuZCBtYXJrcyBsYXlvdXQg
Y2VsbHMgYXMgZGlzY29ubmVjdGVkIG9uIGxheW91dAp1bnJlZ2lzdGVyIG9yIHByb2JlIGZhaWx1
cmUsIGRyYWluaW5nIGFjdGl2ZSBTUkNVIHJlYWRlcnMgYmVmb3JlIHJlbGVhc2luZwp0aGVtLiAg
SXQgYWxzbyByZWNoZWNrcyBwcm92aWRlciBvcHMgdW5kZXIgbnZtZW1fbXV0ZXggaW4gT0YgY2Vs
bCBsb29rdXAKYW5kIHB1Ymxpc2hlcyBwcm92aWRlciBzeXNmcyBjZWxscyBiZWZvcmUgYmluZGlu
ZyB0aGUgbGF5b3V0LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9udm1lbS9jb3JlLmMgYi9kcml2
ZXJzL252bWVtL2NvcmUuYwo+IGluZGV4IGUwZGZiZDA1ZDA1YzAuLjkzMzQ2MzFlNDI0ODMgMTAw
NjQ0Cj4gLS0tIGEvZHJpdmVycy9udm1lbS9jb3JlLmMKPiArKysgYi9kcml2ZXJzL252bWVtL2Nv
cmUuYwoKWyAuLi4gXQoKPiBAQCAtMTUxNyw2ICsxNTU3LDEwIEBAIG52bWVtX2ZpbmRfY2VsbF9l
bnRyeV9ieV9ub2RlKHN0cnVjdCBudm1lbV9kZXZpY2UgKm52bWVtLCBzdHJ1Y3QgZGV2aWNlX25v
ZGUgKm5wCj4gIAo+ICAJZ3VhcmQobXV0ZXgpKCZudm1lbV9tdXRleCk7Cj4gIAo+ICsJLyogVGhl
IHByb3ZpZGVyIG1heSBoYXZlIGRpc2Nvbm5lY3RlZCBzaW5jZSBudm1lbV9kZXZpY2VfbWF0Y2go
KS4gKi8KPiArCWlmICghcmN1X2FjY2Vzc19wb2ludGVyKG52bWVtLT5vcHMpKQo+ICsJCXJldHVy
biBFUlJfUFRSKC1FUFJPQkVfREVGRVIpOwo+ICsKPiAgCWxpc3RfZm9yX2VhY2hfZW50cnkoY2Vs
bCwgJm52bWVtLT5jZWxscywgbm9kZSkgewo+ICAJCWlmIChucCA9PSBjZWxsLT5ucCkgewo+ICAJ
CQlrcmVmX2dldCgmY2VsbC0+cmVmY250KTsKPiBAQCAtMTUyNCwxOSArMTU2OCw3IEBAIG52bWVt
X2ZpbmRfY2VsbF9lbnRyeV9ieV9ub2RlKHN0cnVjdCBudm1lbV9kZXZpY2UgKm52bWVtLCBzdHJ1
Y3QgZGV2aWNlX25vZGUgKm5wCj4gIAkJfQo+ICAJfQo+ICAKPiAtCXJldHVybiBOVUxMOwo+IC19
Cj4gLQo+IC1zdGF0aWMgaW50IG52bWVtX2xheW91dF9tb2R1bGVfZ2V0X29wdGlvbmFsKHN0cnVj
dCBudm1lbV9kZXZpY2UgKm52bWVtKQo+IC17Cj4gLQlpZiAoIW52bWVtLT5sYXlvdXQpCj4gLQkJ
cmV0dXJuIDA7Cj4gLQo+IC0JaWYgKCFudm1lbS0+bGF5b3V0LT5kZXYuZHJpdmVyIHx8Cj4gLQkg
ICAgIXRyeV9tb2R1bGVfZ2V0KG52bWVtLT5sYXlvdXQtPmRldi5kcml2ZXItPm93bmVyKSkKPiAt
CQlyZXR1cm4gLUVQUk9CRV9ERUZFUjsKPiAtCj4gLQlyZXR1cm4gMDsKPiArCXJldHVybiBFUlJf
UFRSKFJFQURfT05DRShudm1lbS0+bGF5b3V0KSA/IC1FUFJPQkVfREVGRVIgOiAtRU5PRU5UKTsK
PiAgfQoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgbnZtZW1fZmluZF9jZWxsX2VudHJ5X2J5X25h
bWUoKSBuZWVkIHRoZSBzYW1lIG9wcyBhbmQgbGF5b3V0IGNoZWNrcyBhcwpudm1lbV9maW5kX2Nl
bGxfZW50cnlfYnlfbm9kZSgpPwoKbnZtZW1fY2VsbF9nZXRfZnJvbV9sb29rdXAoKSBtYXRjaGVz
IHRoZSBwcm92aWRlciB2aWEgbnZtZW1fZGV2aWNlX21hdGNoKCkKYW5kIHRoZW4gY2FsbHMgbnZt
ZW1fZmluZF9jZWxsX2VudHJ5X2J5X25hbWUoKSB1bmRlciBudm1lbV9tdXRleCB3aXRob3V0CmNo
ZWNraW5nIHJjdV9hY2Nlc3NfcG9pbnRlcihudm1lbS0+b3BzKSBvciBSRUFEX09OQ0UobnZtZW0t
PmxheW91dCkuICBOb3cKdGhhdCBudm1lbV9sYXlvdXRfdW5yZWdpc3RlcigpIHVubGlua3MgbGF5
b3V0IGNlbGxzIGZyb20gbnZtZW0tPmNlbGxzIG9uCmxheW91dCB1bmJpbmQgb3IgcHJvdmlkZXIg
dGVhcmRvd24sIGEgY29uY3VycmVudCBsb29rdXAtdGFibGUgY29uc3VtZXIgZ2V0cwpOVUxMIGFu
ZCB0dXJucyBpdCBpbnRvIC1FTk9FTlQgaW5zdGVhZCBvZiAtRVBST0JFX0RFRkVSLCBwZXJtYW5l
bnRseSBmYWlsaW5nCnByb2JlLgoKRm9yIHByb3ZpZGVyLW93bmVkIGNlbGxzLCBpZiBudm1lbV9k
aXNjb25uZWN0KCkgY2xlYXJzIG52bWVtLT5vcHMgYmV0d2Vlbgpudm1lbV9kZXZpY2VfbWF0Y2go
KSBhbmQgbnZtZW1fZmluZF9jZWxsX2VudHJ5X2J5X25hbWUoKSwgdGhlIGNhbGxlciBhbHNvCmdl
dHMgYSBjZWxsIGhhbmRsZSBib3VuZCB0byBhbiBhbHJlYWR5LWRpc2Nvbm5lY3RlZCBwcm92aWRl
ciB3aG9zZSByZWFkcyBhbmQKd3JpdGVzIGZhaWwgd2l0aCAtRU5PREVWIGluc3RlYWQgb2YgZGVm
ZXJyaW5nLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9udm1lbS9sYXlvdXRzLmMgYi9kcml2ZXJz
L252bWVtL2xheW91dHMuYwo+IGluZGV4IDc0Y2I0ZTU5NzYwZGEuLmU3OTE5MWEwZTgwMTUgMTAw
NjQ0Cj4gLS0tIGEvZHJpdmVycy9udm1lbS9sYXlvdXRzLmMKPiArKysgYi9kcml2ZXJzL252bWVt
L2xheW91dHMuYwoKWyAuLi4gXQoKPiBAQCAtMTE4LDcgKzExOCw3IEBAIHN0YXRpYyBpbnQgbnZt
ZW1fbGF5b3V0X2NyZWF0ZV9kZXZpY2Uoc3RydWN0IG52bWVtX2RldmljZSAqbnZtZW0sCj4gIAo+
ICAJcmV0ID0gZGV2aWNlX2FkZChkZXYpOwo+ICAJaWYgKHJldCkgewo+IC0JCW52bWVtLT5sYXlv
dXQgPSBOVUxMOwo+ICsJCVdSSVRFX09OQ0UobnZtZW0tPmxheW91dCwgTlVMTCk7Cj4gIAkJcHV0
X2RldmljZShkZXYpOwo+ICAJCXJldHVybiByZXQ7Cj4gIAl9CgpbU2V2ZXJpdHk6IExvd10KQ2Fu
IGNsZWFyaW5nIG52bWVtLT5sYXlvdXQgaGVyZSBjYXVzZSBhIGNvbmN1cnJlbnQgb2ZfbnZtZW1f
Y2VsbF9nZXQoKSB0bwpyZXR1cm4gLUVOT0VOVCBpbnN0ZWFkIG9mIC1FUFJPQkVfREVGRVI/CgpX
aGVuIGRldmljZV9hZGQoKSBmYWlscywgbnZtZW0tPmxheW91dCBpcyBjbGVhcmVkIGJlZm9yZSBu
dm1lbV9yZWdpc3RlcigpCnVud2luZHMgdmlhIG52bWVtX3VucmVnaXN0ZXIoKSAtPiBudm1lbV9k
aXNjb25uZWN0KCkgdG8gY2xlYXIgbnZtZW0tPm9wczoKCkNQVTAgICAgICAgICAgICAgICAgICAg
ICAgICAgIENQVTEKbnZtZW1fcmVnaXN0ZXIoKQogIC4uLgogIG52bWVtX2xheW91dF9jcmVhdGVf
ZGV2aWNlKCkKICAgIGRldmljZV9hZGQoKSBmYWlscwogICAgV1JJVEVfT05DRShudm1lbS0+bGF5
b3V0LCBOVUxMKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICBvZl9udm1lbV9jZWxsX2dl
dCgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbnZtZW1fZGV2aWNlX21hdGNoKCkK
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBudm1lbV9maW5kX2NlbGxfZW50cnlfYnlf
bm9kZSgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBudm1lbS0+b3BzICE9IE5V
TEwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFJFQURfT05DRShudm1lbS0+bGF5
b3V0KSA9PSBOVUxMCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVO
T0VOVCAgPC0tIG5vdCAtRVBST0JFX0RFRkVSCiAgbnZtZW1fdW5yZWdpc3RlcigpCiAgICBudm1l
bV9kaXNjb25uZWN0KCkKICAgICAgbnZtZW0tPm9wcyA9IE5VTEwKClJldHVybmluZyAtRU5PRU5U
IGluc3RlYWQgb2YgLUVQUk9CRV9ERUZFUiBjYW4gY2F1c2UgdGhlIE9GIGNvbnN1bWVyIHRvCmZh
bGwgYmFjayB0byBhIGxvb2t1cCB0YWJsZSBvciBmYWlsIHByb2JlIHBlcm1hbmVudGx5LgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIxNC1zdWJtaXQtbnZtZW0tcHJvdmlkZXItbGlmZXRpbWUtdjEtdjYtMC02ZDBiNjRmYzk3MWZA
Z21haWwuY29tP3BhcnQ9NgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
