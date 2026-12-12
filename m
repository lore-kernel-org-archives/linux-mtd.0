Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE511606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 13:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JU0c6EAH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwm7TDjP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rCFu+BwcAF5gq7DQFZyYsAaLHCTVcJeJVNDgyMPpjfE=; b=JU0c6EAH9Ejaul+eXlzPQv3U+x
	lpMAAomdMwLqtoR/EWZpNY63lY6dgF8SH9x9xfDOIpxk7gsJgQBXRaOf4JTCs1HI/H9FZNVHptdCQ
	HaeuB5sIKAshUs9IPJrJWrrbT1lR5xtat7nNrJ3/+zKSa9Hzs/55o/xbksxHQVc0gLFfHgpmfzhLN
	p9nSCEar3aBnVY5UH1Ez8TvlF/NU1DrKKK8yCIaevaTQ9NMQb+i9RaAkbMPIS4LifNBLNdTqWeVfU
	9hXBBtwEmAPFtCGsQVa9l/UpiIsg56UIQnMPasPfOWp9ZPOBqZbJn6YobebcajmpFhTp7CFDn+OJY
	3Q1EqmzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNI4-000000037cx-2Xid;
	Sat, 12 Dec 2026 13:37:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNI2-000000037cn-43va
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 13:37:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1ED4760142;
	Sat, 12 Dec 2026 13:37:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8631F00936;
	Sat, 12 Dec 2026 13:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082649;
	bh=sQYgoi6xmPBcpoWL9+KC17Wp/Sq28wxMIzQNov2v+6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bwm7TDjP9WythJeoGRl3pB251YYdrTE6TUPCFBPOReIDDIaoyHJZtAYnjJ60Jk3d8
	 zqzi4CM9IQHqQqE+hzuQiJ9ogb4GUiCMr+j3/RteVaTglqOBHbiRL8lXlLmFMJrGd6
	 b/YqZ8u+UzZEsvygNLjNFTF2gH94HO+WWT661R0Zacy6AyO8FE74YHN3ptmxlmV9ui
	 TFLtX2sEMgUrG/RWTVE046MNxrKH4hyETQdRxj0kXQ6rLaL04lbciCvatUe19i35aZ
	 XfgpxQ/eWiZJ+QdA9ti8DRyPOdc8Vtf1XNrS1U14hlgT+VDbUL7IYt77Mppyf9Tu3Z
	 TvzExwUW/7TCA==
Message-ID: <sashiko-outbox-265595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: rawnand: marvell: free the IRQ before disabling
 the clocks
