Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897E5606A331
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RWPOJgLk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5C/qCX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=isTxA0NiCyuHpbx46je5x2BN30251GswRnyQ/yRNnnQ=; b=RWPOJgLk4EzmHInErI5sRsnPuC
	Cy2KrQXpqOPvSvO1eHTwk5JH9TOuEclJgLNrgNMgH9UhkWbbu2KSE6tBzsAfzCb0Vi4QJ6Net/6e0
	swh1e+qZ7vvlzmHpz137XlpVoCd4jiH9ye2WsJnErUJ7WzX7dw+DBGzVAfIjDyLcOhWlcEHdSpeXU
	ZPA6aYRh9d3c1s1lfYigASdB85y/uTFrWicM8ndJOXiWFFycJbaf9BbF2kdwkcSN619Y7kTFUjwc1
	fLrUbzIDYVOknx0S8VgMgYhwnibeTL1KY+2t+WX1qf3vprSfZnQX4jT9V8GJGhufn2OUXZHZWhVbP
	yYrHNnGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUuK-00000001yiV-3BoK;
	Fri, 18 Dec 2026 10:09:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUuH-00000001yiD-3OnZ
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:09:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5912341622;
	Fri, 18 Dec 2026 10:09:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35C41F000D9;
	Fri, 18 Dec 2026 10:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588585;
	bh=uMhZNARXA1OZL2bi+o4SOOUVM4gQS4F0k2Soh/PvvjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O5C/qCX6a0SaaIOb0f1Mbjc63h+yfRpzuFetrAPbGVoLc3GUOI/0IPVGbIgRRChHA
	 chxrjxh7RiRn/advNn6c/s8kQAfd9YEMIQOD9AuINYI3Kre9sydw+nyZrAv3LUCaT6
	 iV3Uf8+IJE/xL2xQk1ld/RolttdDmBwpnoKHNBQ1DLFQRjVu1/uP98eIyPzxqFZdj/
	 W1ikDlCYeetsRtUN2kZ0hkCCv8UmifE80oajZrjHoZ9OMPmW4ivIDQ7kc43wtr/A2J
	 lDgT91xOB2pfI1+znNT8aJHHb25ibYBQF75cg9weXPKVf0qSia5rI/J73TZ3rNCApk
	 BuXNYl5xidxYg==
Message-ID: <sashiko-outbox-277260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] mtd: spi-nor: release read lock and yield between
 read chunks
