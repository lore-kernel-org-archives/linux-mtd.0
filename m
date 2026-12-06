Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AA8606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 14:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p1g6WaJQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knqPL718
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i9AivhbT2n4sZCN/vvgBkuI75iKgvjcrqHIUUc/N2mk=; b=p1g6WaJQZcS8GlaSfKrLNVwHm0
	gjptfMPBohsoUD83VXJgA52aTHcdaK49OIdqWU8IWmAON2kcDNbS9yQKzHPJwz0lEAGMq4jm6mkSz
	I1JrPtRVm2t7qba+ZK8JYsGd7qXDJdSpy6qPMRliv3EAKw3YcD/P/VCQ08lGYxv+W/8QPWLv9Eaaz
	mq14sA0eNotOaWLso8icMyYO3PXQOQqqO0JSC+V/abQXcJjvMJI2JKEH+Rj54y65XcdsILGs2A1hn
	CJ5xDvXW2F3Gx88gYSuJSLY5Gjg0wuZdbHg2JZojd14nr2GXvOujFfeQiGlh8JXr/Yg12Eop/+mVL
	iRYWL79A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDdE-00000003gt3-3hL2;
	Sun, 06 Dec 2026 14:54:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDdD-00000003gsv-0ACW
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 14:54:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BFE1609DC;
	Sun,  6 Dec 2026 14:54:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F861F0093B;
	Sun,  6 Dec 2026 14:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796568865;
	bh=j0kGETO5ZUPkUGNBQu4QDWWzmnPv6lUaHSBItvEtaeA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=knqPL7185hzwWW+mo2Nmp0SHBCF3n0bHfv9XvyivdH95IRCi01AE4MZMag6XKcCZ2
	 va8O785AdA+cWk3ZlhCzTeyoKQ8hd/pq8ipouoEt+tY0w7vYFwkLnaasi8O61pJJX0
	 Y79g3x857rNU8niP1fIwv5YnjE4uCbf2qDiVrseUNRTzfCu8JuOADx6HyBdV7Ug40e
	 AVcs4gj5x1tO11DXIjO2AwCQJbHIRtWsjxmcfT+NSb3T55w9KiW9Ht3oVXPNNcuTZT
	 hpR58yGXk5nvrOGzueZ8n8a9xpYKb7Ky8ZkcrndHNwCdIXsY+yln/+ETjEdO4jNlZi
	 EISHm91YLYMGA==
