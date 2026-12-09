Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F349B606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gFyQp3e6;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6w+x9oC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2HJ5wd5wmp+XRkEBvja8FRCAKovM7mPKoJMr9O/UBa0=; b=gFyQp3e6+t7c5lFmftrTKC3brc
	lRRUDgW0ubgtmEI3UIaxifKpfXveK+7ZBnu9w53MU2DUoAahFDMu5lJ50HgmkFxDqucQeXAaR9wZ6
	o8vdx5OLsMwvszz5BntsoN5WzmBAEKxx1dTyiuDqqcaaYuJint1iEGDm62gbd1pS0A6wMjDu9xMWj
	RfJtrlQDEx9axcT7D+YM9I+agx0Ezx2VexXbCCiXKX4gL3p+UiHIQ0Lcu+IPWp7yiaJo/Ujhneqjj
	Sz5S7RqZPzuhFJvIxucQtpPpLu8sHYvtyiAotz/B+VOcHFwcuncz5x8BK0CqOhkYyy/CrwBT1ryoz
	MyKUNtjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyx-0000000BNlB-2G5h;
	Wed, 09 Dec 2026 09:29:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyM-0000000BNhb-2iBa
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:28:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 18FD3620B5;
	Wed,  9 Dec 2026 09:28:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7027B1F00936;
	Wed,  9 Dec 2026 09:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808505;
	bh=Jgq9yyvkeOWMV1r/O3YVc2h9rXBePQSoMtH/LqHYLJA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e6w+x9oCGo3aMZyK5pG4oIeqnVIudsPsBuSUlAnXw/QV/NyVDFagcZrl9sTbp0Y+L
	 2qqBXuXKDZ0xeEm6nk9YB5/zu/a8S9pKvIuF4oElpG+pcmjqKqVaAeVsCkIr9o5qo5
	 qimmlU8lDvXdd+D4ye3DhND5jMo2O4BdXX7Gb59f6rl5AxpQXjVfY0Ur4tnUDRXX2y
	 I/EtlNkDc7yP7PsN50SlhAF0EoQ8aHGbUGolGXKUSC28H46Es6FMnDRbCosG0IZgof
	 lF7DERqygkKHBz2y12Fwr/WYCcJ0ZaqbwHoukII6tagErBNwfjROPGMLnUOob0Y14z
	 2uzCzmO1GfYIQ==
