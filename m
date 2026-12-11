Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AC3606A327
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 00:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ykXAzjvm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPiVMxBv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kPPt72fhIxQVJW7HYjRfqYrBRQTxvV3cJ1JEyrXlHfA=; b=ykXAzjvm96Pjfcm27n3A6j4sVs
	G891ZacuQoPnxqOcKarZN3JGr7P7iCs1Vur/yV6AsnemYDxju76D9HXlDcXKPtc1KSeVmQJF2lgEj
	QFt9JgllniU1fRpfHCJ+F3e7F1qvQ0p7ZEpWx8aaWmstyCDGEoa/4v7bXR2m0ii3CNkTidjj5VkmG
	Oo4JOV7MAfLasqqFDvTmt0UxV9tJtjXyLHaiuvwYJpvA+mZecVgrLGIECkNFpeK0VqPzmkmmCzQFk
	K1n7cbki1CW6ZkXVNbJBT7v6e/BSj7XSAVFnXQZ2575UOAtUGPacH33gJnDDqdl/5L4MMM70PQ0UT
	NV+f5Lkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbopL-0000000Gwjm-1663;
	Fri, 11 Dec 2026 00:49:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbopK-0000000Gwjg-2eNz
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 00:49:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 257FB4195A;
	Fri, 11 Dec 2026 00:49:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5AC31F0092B;
	Fri, 11 Dec 2026 00:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950173;
	bh=/f7aXhgHBpr6cC1iJWewIS7P6GUOUlhrc3gP6EjUPY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bPiVMxBvbMMPg0npFMXOmphEmbnQ36HIeejmWJ3K6hSmxJts/uO3XYl30Qg4N8Hcd
	 F/1EeqX/U7izZD3Xl4+qABRbp+01E7LhJzyxdXquePdXxd5x/YnzK2/jd2Bh8kCuqc
	 DddIt1Mw8qmIOZizAtgLHwXn/0vj1RSs+i1rfWvwtROPvCxvfGI+GxptuYeCwQ+Nyl
	 OquQNFBZkQpWm44GrirBJS2j22vWqlukU+LHGogKpHhSYN+T0qXzii6brnQFwLTEU1
	 HdNRbuNF7y4xSWTqqgBOvO/M9XYoOU0A6HAyQRSJySC50xzzdfTwChqqGu+VSibQJG
	 2Db4OD05JwhnA==
Message-ID: <sashiko-outbox-262271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] mtd: spi-nor: erase by die only when the dice split
 the flash evenly
To: "Eric Yun Lin Chiang" <ericyunlinchiang@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Tudor Ambarus" <tudor.ambarus@linaro.org>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261211003619.178630-4-ericyunlinchiang@gmail.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
 <20261211003619.178630-4-ericyunlinchiang@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:49:32 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiB1
