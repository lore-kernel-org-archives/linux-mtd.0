Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA020606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 07:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gW8q1Frc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1EW8X6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7ysydMoPqJ8xiAJ/9dokBc2RS3K6wZfR/Rk2Ffixv4c=; b=gW8q1Frc/K1Z80uBFOP6fI6rK1
	o/OAKxPjXTfCtGvqhRruUyujQnR4gN3HixZcmCbnheOAb9IVZTVEtLYMJTSl4vvzcWUoWXJ5Ayq6c
	w++WnqToOc5EclQaHR24auYGkfSqLRCSwUHWt+e9xad/Jb1ObJ0U+2y0S9iA6VrZLu1vknWFSFEII
	m4arV/tuC0xRTxZ5dYn8HuuS27R3dSDKbMjEYPKjfNLOZ5IMBpU5245YiudTS1hnVHWiq7zt3hdfK
	xGdL5JGtCI2CiHap/BZrAt60T6bgn6su9HUrXSssOr+e7H20u8kjlC7QAiA9Dmk9OP6eY5k8Dcvu6
	SH9WUOZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBzH-0000000B3gm-42VQ;
	Wed, 09 Dec 2026 07:21:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBzG-0000000B3gb-3xwg
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 07:21:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA3A541409;
	Wed,  9 Dec 2026 07:21:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5619C1F0092B;
	Wed,  9 Dec 2026 07:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800874;
	bh=CzldTv3vp2rBZZ6UxDbdJofPAVUGZ+rMZ6LMf0rrn3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E1EW8X6Ge4DBoIm/n6RM/gAcM85a6wa8TSIPaNxM6/NwUy0licA2CiSrk0Ac1lUtc
	 KHOzb6jkKH8ELP1CrTde00AsBlSlln+yxK4qkRGKS+RQJZhlQ4a/KLv1h9Fi+4KRwr
	 y/ahdG9pBiPkixHN4D54AD5MM8SZKtwKVVl2wYRtVoHD6B4nki5RheP08L+/Ob1OsH
	 e8HkrzWuVApJ0BgyPjEFyXpcq5AGyUoDR+byPv2SkO9sq4Q5z7+gldOLr8EF25pdz9
	 R2PBWBhxNwpd5K/xH0q3YFfA5e+In3xEavLIAZBsMfK6G01mV/fkts1beu3Ar1dUuE
	 9i34IRKC1Z+Ww==
Message-ID: <sashiko-outbox-258213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] mtdchar: advance OOB-only requests past the
 pages they transfer
To: "James Hilliard" <james.hilliard1@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>,
 =?utf-8?b?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-2-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
 <20261209-submit-mtdchar-page-chunking-v1-v5-2-bc0f54822071@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:21:13 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkY2hhcjogbWlzc2lu
