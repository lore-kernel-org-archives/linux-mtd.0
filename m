Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094CA606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 13:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=apXChJGs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eksPI9jR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZbHkEiA1W/9HIXdvP8olO6BXEEui/5n128RhuJ13ccM=; b=apXChJGsEOPyH2M+uVeiNBekRF
	FxcP4KZinnweMxFIdXe7n/GxeTaKF7ZlfkC60nlVnYP+pFUIUa5CXKAoQAcOK2/JCZiXJHkcLT21G
	LDGv85RwpO1GGYNLhT8MohA0ZUyIo3jOS6DlYzKm5drR0IlPrdtHAQJJhTOquTFN+gOrPqIzKMY+M
	0m/Qp5wszFw4jCmsiN0IPP2skVl2+TtBxXJmdHHQ2RWTmFnet4bzW6Ns98QYnoVL4bhApOZd/GdcO
	4zzgyKvclRb1e3AqrDOLFSVXRX6N5U1ATJOJZrXd73bmHo8DuUKBh2zPkoHz2TVORdmmeFF66HqY9
	q9ILAn/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNJJ-000000037nO-37d4;
	Sat, 12 Dec 2026 13:38:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcNJI-000000037nI-2ryE
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 13:38:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7E1845623;
	Sat, 12 Dec 2026 13:38:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6541F00936;
	Sat, 12 Dec 2026 13:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082727;
	bh=2XtDi9KpcKrMbS0XTNE9WcejNjrdnbu52Q+pkdkXiag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eksPI9jR3S7TdcwkTHnrctzNAUjr4HcO59HzF9kYnZNMbY2FFPqCxXcSrXV5vwCIS
	 edPeT4FMqAJLGe2MTooQRo7zqYmgH5PVak1WBN3RergG8MJ+/Fexk0Densq59t8Q9b
	 hMx82gKkEH+FTcsBVIeRM7sT5Lhvp8Dc3RjsEtD2gn8j3um4Rf3QZ+XWNLnYhtQ3/c
	 7+gK/MSaot0nL5/kQK5XIeco+7Dtjv2PJZa3lYtD92/LQnBvVlMc+lsyi09U+AQrmM
	 +uKV4fKBSvXSG4he6ZGFXOpEFwj1QWpJSQeSBBRD/zdkBuc5EctGRD9pNIBDSllbG9
	 HxhIDF7sJNcNA==
Message-ID: <sashiko-outbox-265599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: rawnand: mxic: free the IRQ before disabling the
 clocks