To: "William A. Kennington III" <william@wkennington.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261218095406.4156626-1-william@wkennington.com>
References: <20261218095406.4156626-1-william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:09:44 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBw
ZXItY2h1bmsgUldXIHdha2V1cCBzdG9ybXMgYW5kIGxvY2sgY2h1cm4gaW4KICBzcGlfbm9yX3Jl
YWQoKQotLQoKY29tbWl0IDRkN2NhNGNlODk2Y2E4ZTcwMGQ1NjFlMTVkNWNlMGVhZDgyNTU2YTkK
QXV0aG9yOiBXaWxsaWFtIEEuIEtlbm5pbmd0b24gSUlJIDx3aWxsaWFtQHdrZW5uaW5ndG9uLmNv
bT4KCm10ZDogc3BpLW5vcjogcmVsZWFzZSByZWFkIGxvY2sgYW5kIHlpZWxkIGJldHdlZW4gcmVh
ZCBjaHVua3MKClRoaXMgY29tbWl0IG1vdmVzIHNwaV9ub3JfcHJlcF9hbmRfbG9ja19yZCgpIGFu
ZApzcGlfbm9yX3VubG9ja19hbmRfdW5wcmVwX3JkKCkgaW5zaWRlIHRoZSB3aGlsZSAobGVuKSBs
b29wIGluIHNwaV9ub3JfcmVhZCgpCmFuZCBjYWxscyBjb25kX3Jlc2NoZWQoKSBiZXR3ZWVuIGNo
dW5rcy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jIGIvZHJpdmVy
cy9tdGQvc3BpLW5vci9jb3JlLmMKPiBpbmRleCA5MWUxNDBmNDcyMWFmLi4wNWFhZDcxNzZkMTNi
IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gKysrIGIvZHJpdmVy
cy9tdGQvc3BpLW5vci9jb3JlLmMKClsgLi4uIF0KCj4gQEAgLTIwMDgsNDQgKzIwMDksNDIgQEAg
c3RhdGljIGludCBzcGlfbm9yX3JlYWQoc3RydWN0IG10ZF9pbmZvICptdGQsIGxvZmZfdCBmcm9t
LCBzaXplX3QgbGVuLAo+ICAJCQlzaXplX3QgKnJldGxlbiwgdV9jaGFyICpidWYpCj4gIHsKPiAg
CXN0cnVjdCBzcGlfbm9yICpub3IgPSBtdGRfdG9fc3BpX25vcihtdGQpOwo+IC0JbG9mZl90IGZy
b21fbG9jayA9IGZyb207Cj4gLQlzaXplX3QgbGVuX2xvY2sgPSBsZW47Cj4gIAlzc2l6ZV90IHJl
dDsKPiAgCj4gIAlkZXZfZGJnKG5vci0+ZGV2LCAiZnJvbSAweCUwOHgsIGxlbiAlemRcbiIsICh1
MzIpZnJvbSwgbGVuKTsKPiAgCj4gLQlyZXQgPSBzcGlfbm9yX3ByZXBfYW5kX2xvY2tfcmQobm9y
LCBmcm9tX2xvY2ssIGxlbl9sb2NrKTsKPiAtCWlmIChyZXQpCj4gLQkJcmV0dXJuIHJldDsKPiAt
Cj4gIAl3aGlsZSAobGVuKSB7Cj4gIAkJbG9mZl90IGFkZHIgPSBmcm9tOwo+ICAKPiArCQlyZXQg
PSBzcGlfbm9yX3ByZXBfYW5kX2xvY2tfcmQobm9yLCBmcm9tLCBsZW4pOwo+ICsJCWlmIChyZXQp
Cj4gKwkJCXJldHVybiByZXQ7Cj4gKwo+ICAJCWlmIChub3ItPnJlYWRfcHJvdG8gPT0gU05PUl9Q
Uk9UT184XzhfOF9EVFIpCj4gIAkJCXJldCA9IHNwaV9ub3Jfb2N0YWxfZHRyX3JlYWQobm9yLCBh
ZGRyLCBsZW4sIGJ1Zik7Cj4gIAkJZWxzZQo+ICAJCQlyZXQgPSBzcGlfbm9yX3JlYWRfZGF0YShu
b3IsIGFkZHIsIGxlbiwgYnVmKTsKPiAgCj4gKwkJc3BpX25vcl91bmxvY2tfYW5kX3VucHJlcF9y
ZChub3IsIGZyb20sIGxlbik7Cj4gKwo+ICAJCWlmIChyZXQgPT0gMCkgewo+ICAJCQkvKiBXZSBz
aG91bGRuJ3Qgc2VlIDAtbGVuZ3RoIHJlYWRzICovCj4gLQkJCXJldCA9IC1FSU87Cj4gLQkJCWdv
dG8gcmVhZF9lcnI7Cj4gKwkJCXJldHVybiAtRUlPOwo+ICAJCX0KPiAgCQlpZiAocmV0IDwgMCkK
PiAtCQkJZ290byByZWFkX2VycjsKPiArCQkJcmV0dXJuIHJldDsKPiAgCj4gIAkJV0FSTl9PTihy
ZXQgPiBsZW4pOwo+ICAJCSpyZXRsZW4gKz0gcmV0Owo+ICAJCWJ1ZiArPSByZXQ7Cj4gIAkJZnJv
bSArPSByZXQ7Cj4gIAkJbGVuIC09IHJldDsKPiAtCX0KPiAtCXJldCA9IDA7Cj4gIAo+IC1yZWFk
X2VycjoKPiAtCXNwaV9ub3JfdW5sb2NrX2FuZF91bnByZXBfcmQobm9yLCBmcm9tX2xvY2ssIGxl
bl9sb2NrKTsKPiArCQlpZiAobGVuKQo+ICsJCQljb25kX3Jlc2NoZWQoKTsKPiArCX0KCltTZXZl
cml0eTogTWVkaXVtXQpDYW4gcmVsZWFzaW5nIHRoZSByZWFkIGxvY2sgb24gZXZlcnkgbG9vcCBp
dGVyYXRpb24gY2F1c2Ugd2FrZXVwIHN0b3JtcyBhbmQKZXhjZXNzaXZlIGxvY2sgY2h1cm4gb24g
UldXIGZsYXNoZXMgYW5kIHNtYWxsLUZJRk8gY29udHJvbGxlcnM/CgpUaGUgbG9vcCBjaHVuayBz
aXplIGlzIHNldCBieSBib3VuY2UtYnVmZmVyIG9yIGNvbnRyb2xsZXIgbGltaXRzIHJhdGhlciB0
aGFuCmEgc2NoZWR1bGluZyBxdWFudHVtOiBzcGlfbm9yX3NwaW1lbV9ib3VuY2UoKSBjYXBzIHZt
YWxsb2MgcmVhZHMgdG8KUEFHRV9TSVpFLCBhbmQgY29udHJvbGxlcnMgbGlrZSBpbnRlbF9zcGlf
YWRqdXN0X29wX3NpemUoKSBjYXAgdHJhbnNmZXJzIHRvCjY0IGJ5dGVzLgoKT24gUldXIGZsYXNo
ZXMsIHNwaV9ub3JfdW5sb2NrX2FuZF91bnByZXBfcmQoKSBjYWxscyB3YWtlX3VwKCZub3ItPnJ3
dy53YWl0KQphZnRlciBlYWNoIGNodW5rLiAgU2luY2Ugd2FpdGVycyB1c2Ugbm9uLWV4Y2x1c2l2
ZSB3YWl0X2V2ZW50X2tpbGxhYmxlKCksIGEKcmVhZCBvbiBvbmUgYmFuayB3YWtlcyBldmVyeSBj
YWxsZXIgYmxvY2tlZCBvbiBhIGJ1c3kgYmFuayBvciBhbiBvbmdvaW5nCnByb2dyYW0vZXJhc2Ug
b24gZXZlcnkgY2h1bmssIGV2ZW4gd2hlbiB0aGVpciB3YWl0IGNvbmRpdGlvbiBoYXMgbm90IGNo
YW5nZWQuCgpEdXJpbmcgYSBjb25jdXJyZW50IFJXVyBwcm9ncmFtIG9yIGVyYXNlLApzcGlfbm9y
X3dhaXRfdGlsbF9yZWFkeV93aXRoX3RpbWVvdXQoKSBidXN5LXBvbGxzIHNwaV9ub3JfcmVhZHko
KSAtPgpzcGlfbm9yX3J3d19zdGFydF9yZHN0KCkgb24gbm9yLT5sb2NrLCBzbyBwZXItY2h1bmsg
bG9ja2luZyBhbmQKY29uZF9yZXNjaGVkKCkgYWRkIG11dGV4IGNvbnRlbnRpb24gYW5kIGludGVy
bGVhdmUgc3RhdHVzIHJlYWRzLgoKRXZlbiB3aXRob3V0IHdhaXRlcnMsIGVhY2ggUldXIGNodW5r
IG5vdyBwYXlzIHR3byBub3ItPmxvY2sgY3ljbGVzLCBhbgpJUlEtZGlzYWJsaW5nIHdhaXRxdWV1
ZSBzcGlubG9jayBpbiB3YWtlX3VwKCksIGFuZCBzaXggNjQtYml0IGRpdmlzaW9ucyBpbgpzcGlf
bm9yX2JhbmtzX21hc2soKS4gIEdhdGluZyB0aGUgdW5sb2NrIGFuZCBjb25kX3Jlc2NoZWQoKSBv
biBhIHRpbWUgb3IKYnl0ZS1jb3VudCB0aHJlc2hvbGQgd291bGQgZGVjb3VwbGUgbG9jayBjaHVy
biBmcm9tIGNvbnRyb2xsZXIgY2h1bmsgc2l6ZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE4MDk1NDA2LjQxNTY2MjYtMS13
aWxsaWFtQHdrZW5uaW5ndG9uLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5n
IGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1t
dGQvCg==
