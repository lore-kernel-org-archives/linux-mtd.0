Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6602D606A323
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 08:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z/OLgo3f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhoM+lAe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G6hub9kprPMfdwZJnk8XUZ8zN1rJC/MikbJFZzGccSA=; b=z/OLgo3f2Ga3NWdH6cyZHKgZ0T
	x2z+CUdm9JnQ5WM0aRoIvsXqMi/T9hFWZgj6IMIGnj3pvY3NUIXQA0atTlpdpSmA6kbKTaWUs1G7t
	xRbAge2Zj6Mciz5iXHVMliB/PysmcOsdkaz160a/QJQLUYwCPodjZAu8DD9jc5MKwtO1kW1OMN3IF
	igi+CWEW5VHWFaQmutkXjXM2lS7+NJH1TPTFLusH/KmKi97OrvLuuBsmb6DmSMqWg9PWuUvHKpTWU
	vqEcB4v4IhydMehpKr8FFwsazwZYmS/XUnHXtFePeDgMY9/WsSRRH4Vvm3Mn+wUwdhyreeXSHDzOs
	A1oY2CAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZTx-0000000E88B-3bj3;
	Thu, 10 Dec 2026 08:26:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZTv-0000000E87u-27SW
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 08:26:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1048A615B5;
	Thu, 10 Dec 2026 08:26:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03CF1F00A10;
	Thu, 10 Dec 2026 08:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891185;
	bh=tfpIm+cxxlLbzEDbHwzWn/DqHrTdczBcYwjLeRzlYS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LhoM+lAe4b4AHjR8g/F+uq9s7cGZlnXF15hzUsPDy+CnCd/vsApCLZWX0wGTQ8t28
	 5ZOphLGzqsrDXArSc3+v+ghBjyh4YW9ntxqk2i30a8zOqkAM7lkbh+CkfBjmfFeZ1i
	 ZFkDY692xMUojB9Kx3AJAhJYj2KUqB/4rW9uH/nytuO1S39BnKOnfVL7JSQSW8mJie
	 fspr4W9yBL+zoscyNmonAcZWr6zarD13nfQRPUL2ThJpqERgQYtQFCZKmJ+8mO7gbF
	 FszFQsdco8DFY5h0VlotykTt+aQ1MQb4tbqE+/Otc1jA1UUYBEjW1awnYBR8Unzugl
	 P6gWaurKYNtmw==