To: "Xinyu Wang" <xywang2018@pku.edu.cn>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
Cc: yuanfuxie@stu.pku.edu.cn
In-Reply-To: <68a590bd.412e1.1a26a711d0c.Coremail.xywang2018@pku.edu.cn>
References: <68a590bd.412e1.1a26a711d0c.Coremail.xywang2018@pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 13:38:47 +0000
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
bXhpYzogdW5jaGVja2VkIHBsYXRmb3JtX2dldF9pcnEoKSBwYXNzZWQgdG8KICBkZXZtX2ZyZWVf
aXJxKCkKLSBbTG93XSBtdGQ6IHJhd25hbmQ6IG14aWM6IEZpeGVzIHRyYWlsZXIgY2l0ZXMgd3Jv
bmcgY29tbWl0CiAgZWMxODViMThjMjIzCi0tCgpjb21taXQgZTE3ZWIwYTRmY2MxMWNjYWEyYzI3
MDEwYmNmODM1YmE2OGYyMjgzZgpBdXRob3I6IFhpbnl1IFdhbmcgPHh5d2FuZzIwMThAcGt1LmVk
dS5jbj4KCj4gbXRkOiByYXduYW5kOiBteGljOiBmcmVlIHRoZSBJUlEgYmVmb3JlIGRpc2FibGlu
ZyB0aGUgY2xvY2tzCj4KPiBteGljX25mY19yZW1vdmUoKSBkaXNhYmxlcyB0aGUgTkFORCBjb250
cm9sbGVyIGNsb2NrcyB3aGlsZSB0aGUgaW50ZXJydXB0Cj4gcmVxdWVzdGVkIGJ5IGRldm1fcmVx
dWVzdF9pcnEoKSBpbiBteGljX25mY19wcm9iZSgpIGlzIHN0aWxsIGluc3RhbGxlZC4gIFRoZQo+
IGRldnJlcyBhY3Rpb24gdGhhdCBmcmVlcyB0aGUgaW50ZXJydXB0IHJ1bnMgb25seSBhZnRlciBy
ZW1vdmUoKSByZXR1cm5zOyBhbgo+IGludGVycnVwdCBpbiB0aGF0IHdpbmRvdyBlbnRlcnMgbXhp
Y19uZmNfaXNyKCkgYW5kIHJlYWRzIElOVF9TVFMgd2l0aCB0aGUKPiBjbG9ja3MgZ2F0ZWQuCj4K
PiBPbiBhIHJlYWwgU29DIHRoZSBnYXRlZCBibG9jayBhYm9ydHMgdGhlIGFjY2Vzcy4gIEluIHRo
ZSB0ZXN0IGVudmlyb25tZW50IHRoZQo+IGNsb2NrIGdhdGUgaXMgbW9kZWxsZWQgYnkgbWFraW5n
IHRoZSBkcml2ZXIncyBpb3JlbWFwKCllZCByZWdpc3RlciB3aW5kb3cKPiBub24tcHJlc2VudCB3
aGlsZSB0aGUgY2xvY2sgaXMgZGlzYWJsZWQ7IHRoZSBhY2Nlc3MgdGhlbiBmYXVsdHMgaW4gdGhl
IGRyaXZlcjoKPgo+ICAgQlVHOiB1bmFibGUgdG8gaGFuZGxlIHBhZ2UgZmF1bHQgZm9yIGFkZHJl
c3M6IGZmZmZjOTAwMDAxOTcwMDQKPiAgICNQRjogc3VwZXJ2aXNvciByZWFkIGFjY2VzcyBpbiBr
ZXJuZWwgbW9kZQo+ICAgI1BGOiBlcnJvcl9jb2RlKDB4MDAwMCkgLSBub3QtcHJlc2VudCBwYWdl
Cj4gICBPb3BzOiBPb3BzOiAwMDAwIFsjMV0gU01QIEtBU0FOIE5PUFRJCj4gICBSSVA6IDAwMTA6
bXhpY19uZmNfaXNyKzB4MmIvMHg2MCBbbXhpY19uYW5kXQo+ICAgQ2FsbCBUcmFjZToKPiAgICA8
SVJRPgo+ICAgIF9faGFuZGxlX2lycV9ldmVudF9wZXJjcHUrMHgxMzMvMHg1NzAKPiAgICBoYW5k
bGVfaXJxX2V2ZW50KzB4YTQvMHgxYjAKPiAgICBoYW5kbGVfc2ltcGxlX2lycSsweDFjNi8weDI0
MAo+ICAgID8gX19wZnhfdmlycV9mbisweDEwLzB4MTAgW2dhdGVfc3R1Yl0KPiAgICBoYW5kbGVf
aXJxX2Rlc2MrMHg5ZC8weGQwCj4gICAgdmlycV9mbisweDI4LzB4NzAgW2dhdGVfc3R1Yl0KPgo+
IEZyZWUgdGhlIGludGVycnVwdCBiZWZvcmUgdGhlIGNsb2NrcyBhcmUgZGlzYWJsZWQsIHNvIHRo
ZSBoYW5kbGVyIGNhbm5vdCBydW4KPiBvbmNlIHRoZSByZWdpc3RlciB3aW5kb3cgaXMgZ2F0ZWQu
Cj4KPiBGaXhlczogZWMxODViMThjMjIzICgibXRkOiBuYW5kOiBDb252ZXJ0IHRvIHBsYXRmb3Jt
IHJlbW92ZSBjYWxsYmFjayByZXR1cm5pbmcgdm9pZCIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5l
bC5vcmcKPiBSZXBvcnRlZC1ieTogWXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNu
Pgo+IFNpZ25lZC1vZmYtYnk6IFhpbnl1IFdhbmcgPHh5d2FuZzIwMThAcGt1LmVkdS5jbj4KCltT
ZXZlcml0eTogTG93XQpEb2VzIHRoZSBGaXhlcyB0YWcgcG9pbnQgdG8gdGhlIHJpZ2h0IGNvbW1p
dD8gIENvbW1pdCBlYzE4NWIxOGMyMjMgKCJtdGQ6Cm5hbmQ6IENvbnZlcnQgdG8gcGxhdGZvcm0g
cmVtb3ZlIGNhbGxiYWNrIHJldHVybmluZyB2b2lkIikgb25seSBjaGFuZ2VkCm14aWNfbmZjX3Jl
bW92ZSgpIHRvIHJldHVybiB2b2lkLCBzbyBjaXRpbmcgaXQga2VlcHMgc3RhYmxlIHRvb2xpbmcg
ZnJvbQpiYWNrcG9ydGluZyB0aGlzIGZpeCB0byBvbGRlciBMVFMgdHJlZXMuCgpUaGUgb3JkZXJp
bmcgYnVnIGhhcyBleGlzdGVkIHNpbmNlIHRoZSBkcml2ZXIgd2FzIGludHJvZHVjZWQ6CgpGaXhl
czogNzM4YjBjYTU1ZjRmICgibXRkOiByYXduYW5kOiBBZGQgTWFjcm9uaXggcmF3IE5BTkQgY29u
dHJvbGxlciBkcml2ZXIiKQoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvbXhp
Y19uYW5kLmMgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9teGljX25hbmQuYwo+IGluZGV4IGYwNzc3
MGY5YTQyNDIuLmI0NGRhYmU0YjY3NGQgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvbmFuZC9y
YXcvbXhpY19uYW5kLmMKPiArKysgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9teGljX25hbmQuYwo+
IEBAIC01NjIsNiArNTYyLDcgQEAgc3RhdGljIHZvaWQgbXhpY19uZmNfcmVtb3ZlKHN0cnVjdCBw
bGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gIAlXQVJOX09OKHJldCk7Cj4gIAluYW5kX2NsZWFudXAo
Y2hpcCk7Cj4gIAo+ICsJZGV2bV9mcmVlX2lycSgmcGRldi0+ZGV2LCBwbGF0Zm9ybV9nZXRfaXJx
KHBkZXYsIDApLCBuZmMpOwo+ICAJbXhpY19uZmNfY2xrX2Rpc2FibGUobmZjKTsKPiAgfQoKW1Nl
dmVyaXR5OiBNZWRpdW1dCkNhbiBwbGF0Zm9ybV9nZXRfaXJxKHBkZXYsIDApIGZhaWwgaGVyZSBh
bmQgcGFzcyBhIG5lZ2F0aXZlIGVycm5vIHRvCmRldm1fZnJlZV9pcnEoKT8KCklmIHRoZSBwYXJl
bnQgSVJRIGRvbWFpbiBpcyBnb25lIGR1cmluZyB0ZWFyZG93biwgcGxhdGZvcm1fZ2V0X2lycSgp
IC0+Cm9mX2lycV9nZXQoKSBjYW4gcmV0dXJuIC1FUFJPQkVfREVGRVIgKGNhbGxpbmcgZGV2X2Vy
cl9wcm9iZSgpIGluIHJlbW92ZQpjb250ZXh0KS4gIENhc3QgdG8gdW5zaWduZWQgaW50LCB0aGF0
IGZhaWxzIHRvIG1hdGNoIGluIGRldm1fZnJlZV9pcnEoKSwKdHJpZ2dlcnMgV0FSTl9PTigpLCBh
bmQgbGVhdmVzIHRoZSBJUlEgYWN0aXZlIGFjcm9zcyBjbG9jayBkaXNhYmxlLgoKU2F2aW5nIHRo
ZSB2YWxpZGF0ZWQgaXJxIGZyb20gbXhpY19uZmNfcHJvYmUoKSBpbiBzdHJ1Y3QgbXhpY19uYW5k
X2N0bHIKYXZvaWRzIHJlLXF1ZXJ5aW5nIGl0IGluIG14aWNfbmZjX3JlbW92ZSgpIGFuZCBlbnN1
cmVzIHRoZSByZXF1ZXN0ZWQgSVJRCmlzIGZyZWVkLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC82OGE1OTBiZC40MTJlMS4xYTI2YTcxMWQw
Yy5Db3JlbWFpbC54eXdhbmcyMDE4QHBrdS5lZHUuY24/cGFydD0xCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Np
b24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtbXRkLwo=