To: "Xinyu Wang" <xywang2018@pku.edu.cn>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
Cc: yuanfuxie@stu.pku.edu.cn
In-Reply-To: <1338efe9.412d9.1a26a6eb1d8.Coremail.xywang2018@pku.edu.cn>
References: <1338efe9.412d9.1a26a6eb1d8.Coremail.xywang2018@pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 13:37:29 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogcmF3bmFuZDog
bWFydmVsbDogdW5jaGVja2VkIHBsYXRmb3JtX2dldF9pcnEoKSBpbgogIG1hcnZlbGxfbmZjX3Jl
bW92ZSgpCi0gW0xvd10gbXRkOiByYXduYW5kOiBtYXJ2ZWxsOiBGaXhlcyB0YWcgY2l0ZXMgd3Jv
bmcgY29tbWl0IGVjMTg1YjE4YzIyMwotLQoKY29tbWl0IDBmMTgxYzk3YjUzZDk1ZDFiODUzZmQ1
OTI1MTE4NGQwNjEyOTVjNmIKQXV0aG9yOiBYaW55dSBXYW5nIDx4eXdhbmcyMDE4QHBrdS5lZHUu
Y24+Cgo+IG10ZDogcmF3bmFuZDogbWFydmVsbDogZnJlZSB0aGUgSVJRIGJlZm9yZSBkaXNhYmxp
bmcgdGhlIGNsb2Nrcwo+Cj4gbWFydmVsbF9uZmNfcmVtb3ZlKCkgZGlzYWJsZXMgdGhlIHJlZ2lz
dGVyIGFuZCBjb3JlIGNsb2NrcyB3aGlsZSB0aGUgaW50ZXJydXB0Cj4gcmVxdWVzdGVkIGJ5IGRl
dm1fcmVxdWVzdF9pcnEoKSBpbiBtYXJ2ZWxsX25mY19wcm9iZSgpIGlzIHN0aWxsIGluc3RhbGxl
ZC4KPiBUaGUgZGV2cmVzIGFjdGlvbiBydW5zIG9ubHkgYWZ0ZXIgcmVtb3ZlKCkgcmV0dXJuczsg
YW4gaW50ZXJydXB0IGluIHRoYXQKPiB3aW5kb3cgZW50ZXJzIG1hcnZlbGxfbmZjX2lzcigpIGFu
ZCByZWFkcyB0aGUgTkFORCBjb250cm9sbGVyIHJlZ2lzdGVycyB3aXRoCj4gdGhlIGNsb2NrcyBn
YXRlZC4KPgo+IE9uIGEgcmVhbCBTb0MgdGhlIGdhdGVkIGJsb2NrIGFib3J0cyB0aGUgYWNjZXNz
LiAgSW4gdGhlIHRlc3QgZW52aXJvbm1lbnQgdGhlCj4gY2xvY2sgZ2F0ZSBpcyBtb2RlbGxlZCBi
eSBtYWtpbmcgdGhlIGRyaXZlcidzIGlvcmVtYXAoKWVkIHJlZ2lzdGVyIHdpbmRvdwo+IG5vbi1w
cmVzZW50IHdoaWxlIHRoZSBjbG9jayBpcyBkaXNhYmxlZDsgdGhlIGFjY2VzcyB0aGVuIGZhdWx0
cyBpbiB0aGUgZHJpdmVyOgo+Cj4gICBCVUc6IHVuYWJsZSB0byBoYW5kbGUgcGFnZSBmYXVsdCBm
b3IgYWRkcmVzczogZmZmZmM5MDAwMDFiMzAxNAo+ICAgI1BGOiBzdXBlcnZpc29yIHJlYWQgYWNj
ZXNzIGluIGtlcm5lbCBtb2RlCj4gICAjUEY6IGVycm9yX2NvZGUoMHgwMDAwKSAtIG5vdC1wcmVz
ZW50IHBhZ2UKPiAgIE9vcHM6IE9vcHM6IDAwMDAgWyMxXSBTTVAgS0FTQU4gTk9QVEkKPiAgIFJJ
UDogMDAxMDptYXJ2ZWxsX25mY19pc3IrMHgyZC8weDkwIFttYXJ2ZWxsX25hbmRdCj4gICBDYWxs
IFRyYWNlOgo+ICAgIDxJUlE+Cj4gICAgX19oYW5kbGVfaXJxX2V2ZW50X3BlcmNwdSsweDEzMy8w
eDU3MAo+ICAgIGhhbmRsZV9pcnFfZXZlbnQrMHhhNC8weDFiMAo+ICAgIGhhbmRsZV9zaW1wbGVf
aXJxKzB4MWM2LzB4MjQwCj4gICAgPyBfX3BmeF92aXJxX2ZuKzB4MTAvMHgxMCBbZ2F0ZV9zdHVi
XQo+ICAgIGhhbmRsZV9pcnFfZGVzYysweDlkLzB4ZDAKPiAgICB2aXJxX2ZuKzB4MWUvMHg1MCBb
Z2F0ZV9zdHViXQo+Cj4gRnJlZSB0aGUgaW50ZXJydXB0IGJlZm9yZSB0aGUgY2xvY2sgaXMgZGlz
YWJsZWQsIHNvIHRoZSBoYW5kbGVyIGNhbm5vdCBydW4gb25jZQo+IHRoZSByZWdpc3RlciB3aW5k
b3cgaXMgZ2F0ZWQuCj4KPiBGaXhlczogZWMxODViMThjMjIzICgibXRkOiBuYW5kOiBDb252ZXJ0
IHRvIHBsYXRmb3JtIHJlbW92ZSBjYWxsYmFjayByZXR1cm5pbmcgdm9pZCIpCj4gQ2M6IHN0YWJs
ZUB2Z2VyLmtlcm5lbC5vcmcKPiBSZXBvcnRlZC1ieTogWXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0
dS5wa3UuZWR1LmNuPgo+IFNpZ25lZC1vZmYtYnk6IFhpbnl1IFdhbmcgPHh5d2FuZzIwMThAcGt1
LmVkdS5jbj4KCltTZXZlcml0eTogTG93XQpEb2VzIHRoZSBGaXhlcyB0YWcgcG9pbnQgdG8gdGhl
IHJpZ2h0IGNvbW1pdD8gIENvbW1pdCBlYzE4NWIxOGMyMjMgKCJtdGQ6Cm5hbmQ6IENvbnZlcnQg
dG8gcGxhdGZvcm0gcmVtb3ZlIGNhbGxiYWNrIHJldHVybmluZyB2b2lkIikgb25seSBjb252ZXJ0
ZWQKbWFydmVsbF9uZmNfcmVtb3ZlKCkgdG8gcmV0dXJuIHZvaWQsIHNvIGF1dG9tYXRlZCBzdGFi
bGUgYmFja3BvcnRzIGNvdWxkIG1pc3MKb2xkZXIgTFRTIGtlcm5lbHMuCgpUaGUgY2xvY2sgZGlz
YWJsZSBiZWZvcmUgZGV2bSBJUlEgdGVhcmRvd24gb3JkZXJpbmcgY2FtZSBmcm9tIGNvbW1pdAow
MmYyNmVjZjhjNzcgKCJtdGQ6IG5hbmQ6IGFkZCByZXdvcmtlZCBNYXJ2ZWxsIE5BTkQgY29udHJv
bGxlciBkcml2ZXIiKS4KU2hvdWxkIHRoaXMgdXNlOgoKRml4ZXM6IDAyZjI2ZWNmOGM3NyAoIm10
ZDogbmFuZDogYWRkIHJld29ya2VkIE1hcnZlbGwgTkFORCBjb250cm9sbGVyIGRyaXZlciIpCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9tYXJ2ZWxsX25hbmQuYyBiL2RyaXZl
cnMvbXRkL25hbmQvcmF3L21hcnZlbGxfbmFuZC5jCj4gaW5kZXggMzIwMzVjOGQ0M2I4OC4uZjY2
ZWYyODRkNTRjNCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9tYXJ2ZWxsX25h
bmQuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L21hcnZlbGxfbmFuZC5jCj4gQEAgLTMw
MzYsNiArMzAzNiw3IEBAIHN0YXRpYyB2b2lkIG1hcnZlbGxfbmZjX3JlbW92ZShzdHJ1Y3QgcGxh
dGZvcm1fZGV2aWNlICpwZGV2KQo+ICAJCWRtYV9yZWxlYXNlX2NoYW5uZWwobmZjLT5kbWFfY2hh
bik7Cj4gIAl9Cj4gIAo+ICsJZGV2bV9mcmVlX2lycSgmcGRldi0+ZGV2LCBwbGF0Zm9ybV9nZXRf
aXJxKHBkZXYsIDApLCBuZmMpOwo+ICAJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKG5mYy0+cmVnX2Ns
ayk7Cj4gIAljbGtfZGlzYWJsZV91bnByZXBhcmUobmZjLT5jb3JlX2Nsayk7Cj4gIH0KCltTZXZl
cml0eTogTWVkaXVtXQpDYW4gcGxhdGZvcm1fZ2V0X2lycSgpIGZhaWwgZHVyaW5nIHRlYXJkb3du
IGFuZCBsZWF2ZSB0aGUgSVJRIGFjdGl2ZSBhY3Jvc3MKY2xrX2Rpc2FibGVfdW5wcmVwYXJlKCk/
CgpPbiBEVCBwbGF0Zm9ybXMsIHBsYXRmb3JtX2dldF9pcnEoKSAtPiBvZl9pcnFfZ2V0KCkgcmV0
dXJucyAtRVBST0JFX0RFRkVSIGlmCnRoZSBwYXJlbnQgSVJRIGRvbWFpbiBpcyBnb25lLiAgUGFz
c2luZyB0aGF0IG5lZ2F0aXZlIGludCBhcyB1bnNpZ25lZCBpbnQgdG8KZGV2bV9mcmVlX2lycSgp
IGZhaWxzIHRvIG1hdGNoIHRoZSBkZXZyZXMgZW50cnksIHRyaWdnZXJzIFdBUk5fT04oKSwgYW5k
CmxlYXZlcyBtYXJ2ZWxsX25mY19pc3IoKSByZWdpc3RlcmVkIHdoaWxlIHRoZSBjbG9ja3MgYXJl
IGRpc2FibGVkLgoKU2VwYXJhdGVseSwgb24gbm9uLURUIGRldmljZXMgd2l0aCBJT1JFU09VUkNF
X0JJVFMgc2V0LCBjYWxsaW5nCnBsYXRmb3JtX2dldF9pcnEoKSBvbiBhIGxpdmUgSVJRIGludm9r
ZXMgaXJxZF9zZXRfdHJpZ2dlcl90eXBlKCkgd2l0aG91dApkZXNjLT5sb2NrLCB3aGljaCBpcyBh
IGRhdGEgcmFjZSBhZ2FpbnN0IGNvbmN1cnJlbnQgaGFuZGxlX2lycV9ldmVudCgpCnVwZGF0ZXMg
dG8gc3RhdGVfdXNlX2FjY2Vzc29ycy4KClNhdmluZyB0aGUgSVJRIG51bWJlciBpbiBzdHJ1Y3Qg
bWFydmVsbF9uZmMgZHVyaW5nIG1hcnZlbGxfbmZjX3Byb2JlKCkgd291bGQKYXZvaWQgY2FsbGlu
ZyBwbGF0Zm9ybV9nZXRfaXJxKCkgaW4gbWFydmVsbF9uZmNfcmVtb3ZlKCkuCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzEzMzhlZmU5LjQx
MmQ5LjFhMjZhNmViMWQ4LkNvcmVtYWlsLnh5d2FuZzIwMThAcGt1LmVkdS5jbj9wYXJ0PTEKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