Message-ID: <sashiko-outbox-258395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] mtd: spi-nor: gigadevice: Add support for gd55f01gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkT2pmW4jjqEn6O@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkT2pmW4jjqEn6O@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:28:25 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBn
aWdhZGV2aWNlOiA0LWJpdCBCUCBmbGFncyBvbiBnZDU1ZjAxZ2YgaWdub3JlCiAgQlA0IGFuZCBT
UjMgQ01QCi0tCgpjb21taXQgMjIyZjg5MDM4MmY0MmQzZmZiNTVkYjgwNjkzMzQ5NDViZmIyZWNh
YgpBdXRob3I6IFRlbmcgV3UgPGdpZ2FkZXZpY2UyMDI1QGdtYWlsLmNvbT4KCm10ZDogc3BpLW5v
cjogZ2lnYWRldmljZTogQWRkIHN1cHBvcnQgZm9yIGdkNTVmMDFnZgoKVGhpcyBjb21taXQgYWRk
cyBhIGZsYXNoX2luZm8gZW50cnkgZm9yIHRoZSBHaWdhRGV2aWNlIEdENTVGMDFHRiBTUEkgTk9S
CmZsYXNoIHRvIGVuYWJsZSA0LWJpdCBibG9jay1wcm90ZWN0IHNvZnR3YXJlIHdyaXRlIHByb3Rl
Y3Rpb24gd2hpbGUKcmVseWluZyBvbiBTRkRQIGZvciB0aGUgcmVtYWluaW5nIHBhcmFtZXRlcnMu
CgpMaW5rOiBodHRwczovL2dpdGh1Yi5jb20vV1QtODg2L0RBVEFTSEVFVAoKPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMgYi9kcml2ZXJzL210ZC9zcGktbm9y
L2dpZ2FkZXZpY2UuYwo+IGluZGV4IDc0MzMxNzdmNjUzNjcuLjg1NjNiN2EyYzJlMzggMTAwNjQ0
Cj4gLS0tIGEvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiArKysgYi9kcml2ZXJz
L210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYwo+IEBAIC04MCw2ICs4MCw5IEBAIHN0YXRpYyBjb25z
dCBzdHJ1Y3QgZmxhc2hfaW5mbyBnaWdhZGV2aWNlX25vcl9wYXJ0c1tdID0gewo+ICAJfSwgewo+
ICAJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg0MCwgMHgxYyksIC8qIGdkNTViMDJnZiAqLwo+ICAJ
CS5mbGFncyA9IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SXzRCSVRfQlAsCj4gKwl9LCB7Cj4g
KwkJLmlkID0gU05PUl9JRCgweGM4LCAweDQzLCAweDFiKSwgLyogZ2Q1NWYwMWdmICovCj4gKwkJ
LmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfNEJJVF9CUCwKCltTZXZlcml0eTog
TWVkaXVtXQpDYW4gbGVhdmluZyBCUDQgKFNSMSBiaXQgNikgYW5kIENNUCAoU1IzIFMxOSkgdW5o
YW5kbGVkIGJ5IHRoZSBkZWZhdWx0CjQtYml0IGxvY2tpbmcgb3BzIHNpbGVudGx5IGJyZWFrIHdy
aXRlIHByb3RlY3Rpb24gb24gR0Q1NUYwMUdGPwoKV2l0aG91dCBjdXN0b20gbG9ja2luZ19vcHMs
IHNwaV9ub3Jfc3JfbG9ja2luZ19vcHMgb25seSBtYXNrcyBCUDAtQlAzIGFuZApuZXZlciByZWFk
cyBTUjMuICBJZiBub24tdm9sYXRpbGUgQlA0IG9yIFNSMyBDTVAgaXMgc2V0IChmb3IgZXhhbXBs
ZSBieSBhCmJvb3Rsb2FkZXIpLCBzcGlfbm9yX2dldF9sb2NrZWRfcmFuZ2Vfc3IoKSBpZ25vcmVz
IGJvdGggYml0cyBhbmQgcmVwb3J0cwp0aGUgZmxhc2ggYXMgdW5sb2NrZWQgd2hlbmV2ZXIgQlAz
OjAgYXJlIDAuCgpJbiB0aGF0IHN0YXRlLCBzcGlfbm9yX3NyX3VubG9jaygpIHJldHVybnMgMCBl
YXJseSB2aWEKc3BpX25vcl9pc191bmxvY2tlZF9zcigpIHdpdGhvdXQgd3JpdGluZyBTUjEsIHNv
IHNwaV9ub3JfdHJ5X3VubG9ja19hbGwoKQphbmQgTUVNVU5MT0NLIGxlYXZlIHRoZSBmbGFzaCBs
b2NrZWQuCgpXaGVuIEJQNCBpcyBzZXQsIHNwaV9ub3JfYnVpbGRfc3IoKSBhbHNvIHByZXNlcnZl
cyBTUjEgYml0IDYgYWNyb3NzCndyaXRlcywgc28gc3BpX25vcl9zcl9sb2NrKCkgcHJvZ3JhbXMg
YSBCUDQ9MSBjb2RlIHdoaWxlIGFzc3VtaW5nIEJQND0wCmFuZCBwcm90ZWN0cyB0aGUgd3Jvbmcg
cmFuZ2UuICBXaXRoIFNSMyBDTVAgc2V0LCBzd3AuYyBzaW1pbGFybHkKY29tcHV0ZXMsIHJlcG9y
dHMsIGFuZCB3cml0ZXMgdGhlIGNvbXBsZW1lbnQgb2YgdGhlIHByb3RlY3RlZCByYW5nZS4KCi0t
IApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvNjM3
N2IwMmM2OThlNDJlOWIxZmZjYjkyZDRkNGIzNjdAZ21haWwuY29tP3BhcnQ9NQoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBk
aXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LW10ZC8K
