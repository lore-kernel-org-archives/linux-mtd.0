Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE98606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ja+z7X7x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR1E17kT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TdDli+jTvx6L0wcg5eI5mEICy28VHBoqeVWnbwm59nQ=; b=ja+z7X7xaA07DcHaCfZY8dCKuJ
	RC0Mp4UsOIofA/l0SNLI9fegIStDS/L7emlCul1s1YZwbQbK1VT2+rw1gJLDkj5zROnQ6hn07Hou2
	ipy1LYGcwS4qBtC5VU3X/+2kjuxzncs4UxqxyoZBZGkHO6ucVPcoU5FhhQV6RvnCRT+pN29Etg9hr
	tuAlZWcS+kW1kcmy1wJIWmGqMojZ4onn0N+lICoiIEO9m+JyYCdaR5vp+OAR8plOLbZ7zSgY+t/GX
	HCcVKe4eHpzCs8+u4eGBmAQg6nst94R76WJB3kX6dLWVO2untS/58lLRpdxdKA7XNxmnRVh8N80Zk
	7zV0aeAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDj9-0000000BKsq-3bv6;
	Wed, 09 Dec 2026 09:12:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDhf-0000000BKn0-16V6
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:11:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 646B561FB3;
	Wed,  9 Dec 2026 09:11:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B901F00A15;
	Wed,  9 Dec 2026 09:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807470;
	bh=Tne684ibsYQCbmFZQieeg+Soho1JxFGc9utKyQit2eI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cR1E17kTy/+eG5I1Lz9yFAFir+7n/h44L2wtBYkEW7AWKiE6zAz2MjBCJA/SbCuz0
	 rTwppLQAN8aQJvUwpHXQ8NWqSu8QLI0/WN4r+PFKsPHmzj1e65oGlHSe5oJ0khJY1W
	 StwfctTkxGi27mPIXChajYIUSx0MqaSnTdRV2YFcLxFQpqC4t/kdGeNtU62GEwfDU7
	 aY+l/QuINRXtuaS7Djf5PDyDxgJ5Xrsg+yGDKZ6DsIAxibbT4eopnDB9GXxRcAq/hu
	 +wExLSwhAUxMMU6U6bPJmCRsktD7MgovSepAmMgUcqtSCpvzXq8gyhg+wPNDNv/xZv
	 8e/l8uDuIykxQ==