Message-ID: <sashiko-outbox-252494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
Date: Sun, 06 Dec 2026 14:54:24 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogcmF3bmFuZDog
Y3M3NTJ4IGFkdmVydGlzZXMgc3RhbmRhbG9uZSBEQVRBX0lOL0RBVEFfT1VUCiAgcGF0dGVybnMK
LSBbTG93XSBtdGQ6IHJhd25hbmQ6IGRlY2xhcmUgX19mcmVlKGRldmljZV9ub2RlKSBmbGFzaCBh
dAogIGluaXRpYWxpemF0aW9uIGluIGNzNzUyeF9uYW5kX3Byb2JlKCkKLS0KCmNvbW1pdCA3ODgx
YzYyODU5ZGQ1NzUxZjNhNDVjYmQyYmZhNjEyMmEzMzIyMmEyCkF1dGhvcjogRmlsIER1bnNreSA8
ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+CgptdGQ6IHJhd25hbmQ6IEFkZCBDb3J0aW5hIENTNzU0
MiBjb250cm9sbGVyIHN1cHBvcnQKClRoaXMgY29tbWl0IGFkZHMgYSBwcm9ncmFtbWVkLUkvTyBy
YXcgTkFORCBjb250cm9sbGVyIGRyaXZlciBmb3IgdGhlCkNvcnRpbmEgU3lzdGVtcyBDUzc1NDIs
IHN1cHBvcnRpbmcgc29mdHdhcmUgRUNDIGFuZCAyNTYtYnl0ZSBoYXJkd2FyZQpIYW1taW5nIEVD
Qy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NzNzUyeF9uYW5kLmMgYi9k
cml2ZXJzL210ZC9uYW5kL3Jhdy9jczc1MnhfbmFuZC5jCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQK
PiBpbmRleCAwMDAwMDAwMDAwMDAwLi42YjgyZjEyMTRlZDNmCj4gLS0tIC9kZXYvbnVsbAo+ICsr
KyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NzNzUyeF9uYW5kLmMKClsgLi4uIF0KCj4gK3N0YXRp
YyBjb25zdCBzdHJ1Y3QgbmFuZF9vcF9wYXJzZXJfcGF0dGVybiBjczc1MnhfbmFuZF9wYXR0ZXJu
c1tdID0gewoKWyAuLi4gXQoKPiArCU5BTkRfT1BfUEFSU0VSX1BBVFRFUk4oY3M3NTJ4X25hbmRf
ZXhlY19zdWJvcCwKPiArCQkJICAgICAgIE5BTkRfT1BfUEFSU0VSX1BBVF9EQVRBX0lOX0VMRU0o
ZmFsc2UsIE5DTlRfRU1QVFlfREFUQSkpLAo+ICsJTkFORF9PUF9QQVJTRVJfUEFUVEVSTihjczc1
MnhfbmFuZF9leGVjX3N1Ym9wLAo+ICsJCQkgICAgICAgTkFORF9PUF9QQVJTRVJfUEFUX0RBVEFf
T1VUX0VMRU0oZmFsc2UsIE5DTlRfRU1QVFlfREFUQSkpLAo+ICsJTkFORF9PUF9QQVJTRVJfUEFU
VEVSTihjczc1MnhfbmFuZF9leGVjX3N1Ym9wLAo+ICsJCQkgICAgICAgTkFORF9PUF9QQVJTRVJf
UEFUX1dBSVRSRFlfRUxFTShmYWxzZSkpLAo+ICt9OwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3Vs
ZCBjczc1MnhfbmFuZF9wYXR0ZXJuc1tdIG9taXQgdGhlIHN0YW5kYWxvbmUgREFUQV9JTiBhbmQg
REFUQV9PVVQKcGF0dGVybnM/Cgpjczc1MnhfbmFuZF9waW8oKSByZXNldHMgdGhlIGNvbnRyb2xs
ZXIgRlNNIHdpdGggRUNDX1JFU0VUX05GX1JFU0VUIGFmdGVyCmV2ZXJ5IHN1Yi1vcGVyYXRpb24s
IHNvIHNwbGl0IGNvbnRpbnVhdGlvbnMgYXJlIG5vdCBzdXBwb3J0ZWQuICBBZHZlcnRpc2luZwpz
dGFuZGFsb25lIERBVEFfSU4gbWFrZXMgcmF3bmFuZF9jaGVja19kYXRhX29ubHlfcmVhZF9zdXBw
b3J0KCkgc2V0CnN1cHBvcnRlZF9vcC5kYXRhX29ubHlfcmVhZCBkdXJpbmcgbmFuZF9zY2FuKCku
CgpJZiBjb3B5IDAgb2YgYW4gT05GSSBvciBKRURFQyBwYXJhbWV0ZXIgcGFnZSBmYWlscyBDUkMs
IG5hbmRfb25maV9kZXRlY3QoKQphbmQgbmFuZF9qZWRlY19kZXRlY3QoKSB3aWxsIHRoZW4gaXNz
dWUgc3RhbmRhbG9uZSBuYW5kX3JlYWRfZGF0YV9vcCgpCmNhbGxzIGFjcm9zcyB0aGUgRlNNIHJl
c2V0IGluc3RlYWQgb2YgbmFuZF9jaGFuZ2VfcmVhZF9jb2x1bW5fb3AoKS4KCkFkdmVydGlzaW5n
IHN0YW5kYWxvbmUgZGF0YSBwYXR0ZXJucyBhbHNvIGxldHMgbmFuZF9vcF9wYXJzZXJfZXhlY19v
cCgpCnNwbGl0IHVuc3VwcG9ydGVkIG11bHRpLXBoYXNlIG9wZXJhdGlvbnMgYWNyb3NzIEZTTSBy
ZXNldHMgcmF0aGVyIHRoYW4KcmVqZWN0aW5nIHRoZW0gd2l0aCAtRU5PVFNVUFAuICBEcm9wcGlu
ZyBib3RoIGVudHJpZXMga2VlcHMgcGFyYW1ldGVyIHBhZ2UKZmFsbGJhY2sgb24gbmFuZF9jaGFu
Z2VfcmVhZF9jb2x1bW5fb3AoKS4KClsgLi4uIF0KCj4gK3N0YXRpYyBpbnQgY3M3NTJ4X25hbmRf
cHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiArewo+ICsJc3RydWN0IGRldmlj
ZSAqZGV2ID0gJnBkZXYtPmRldjsKPiArCXN0cnVjdCBjczc1MnhfbmFuZF9ob3N0ICpoOwo+ICsJ
c3RydWN0IG5hbmRfY2hpcCAqY2hpcDsKPiArCXN0cnVjdCBtdGRfaW5mbyAqbXRkOwo+ICsJc3Ry
dWN0IHJlc2V0X2NvbnRyb2wgKnJlc2V0Owo+ICsJc3RydWN0IGNsayAqY2xrOwo+ICsJdTMyIGNz
Owo+ICsJaW50IGVycjsKPiArCXN0cnVjdCBkZXZpY2Vfbm9kZSAqZmxhc2ggX19mcmVlKGRldmlj
ZV9ub2RlKSA9IE5VTEw7Cj4gKwo+ICsJaWYgKG9mX2dldF9hdmFpbGFibGVfY2hpbGRfY291bnQo
ZGV2LT5vZl9ub2RlKSAhPSAxKQo+ICsJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgLUVPUE5P
VFNVUFAsCj4gKwkJCQkgICAgICJvbmUgY29ubmVjdGVkIE5BTkQgdGFyZ2V0IGlzIHN1cHBvcnRl
ZFxuIik7Cj4gKwlmbGFzaCA9IG9mX2dldF9uZXh0X2F2YWlsYWJsZV9jaGlsZChkZXYtPm9mX25v
ZGUsIE5VTEwpOwoKW1NldmVyaXR5OiBMb3ddClRoaXMgaXNuJ3QgYSBidWcsIGJ1dCBwZXIgdGhl
IGNsZWFudXAuaCBjb252ZW50aW9uLCBmbGFzaCBjYW4gYmUgZGVjbGFyZWQKYW5kIGluaXRpYWxp
emVkIGluIGEgc2luZ2xlIHN0YXRlbWVudCByaWdodCBhZnRlciB0aGUgY2hpbGQtY291bnQgY2hl
Y2sKaW5zdGVhZCBvZiBiZWluZyBpbml0aWFsaXplZCB0byBOVUxMIGF0IHRoZSB0b3Agb2YgY3M3
NTJ4X25hbmRfcHJvYmUoKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDYtYjQtY3M3NTQyLW5hbmQtdjktMC1iNzliZDE0Nzhi
ZWNAZ21haWwuY29tP3BhcnQ9MwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
