Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB78606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NZF+mAqt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HExhhvJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kgceVxSqUZv1d8ic+hnFI1vIukCRc9+ZeHXaehymIB0=; b=NZF+mAqt5DyJ3p5L4H2bYzcAQP
	MRJBns3yIVC7bdVT1Q+NDj+42CqD6BjLqDRMtnml13YLLEmGanuYd2icN+4DTvsuS3guUfGWCpB8Y
	vfskx9uy2H71P6gFo9/89mIS1IpIPLeZSrek0NWB5aHC3xo6CZoQyWHOFYRyFtfliIImVCBEhbL3f
	W+jYY5NkZeOrpPWzNYAefepgFBYAslAmUkRJVlDxtU19UABNTtpDgKhREDFUPgsKjQ7xvz1cO1rup
	5qPBqQUsru6sDIJicqC5B8vYW1ZL2rObDeXADHV0H0S6CnuRbuoLNaEmxUrJ8+mGRuIAYWLJySEoL
	8gk/F1HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDnm-0000000BLb8-0Qpx;
	Wed, 09 Dec 2026 09:17:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDne-0000000BLax-0eUK
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:17:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6DB28601B7;
	Wed,  9 Dec 2026 09:17:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F9C1F00936;
	Wed,  9 Dec 2026 09:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807841;
	bh=J2RH2UcP6sSvqMGJ1gt0cm3BHlMzm52ioyXuKurjc5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HExhhvJR73FMipggNhMIXZDq1Kb35Ubcqa6ByqivkZOFR3m1zLSkNpzjXJt5e9Mfn
	 Z+KJTRRgJVX+EnC3XIcRq5onNXykNq32GS8yif6SQG2RVvYHheFUy0Nhcny46SCxWu
	 829i5iva+pIYyxT8roI0UtxgyTbjfSrKt621ljGoACqtyXWo0tyKejFnO2r63IqwZW
	 xAYXet81lzypozuDHPI2IKuX6d5JlbgR1kpcKOrSzDDL5t7q/BaKh0lXCNLVarslQN
	 2d/5/rVEsLDv3C2P9Qgg1VwmrJh8adORa0rQKa69pW0qCLIQGbqnFtbo4R4vsLo8MP
	 cwqjdekOBDgMg==