MzIgbGVuIHRydW5jYXRpb24gaW4gc3BpX25vcl9lcmFzZSgpCiAgdW5kZXJmbG93cyBkaWUgZXJh
c2UgbG9vcAotLQoKY29tbWl0IGU2NTZkYTU1ZTJkN2NhZjk5NDYzMjlmNTBiNjY3NjFjYmI0ZmQz
Y2IKQXV0aG9yOiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hpYW5nQGdtYWlsLmNv
bT4KCm10ZDogc3BpLW5vcjogZXJhc2UgYnkgZGllIG9ubHkgd2hlbiB0aGUgZGljZSBzcGxpdCB0
aGUgZmxhc2ggZXZlbmx5CgpUaGlzIGNvbW1pdCByZXN0cmljdHMgZGllIGVyYXNlIGluIHNwaV9u
b3JfZXJhc2UoKSB0byBjYXNlcyB3aGVyZSBuX2RpY2UKZXZlbmx5IGRpdmlkZXMgbXRkLT5zaXpl
IGFuZCwgZm9yIHBhcnRpYWwgZXJhc2VzLCBkaWVfc2l6ZSBpcyBhIHBvd2VyIG9mCnR3bywgZmFs
bGluZyBiYWNrIHRvIHNlY3RvciBlcmFzZSBvdGhlcndpc2UuCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL210ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gaW5k
ZXggYzhhYWM4ZGEwZmVhMi4uNjc4MDQ2MzNiOTU1YyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210
ZC9zcGktbm9yL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCgpbIC4u
LiBdCgo+IEBAIC0xNzE2LDcgKzE3MTcsNyBAQCBzdGF0aWMgaW50IHNwaV9ub3JfZXJhc2Uoc3Ry
dWN0IG10ZF9pbmZvICptdGQsIHN0cnVjdCBlcmFzZV9pbmZvICppbnN0cikKPiAgCXN0cnVjdCBz
cGlfbm9yICpub3IgPSBtdGRfdG9fc3BpX25vcihtdGQpOwo+ICAJdTggbl9kaWNlID0gbm9yLT5w
YXJhbXMtPm5fZGljZTsKPiAgCWJvb2wgbXVsdGlfZGllX2VyYXNlID0gZmFsc2U7Cj4gLQl1MzIg
YWRkciwgbGVuLCByZW07Cj4gKwl1MzIgYWRkciwgbGVuLCByZW0sIGRpY2VfcmVtOwo+ICAJc2l6
ZV90IGRpZV9zaXplOwo+ICAJaW50IHJldDsKPiAgCj4gQEAgLTE3MzIsMjAgKzE3MzMsMjUgQEAg
c3RhdGljIGludCBzcGlfbm9yX2VyYXNlKHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBzdHJ1Y3QgZXJh
c2VfaW5mbyAqaW5zdHIpCj4gIAlhZGRyID0gaW5zdHItPmFkZHI7Cj4gIAlsZW4gPSBpbnN0ci0+
bGVuOwo+ICAKPiAtCWlmIChuX2RpY2UpIHsKPiAtCQlkaWVfc2l6ZSA9IGRpdl91NjQobXRkLT5z
aXplLCBuX2RpY2UpOwo+IC0JCWlmICghKGxlbiAmIChkaWVfc2l6ZSAtIDEpKSAmJiAhKGFkZHIg
JiAoZGllX3NpemUgLSAxKSkpCj4gLQkJCW11bHRpX2RpZV9lcmFzZSA9IHRydWU7Cj4gLQl9IGVs
c2Ugewo+IC0JCWRpZV9zaXplID0gbXRkLT5zaXplOwo+IC0JfQo+ICsJLyoKPiArCSAqIEVyYXNp
bmcgYnkgZGllIG5lZWRzIHRoZSBmbGFzaCB0byBzcGxpdCBpbnRvIG5fZGljZSBlcXVhbCBwYXJ0
cywgYW5kCj4gKwkgKiB0aGUgYWxpZ25tZW50IHRlc3QgbmVlZHMgYSBwb3dlci1vZi10d28gZGll
IHNpemUuIE5laXRoZXIgaXMKPiArCSAqIGd1YXJhbnRlZWQ6IHRoZSBkZW5zaXR5IGFuZCB0aGUg
ZGllIGNvdW50IG1heSBjb21lIGZyb20gU0ZEUC4KPiArCSAqLwo+ICsJZGllX3NpemUgPSBtdGQt
PnNpemU7Cj4gKwlkaWNlX3JlbSA9IDA7Cj4gKwlpZiAobl9kaWNlKQo+ICsJCWRpZV9zaXplID0g
ZGl2X3U2NF9yZW0obXRkLT5zaXplLCBuX2RpY2UsICZkaWNlX3JlbSk7Cj4gKwlpZiAoIWRpY2Vf
cmVtICYmIGlzX3Bvd2VyX29mXzIoZGllX3NpemUpICYmCj4gKwkgICAgIShsZW4gJiAoZGllX3Np
emUgLSAxKSkgJiYgIShhZGRyICYgKGRpZV9zaXplIC0gMSkpKQo+ICsJCW11bHRpX2RpZV9lcmFz
ZSA9IHRydWU7Cj4gIAo+ICAJcmV0ID0gc3BpX25vcl9wcmVwX2FuZF9sb2NrX3BlKG5vciwgaW5z
dHItPmFkZHIsIGluc3RyLT5sZW4pOwo+ICAJaWYgKHJldCkKPiAgCQlyZXR1cm4gcmV0Owo+ICAK
PiAgCS8qIGNoaXAgKGRpZSkgZXJhc2U/ICovCj4gLQlpZiAobGVuID09IG10ZC0+c2l6ZSB8fCBt
dWx0aV9kaWVfZXJhc2UpIHsKPiArCWlmICgobGVuID09IG10ZC0+c2l6ZSAmJiAhZGljZV9yZW0p
IHx8IG11bHRpX2RpZV9lcmFzZSkgewo+ICAJCXJldCA9IHNwaV9ub3JfZXJhc2VfZGljZShub3Is
IGFkZHIsIGxlbiwgZGllX3NpemUpOwo+ICAJCWlmIChyZXQpCj4gIAkJCWdvdG8gZXJhc2VfZXJy
OwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBtb3ZpbmcgdGhlIGFsaWdubWVudCBjaGVjayBvdXRz
aWRlIGlmIChuX2RpY2UpIGNhdXNlCnNwaV9ub3JfZXJhc2VfZGljZSgpIHRvIHVuZGVyZmxvdyBs
ZW4gd2hlbiBpbnN0ci0+bGVuIHRydW5jYXRlcyB0byB6ZXJvPwoKc3BpX25vcl9wYXJzZV9iZnB0
KCkgYWNjZXB0cyBTRkRQIEJGUFQgZHdvcmQgMiBkZW5zaXRpZXMgb2YgNCBHaUIgb3IKbW9yZSwg
YW5kIE1FTUVSQVNFNjQgaW4gbXRkY2hhcl9pb2N0bCgpIHBhc3NlcyBhIDY0LWJpdCBsZW5ndGgg
aW50bwpzcGlfbm9yX2VyYXNlKCkuICBBc3NpZ25pbmcgYSA0IEdpQiBpbnN0ci0+bGVuIHRvIHUz
MiBsZW4gdHJ1bmNhdGVzIGxlbgp0byAwIChhbmQgaW5zdHItPmFkZHIgPj0gNCBHaUIgaXMgdHJ1
bmNhdGVkIGFzIHdlbGwpLgoKUHJldmlvdXNseSwgbXVsdGlfZGllX2VyYXNlIHN0YXllZCBmYWxz
ZSB3aGVuIG5fZGljZSB3YXMgMCBhbmQKbGVuID09IG10ZC0+c2l6ZSB3YXMgZmFsc2UuICBXaXRo
IHRoZSBjaGVjayBub3cgcnVubmluZyBmb3Igbl9kaWNlID09IDAsCiEobGVuICYgKGRpZV9zaXpl
IC0gMSkpIHBhc3NlcyBmb3IgbGVuID09IDAgYW5kIGVudGVycwpzcGlfbm9yX2VyYXNlX2RpY2Uo
KSB3aXRoIGxlbiA9PSAwLgoKQmVjYXVzZSBzcGlfbm9yX2VyYXNlX2RpY2UoKSBkZWNyZW1lbnRz
IHVuc2lnbmVkIHNpemVfdCBsZW4gYnkgZGllX3NpemUKaW4gYSBwb3N0LXRlc3RlZCBkby13aGls
ZSBsb29wLCBsZW4gdW5kZXJmbG93cyBvbiB0aGUgZmlyc3QgaXRlcmF0aW9uCmFuZCBpc3N1ZXMg
YmlsbGlvbnMgb2YgZXJhc2UgY29tbWFuZHMgcGFzdCB0aGUgZW5kIG9mIHRoZSBmbGFzaCB3aGls
ZQpob2xkaW5nIG5vci0+bG9jayAob3IgUldXIGV4Y2x1c2lvbikgdW50aWwgdGhlIGNvbnRyb2xs
ZXIgZXJyb3JzIG91dC4KClVzaW5nIDY0LWJpdCB0eXBlcyBmb3IgYWRkciwgbGVuLCBhbmQgZGll
X3NpemUgKG9yIGNoZWNraW5nIGxlbiAhPSAwKQp3b3VsZCBhdm9pZCB0aGUgdHJ1bmNhdGlvbiBh
bmQgdW5kZXJmbG93LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIxMTAwMzYxOS4xNzg2MzAtMS1lcmljeXVubGluY2hpYW5nQGdt
YWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