Message-ID: <sashiko-outbox-258352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] mtd: spi-nor: gigadevice: Add support for gd55b01gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkTyUvlp0Y8x8fV@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkTyUvlp0Y8x8fV@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:11:09 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogc3BpLW5vcjogZ2Q1
NWIwMWdmIDQtYml0IFNXUCBpZ25vcmVzIEJQNCBhbmQgU1IzIENNUCBiaXRzCi0tCgpjb21taXQg
Y2ZhNGYxOWQ1MWFjZTBmM2NmNDQ3NTM0ZDhmNWY5M2NlYjYyYzEwZApBdXRob3I6IFRlbmcgV3Ug
PGdpZ2FkZXZpY2UyMDI1QGdtYWlsLmNvbT4KCm10ZDogc3BpLW5vcjogZ2lnYWRldmljZTogQWRk
IHN1cHBvcnQgZm9yIGdkNTViMDFnZgoKVGhpcyBjb21taXQgYWRkcyBhIGZsYXNoX2luZm8gZW50
cnkgZm9yIHRoZSBHaWdhRGV2aWNlIEdENTVCMDFHRiBTUEkgTk9SCmZsYXNoIHRvIGVuYWJsZSA0
LWJpdCBzb2Z0d2FyZSB3cml0ZSBwcm90ZWN0aW9uIHdoaWxlIHJlbHlpbmcgb24gU0ZEUCBmb3IK
dGhlIHJlbWFpbmluZyBmbGFzaCBwYXJhbWV0ZXJzLgoKTGluazogaHR0cHM6Ly9naXRodWIuY29t
L1dULTg4Ni9EQVRBU0hFRVQKCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2ln
YWRldmljZS5jIGIvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBpbmRleCBmN2Nh
ZGNmNDNiYWIwLi5iZWI1NTA2MGViMzViIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1u
b3IvZ2lnYWRldmljZS5jCj4gKysrIGIvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMK
PiBAQCAtNzQsNiArNzQsOSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGZsYXNoX2luZm8gZ2lnYWRl
dmljZV9ub3JfcGFydHNbXSA9IHsKPiAgCQkgKi8KPiAgCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4
NDAsIDB4MWEpLCAvKiBnZDI1YjUxMm1mICovCj4gIAkJLmZsYWdzID0gU1BJX05PUl9IQVNfTE9D
SyB8IFNQSV9OT1JfNEJJVF9CUCwKPiArCX0sIHsKPiArCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4
NDAsIDB4MWIpLCAvKiBnZDU1YjAxZ2YgKi8KPiArCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NL
IHwgU1BJX05PUl80QklUX0JQLAoKW1NldmVyaXR5OiBIaWdoXQpDYW4gZW5hYmxpbmcgZ2VuZXJp
YyA0LWJpdCBzb2Z0d2FyZSB3cml0ZSBwcm90ZWN0aW9uIGhlcmUgbWlzcmVwb3J0IGFuZAptaXNj
b25maWd1cmUgbG9ja2VkIHJlZ2lvbnMgd2hlbiBTUjEgYml0IDYgKEJQNCkgb3IgU1IzIGJpdCBT
MTkgKENNUCkgaXMKc2V0PwoKSW4gZHJpdmVycy9tdGQvc3BpLW5vci9zd3AuYywgc3BpX25vcl9n
ZXRfc3JfYnBfbWFzaygpIG9ubHkgY292ZXJzIEJQMC1CUDMKKGJpdHMgMi01KSwgc28gc3BpX25v
cl9nZXRfbG9ja2VkX3JhbmdlX3NyKCkgaWdub3JlcyBCUDQgYW5kCnNwaV9ub3JfYnVpbGRfc3Io
KSBwcmVzZXJ2ZXMgU1IxIGJpdCA2IHVuY2hhbmdlZCBhY3Jvc3MgZXZlcnkgbG9jayBhbmQKdW5s
b2NrIHdyaXRlLgoKSWYgYSBib290bG9hZGVyIG9yIGZhY3RvcnkgY29uZmlndXJhdGlvbiBzZXRz
IG5vbi12b2xhdGlsZSBCUDQgaW4gU1IxLApzcGlfbm9yX3NyX3VubG9jaygpIHJldHVybnMgMCBl
YXJseSB2aWEgc3BpX25vcl9pc191bmxvY2tlZF9zcigpIHdoZW5ldmVyCkJQMy1CUDAgYXJlIHpl
cm8gd2l0aG91dCB3cml0aW5nIFNSMSwgbGVhdmluZyB0aGUgZmxhc2ggbG9ja2VkIGFjcm9zcwpi
b290LXRpbWUgc3BpX25vcl90cnlfdW5sb2NrX2FsbCgpIGFuZCB1c2Vyc3BhY2UgTUVNVU5MT0NL
LgoKQW55IHN1YnNlcXVlbnQgTUVNTE9DSyBhbHNvIHByZXNlcnZlcyBCUDQ9MSB3aGlsZSB3cml0
aW5nIEJQMy1CUDAsIGxvY2tpbmcKdGhlIHdyb25nIGZsYXNoIHJhbmdlIHdoaWxlIGxlYXZpbmcg
dGhlIHJlcXVlc3RlZCByZWdpb24gd3JpdGFibGUuCgpTaW1pbGFybHksIHN3cC5jIG5ldmVyIHJl
YWRzIG9yIGNsZWFycyBTUjMsIHNvIGlmIG5vbi12b2xhdGlsZSBTUjMgQ01QIGlzCnNldCwgbG9j
ayBxdWVyaWVzLCB1bmxvY2tzLCBhbmQgbG9ja3Mgb3BlcmF0ZSBvbiB0aGUgaW52ZXJ0ZWQgY29t
cGxlbWVudCBvZgp0aGUgYWN0dWFsIGhhcmR3YXJlIHByb3RlY3Rpb24gc3RhdGUuCgotLSAKU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzYzNzdiMDJj
Njk4ZTQyZTliMWZmY2I5MmQ0ZDRiMzY3QGdtYWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vz
c2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1tdGQvCg==