Message-ID: <sashiko-outbox-260526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] mtd: spi-nor: gigadevice: Add support for
 gd55lb01gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axpbNPZJMyJR9KTp@gigadevice>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
 <axpbNPZJMyJR9KTp@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:26:24 +0000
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
NWxiMDFnZiBTV1Agb3ZlcndyaXRlcyBTUjIgYW5kIGlnbm9yZXMgQ01QCiAgd2l0aCByZWFkX3Ny
Mj0wCi0tCgpjb21taXQgMTRhMDM5MGJkNDNlYWRiODFmYWRiNWE3YmVlZjZjNzAwNTQ1OTgwNApB
dXRob3I6IFRlbmcgV3UgPGdpZ2FkZXZpY2UyMDI1QGdtYWlsLmNvbT4KCm10ZDogc3BpLW5vcjog
Z2lnYWRldmljZTogQWRkIHN1cHBvcnQgZm9yIGdkNTVsYjAxZ2YKClRoaXMgY29tbWl0IGFkZHMg
YSBmbGFzaF9pbmZvIGVudHJ5IGZvciB0aGUgR2lnYURldmljZSBHRDU1TEIwMUdGIGZsYXNoCnRv
IGVuYWJsZSBzb2Z0d2FyZSB3cml0ZSBwcm90ZWN0aW9uLCByZWx5aW5nIG9uIFNGRFAgZm9yIHRo
ZSByZW1haW5pbmcKcGFyYW1ldGVycy4KCkxpbms6IGh0dHBzOi8vZ2l0aHViLmNvbS9XVC04ODYv
REFUQVNIRUVUCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2Uu
YyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gaW5kZXggODIwYjA4YTBkOGZk
ZS4uZmQxY2M3OTkzYzYxYyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2Fk
ZXZpY2UuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gQEAgLTEx
Myw2ICsxMTMsMTAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZvIGdpZ2FkZXZpY2Vf
bm9yX3BhcnRzW10gPSB7Cj4gIAkJLmlkID0gU05PUl9JRCgweGM4LCAweDYwLCAweDFhKSwgLyog
Z2QyNWxiNTEybWYgKi8KPiAgCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwgU1BJX05PUl80
QklUX0JQIHwKPiAgCQkJIFNQSV9OT1JfSEFTX1RCIHwgU1BJX05PUl9UQl9TUl9CSVQ2LAo+ICsJ
fSwgewo+ICsJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg2MCwgMHgxYiksIC8qIGdkNTVsYjAxZ2Yg
Ki8KPiArCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwgU1BJX05PUl80QklUX0JQIHwKPiAr
CQkJIFNQSV9OT1JfSEFTX1RCIHwgU1BJX05PUl9UQl9TUl9CSVQ2LAo+ICAJfSwKPiAgfTsKCltT
ZXZlcml0eTogSGlnaF0KQ2FuIGVuYWJsaW5nIFNQSV9OT1JfSEFTX0xPQ0sgaGVyZSBvdmVyd3Jp
dGUgbm9uLXZvbGF0aWxlIFNSMiBiaXRzIGFuZAptaXNoYW5kbGUgdGhlIENNUCBiaXQ/CgpHRDU1
TEIwMUdGJ3MgU0ZEUCBzZXRzIEJGUFQgRFdPUkQgMTUgUUVSIHRvIDAwMWIKKEJGUFRfRFdPUkQx
NV9RRVJfU1IyX0JJVDFfTk9fMUJfV1IpLCBzbyBzcGlfbm9yX3BhcnNlX2JmcHQoKSBjbGVhcnMK
cGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyIGFuZCB3cml0ZV9zcjEgdG8gMCB3aGlsZSBsZWF2aW5n
CndyaXRlX3NyMV9hbmRfc3IyIGF0IDB4MDEuCgpXaXRoIHJlYWRfc3IyIGNsZWFyZWQsIHNwaV9u
b3JfcmVhZF9zcjJfY2FyZWZ1bCgpIHNraXBzIHJlYWRpbmcgU1IyIGFuZApzeW50aGVzaXplcyAw
eDAyIGluIDQtYml0IG1vZGUgb3IgMHgwMCBpbiAxLWJpdC8yLWJpdCBtb2RlLiAgRXZlcnkgbG9j
ayBvcgp1bmxvY2sgdGhlbiB3cml0ZXMgdGhhdCBieXRlIHZpYSAyLWJ5dGUgV1JTUiAoMHgwMSks
IGNsb2JiZXJpbmcgd3JpdGFibGUKU1IyIGJpdHMgc3VjaCBhcyBDTVAsIFNSUDEvU1JMLCBhbmQg
KG9uIDEtYml0LzItYml0IGhvc3RzKSBRRS4KCkJlY2F1c2UgcmVhZF9zcjIgaXMgMCBhbmQgU1BJ
X05PUl9IQVNfQ01QIGlzIHVuc2V0LApzcGlfbm9yX2dldF9zcl9jbXBfbWFzaygpIHJldHVybnMg
MC4gIFdpdGggQ01QPTEgYW5kIEJQMy4uMD0wLCB1bmxvY2sKcmV0dXJucyAwIGVhcmx5IHdpdGhv
dXQgY2xlYXJpbmcgQ01QOyB3aXRoIENNUD0xIGFuZCBCUDMuLjAgIT0gMCwgbG9jawp3cml0ZXMg
Q01QPTAgYW5kIHNpbGVudGx5IHVubG9ja3MgcHJldmlvdXNseSBwcm90ZWN0ZWQgcmVnaW9ucy4K
ClNob3VsZCBnaWdhZGV2aWNlX2ZpeHVwc1tdIGFkZCBhIGxhdGVfaW5pdCBmaXh1cCB0byByZXN0
b3JlCnBhcmFtcy0+b3Bjb2Rlcy5yZWFkX3NyMiAoYXMgd2luYm9uZF9ub3JfbGF0ZV9pbml0KCkg
ZG9lcyB3aXRoClNQSU5PUl9PUF9SRENSKSBhbmQgc2V0IFNQSV9OT1JfSEFTX0NNUCBvbiB0aGlz
IGVudHJ5PwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8zZjkwYWQwMTRkN2Y0MjRlOGM3ODdiY2JhZjNhYTgyNUBnbWFpbC5jb20/cGFydD03
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