ZyB1cGZyb250IE9PQiBib3VuZHMgY2hlY2sgYWxsb3dzIHBhcnRpYWwgSS9PCiAgYmVmb3JlIC1F
SU5WQUwKLS0KCmNvbW1pdCA1Mjk4MjhhODZjNTZiMDA2ZTE5N2IyNmQyNjUwZjg3YTA3NmJmOGE1
CkF1dGhvcjogSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+CgptdGRj
aGFyOiBhZHZhbmNlIE9PQi1vbmx5IHJlcXVlc3RzIHBhc3QgdGhlIHBhZ2VzIHRoZXkgdHJhbnNm
ZXIKClRoaXMgY29tbWl0IHVwZGF0ZXMgbXRkY2hhcl93cml0ZV9pb2N0bCgpIGFuZCBtdGRjaGFy
X3JlYWRfaW9jdGwoKSB0byBhZHZhbmNlCnRoZSBmbGFzaCBvZmZzZXQgYnkgdGhlIHBhZ2VzIHRy
YW5zZmVycmVkIGluIGVhY2ggY2h1bmsgZm9yIE9PQi1vbmx5IHJlcXVlc3RzLApyb3VuZGluZyBp
bnRlcm1lZGlhdGUgY2h1bmsgbGVuZ3RocyBkb3duIHRvIGEgcGFnZSBib3VuZGFyeS4KCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210ZGNoYXIuYyBiL2RyaXZlcnMvbXRkL210ZGNoYXIuYwo+
IGluZGV4IGFkOGQ1Y2RiNzllNzkuLmQ4ZGViNDNhYTI3ZWEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVy
cy9tdGQvbXRkY2hhci5jCj4gKysrIGIvZHJpdmVycy9tdGQvbXRkY2hhci5jCgpbIC4uLiBdCgo+
IEBAIC02NjUsNiArNjY2LDE1IEBAIG10ZGNoYXJfd3JpdGVfaW9jdGwoc3RydWN0IG10ZF9pbmZv
ICptdGQsIHN0cnVjdCBtdGRfd3JpdGVfcmVxIF9fdXNlciAqYXJncCkKPiAgCQkgKi8KPiAgCQlh
ZGp1c3Rfb29iX2xlbmd0aChtdGQsIHJlcS5zdGFydCwgJm9wcyk7Cj4gIAo+ICsJCS8qCj4gKwkJ
ICogQW4gT09CLW9ubHkgd3JpdGUgYWR2YW5jZXMgYnkgdGhlIHBhZ2VzIHdob3NlIE9PQiBpdCB3
cm90ZSwKPiArCQkgKiBzbyBlbmQgb25lIHRoYXQgZG9lcyBub3QgY29tcGxldGUgdGhlIHJlcXVl
c3Qgb24gYSBwYWdlCj4gKwkJICogYm91bmRhcnkuIExlYXZlIG1vZGVzIHdpdGhvdXQgT09CIGJ5
dGVzIGZvciBtdGRfd3JpdGVfb29iKCkKPiArCQkgKiB0byByZWplY3QuCj4gKwkJICovCj4gKwkJ
aWYgKCF1c3JfZGF0YSAmJiBvcHMub29ibGVuIDwgcmVxLm9vYmxlbiAmJiBvb2JfcGVyX3BhZ2Up
Cj4gKwkJCW9wcy5vb2JsZW4gPSByb3VuZGRvd24ob3BzLm9vYmxlbiwgb29iX3Blcl9wYWdlKTsK
PiArCj4gIAkJaWYgKGNvcHlfZnJvbV91c2VyKGRhdGJ1ZiwgdXNyX2RhdGEsIG9wcy5sZW4pIHx8
Cj4gIAkJICAgIGNvcHlfZnJvbV91c2VyKG9vYmJ1ZiwgdXNyX29vYiwgb3BzLm9vYmxlbikpIHsK
PiAgCQkJcmV0ID0gLUVGQVVMVDsKPiBAQCAtNjc1LDcgKzY4NSwxMCBAQCBtdGRjaGFyX3dyaXRl
X2lvY3RsKHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBzdHJ1Y3QgbXRkX3dyaXRlX3JlcSBfX3VzZXIg
KmFyZ3ApCj4gIAkJaWYgKHJldCkKPiAgCQkJYnJlYWs7Cj4gIAo+IC0JCXJlcS5zdGFydCArPSBv
cHMucmV0bGVuOwo+ICsJCWlmICh1c3JfZGF0YSkKPiArCQkJcmVxLnN0YXJ0ICs9IG9wcy5yZXRs
ZW47Cj4gKwkJZWxzZQo+ICsJCQlyZXEuc3RhcnQgKz0gKHU2NCkob3BzLm9vYnJldGxlbiAvIG9v
Yl9wZXJfcGFnZSkgKiBtdGQtPndyaXRlc2l6ZTsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gYW4g
b3V0LW9mLWJvdW5kcyByZXEub29ibGVuIG5vdyBwcm9ncmFtIGZsYXNoIHBhZ2VzIGJlZm9yZQpt
dGRfY2hlY2tfb29iX29wcygpIHJlamVjdHMgdGhlIHJlcXVlc3Qgd2l0aCAtRUlOVkFMPwoKbXRk
Y2hhcl93cml0ZV9pb2N0bCgpIGNoZWNrcyByZXEuc3RhcnQgKyByZXEubGVuIGFnYWluc3QgbXRk
LT5zaXplIGJlZm9yZQp0aGUgbG9vcCwgYnV0IHJlbGllcyBvbiBtdGRfY2hlY2tfb29iX29wcygp
IHRvIGJvdW5kcy1jaGVjayBvcHMub29ibGVuIHBlcgpjaHVuay4gIFdoZW4gb29iX3Blcl9wYWdl
IGRvZXMgbm90IGRpdmlkZSBtdGQtPmVyYXNlc2l6ZSBhbmQgcm91bmRkb3duKCkKc2hyaW5rcyB0
aGUgZmlyc3QgY2h1bmsgaW50byBib3VuZHMsIHRoYXQgY2h1bmsgbm93IHBhc3NlcyB2YWxpZGF0
aW9uLgoKQWR2YW5jaW5nIHJlcS5zdGFydCB0aGVuIGxldHMgTUVNV1JJVEUgcHJvZ3JhbSBhbGwg
cmVtYWluaW5nIGluLWJvdW5kcwpwYWdlcyB1cCB0byBtdGQtPnNpemUgYmVmb3JlIGEgbGF0ZXIg
Y2h1bmsgZmFpbHMgd2l0aCAtRUlOVkFMLCBsZWF2aW5nCmZsYXNoIG1vZGlmaWVkIHdpdGggbm8g
aW5kaWNhdGlvbiB0byB1c2Vyc3BhY2UuCgptdGRjaGFyX3JlYWRfaW9jdGwoKSBoYXMgdGhlIHNh
bWUgaXNzdWUgZm9yIGJvdGggT09CLW9ubHkgcmVhZHMgYW5kCmNvbWJpbmVkIHJlYWRzIGNsYW1w
ZWQgYnkgYWRqdXN0X29vYl9sZW5ndGgoKSwgY29weWluZyBwYXJ0aWFsIGRhdGEgYW5kCnVwZGF0
aW5nIHJlcS5lY2Nfc3RhdHMgYmVmb3JlIHJldHVybmluZyAtRUlOVkFMLgoKVmFsaWRhdGluZyB0
b3RhbCByZXEub29ibGVuIGFnYWluc3QgdGhlIHJlbWFpbmluZyBPT0IgY2FwYWNpdHkgYmVmb3Jl
IHRoZQpsb29wIHdvdWxkIHByZXNlcnZlIGF0b21pYyByZWplY3Rpb24gaW4gYm90aCBpb2N0bHMu
CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0
LzIwMjYxMjA5LXN1Ym1pdC1tdGRjaGFyLXBhZ2UtY2h1bmtpbmctdjEtdjUtMC1iYzBmNTQ4MjIw
NzFAZ21haWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