Message-ID: <sashiko-outbox-258370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/9] mtd: spi-nor: gigadevice: Add support for gd55b02gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkT0dmtNw4CVnsZ@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkT0dmtNw4CVnsZ@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:17:20 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtdGQ6IHNwaS1ub3I6IGdk
NTViMDJnZiA0LWJpdCBTV1AgaWdub3JlcyBTUjEgQlA0IGFuZCBTUjMgQ01QCiAgYml0cwotIFtN
ZWRpdW1dIG10ZDogc3BpLW5vcjogZ2lnYWRldmljZTogZ2Q1NWIwMmdmIHVubG9jayBmYWlscyB3
aXRoIC1FSU8gaW4KICB0ZXN0IGxvZwotLQoKY29tbWl0IGEwN2I0NDBjYTRjNTg0MTZjOGVkZTVl
YmNjNmJlMTk4NWY2YzNkOGIKQXV0aG9yOiBUZW5nIFd1IDxnaWdhZGV2aWNlMjAyNUBnbWFpbC5j
b20+CgptdGQ6IHNwaS1ub3I6IGdpZ2FkZXZpY2U6IEFkZCBzdXBwb3J0IGZvciBnZDU1YjAyZ2YK
ClRoaXMgY29tbWl0IGFkZHMgYSBmbGFzaF9pbmZvIGVudHJ5IGZvciB0aGUgR2lnYURldmljZSBH
RDU1QjAyR0YgU1BJIE5PUgpmbGFzaCB0byBlbmFibGUgNC1iaXQgc29mdHdhcmUgd3JpdGUgcHJv
dGVjdGlvbiB3aGlsZSByZWx5aW5nIG9uIFNGRFAgZm9yCnRoZSByZW1haW5pbmcgZmxhc2ggcGFy
YW1ldGVycy4KCkxpbms6IGh0dHBzOi8vZ2l0aHViLmNvbS9XVC04ODYvREFUQVNIRUVUCgo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYyBiL2RyaXZlcnMvbXRk
L3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gaW5kZXggYmViNTUwNjBlYjM1Yi4uNzQzMzE3N2Y2NTM2
NyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYwo+ICsrKyBi
L2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gQEAgLTc3LDYgKzc3LDkgQEAgc3Rh
dGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZvIGdpZ2FkZXZpY2Vfbm9yX3BhcnRzW10gPSB7Cj4g
IAl9LCB7Cj4gIAkJLmlkID0gU05PUl9JRCgweGM4LCAweDQwLCAweDFiKSwgLyogZ2Q1NWIwMWdm
ICovCj4gIAkJLmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfNEJJVF9CUCwKPiAr
CX0sIHsKPiArCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4NDAsIDB4MWMpLCAvKiBnZDU1YjAyZ2Yg
Ki8KPiArCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwgU1BJX05PUl80QklUX0JQLAoKW1Nl
dmVyaXR5OiBIaWdoXQpDYW4gdXNpbmcgU1BJX05PUl80QklUX0JQIGhlcmUgbWlzcmVwb3J0IG9y
IGNvcnJ1cHQgbG9jayBzdGF0ZSB3aGVuIFNSMQpiaXQgNiAoQlA0KSBvciBTUjMgYml0IFMxOSAo
Q01QKSBpcyBzZXQgaW4gaGFyZHdhcmU/CgpXaXRoIFNOT1JfRl9IQVNfNEJJVF9CUCwgc3BpX25v
cl9nZXRfc3JfYnBfbWFzaygpIG9ubHkgY292ZXJzIEJQMC1CUDMgYW5kCnN3cC5jIG5ldmVyIHJl
YWRzIG9yIHdyaXRlcyBTUjMuICBJZiBhIGJvb3Rsb2FkZXIgb3IgZXh0ZXJuYWwgcHJvZ3JhbW1l
cgpoYXMgc2V0IG5vbi12b2xhdGlsZSBCUDQgb3IgU1IzLkNNUCB0byBwcm90ZWN0IGEgbG93ZXIg
cGFydGl0aW9uLApzcGlfbm9yX2J1aWxkX3NyKCkgcHJlc2VydmVzIEJQNCB2ZXJiYXRpbSBhbmQg
aWdub3JlcyBTUjMuQ01QLgoKV2hlbiBCUDMuLjAgYXJlIHplcm8gd2hpbGUgQlA0IG9yIFNSMy5D
TVAgaXMgc2V0LApzcGlfbm9yX2dldF9sb2NrZWRfcmFuZ2Vfc3IoKSBkZWNvZGVzIGJwIGFzIDAs
IHNvIHNwaV9ub3Jfc3JfdW5sb2NrKCkgYW5kCnNwaV9ub3JfdHJ5X3VubG9ja19hbGwoKSByZXR1
cm4gMCBlYXJseSB3aXRob3V0IGNsZWFyaW5nIHRoZSBsb2NrIHdoaWxlCk1FTUlTTE9DS0VEIHJl
cG9ydHMgdGhlIGZsYXNoIGFzIHVubG9ja2VkLgoKU3Vic2VxdWVudCBNRU1MT0NLIGNhbGxzIHRo
ZW4ga2VlcCBCUDQgc2V0IChvciBpZ25vcmUgU1IzLkNNUCksIGxvY2tpbmcgYQpkaWZmZXJlbnQg
cmVnaW9uIHRoYW4gcmVxdWVzdGVkIGFuZCBsZWF2aW5nIHRoZSByZXF1ZXN0ZWQgcmFuZ2Ugd3Jp
dGFibGUuCkN1c3RvbSBsb2NraW5nX29wcyBvciBleHBsaWNpdCBCUDQgYW5kIFNSMy5DTVAgc3Vw
cG9ydCBpcyBuZWVkZWQgaGVyZS4KCltTZXZlcml0eTogTWVkaXVtXQpXaHkgZGlkIHRoZSBmaXJz
dCBmbGFzaF9sb2NrIC11IC9kZXYvbXRkMCBpbiB0aGUgdGVzdCBsb2cgZmFpbCB3aXRoIC1FSU8K
cmlnaHQgYWZ0ZXIgdGhlIHJlamVjdGVkIGVyYXNlIGFuZCB3cml0ZSBvbiB0aGUgbG9ja2VkIHJl
Z2lvbj8KClRoZSBvbmx5IC1FSU8gcGF0aCBpbiBzcGlfbm9yX3NyX3VubG9jaygpIGlzCnNwaV9u
b3Jfd3JpdGVfc3IxX2FuZF9zcjJfYW5kX2NoZWNrKCksIHdoaWNoIGNoZWNrcyBib3RoIFNSMSBh
bmQgU1IyIG9uCnJlYWRiYWNrLiAgQmVjYXVzZSBHRDU1QjAyR0YgQkZQVCBEV09SRCAxNSBlbmNv
ZGVzIEJGUFRfRFdPUkQxNV9RRVJfTk9ORSwKcmVhZF9zcjIgKDB4MzUpIGFuZCB3cml0ZV9zcjFf
YW5kX3NyMiAoMHgwMSkgcmVtYWluIGFjdGl2ZS4KCkNvbW1pdCAibXRkOiBzcGktbm9yOiBzd3A6
IENsZWFyIHZvbGF0aWxlIFdJUC9XRUwgYml0cyBiZWZvcmUgd3JpdGluZyBTUjEiCm1hc2tzIFNS
X1dJUCBhbmQgU1JfV0VMIG9uIHNyWzBdLCBidXQgc3BpX25vcl9yZWFkX3NyMl9jYXJlZnVsKCkg
bWFza3Mgbm8KYml0cyBvbiBzclsxXS4gIElmIHRoZSBmYWlsdXJlIHN0aWxsIG9jY3VycyB3aXRo
IHRoZSBmdWxsIHNlcmllcyBhcHBsaWVkLAp1bmxvY2sgd2lsbCBzcHVyaW91c2x5IGZhaWwgd2l0
aCAtRUlPIGFuZCBza2lwIHVwZGF0aW5nIGRmc19zcl9jYWNoZS4KClJlLXJ1bm5pbmcgdGhlIGxv
Y2tpbmcgdGVzdCB3aXRoIHRoZSBmdWxsIHNlcmllcyBhcHBsaWVkIHdvdWxkIGNvbmZpcm0Kd2hl
dGhlciB0aGlzIHdhcyBhIHN0YWxlIHRlc3QgbG9nIG9yIHdoZXRoZXIgU1IyIGFsc28gbmVlZHMg
aGFuZGxpbmcuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8j
L3BhdGNoc2V0LzYzNzdiMDJjNjk4ZTQyZTliMWZmY2I5MmQ0ZDRiMzY3QGdtYWlsLmNvbT9wYXJ0
PTQKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
