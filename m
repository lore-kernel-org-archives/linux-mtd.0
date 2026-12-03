Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA00606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 03:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dbxvzDGj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0JxODAa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=17+C+1931S+clLM9mIxBO5fsplpH7Rl2wSWi5d5XVM0=; b=dbxvzDGj8UPLufXW515NuTP4rh
	eGy2eUBSyZeM2XOcu1d6zKWz9YIU1K3Mwcd1bK8+umD1RMk2U8MSgicyh4kpXaezCJdww6LJPkcYh
	RDC/7bHr02Joq3EWwbpqnidBjNv9oAKtRjRp8rddAG3q1xGgTyuV7ZDhcH2c/G1kxxhqoRFlDvDND
	GiXV4t0OybudFH0el6ZFuBWaoA3d6TdHOoI96obSktv7RkkXwnlgMJImwcHV1r375D0bzE9fipcW/
	rRv0jPbipdGg8l+uRumHZ4tqDCvnH/g6ZTe6zFfe3qnYsbbleMdg4Hs71MUh2sbXhWwk+NLd7QPvo
	rnX6Yy8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxKL-0000000DLUX-0Ghl;
	Thu, 03 Dec 2026 03:17:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxKJ-0000000DLU9-3pDp
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 03:17:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F2F1E61FAA;
	Thu,  3 Dec 2026 03:17:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71E121F000C1;
	Thu,  3 Dec 2026 03:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267862;
	bh=yHgqQh14XnqMfys+1Nrhc4CK1e/7/cabB5GAyVUgvdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0JxODAaYsBiiwx+PeD9K5cPBVmrTGypgJwdwmdjC6L/D2T+OseUnMQJtyFxkgGfn
	 2ljWzB9QbF4mzfd2ELZ8mN/XtUMuout/Zs9e8aOzGwEEqKyA9B7fGJLEVlODhngekV
	 htXjwCII/aJ/DtK39i3k6TuCQkkLXNRxFkDhQmL2YdQxamZRV0Ch4oKCLWdKyqYBW8
	 je6GqQwQyJsr5al1z1YqH3iU75KvWv2xfXUWVdFWMmxz41pI5PdSwBN2IL80pkHyqJ
	 cAxs3mMBhD9N2Ye6dLsuS/YWgt+28lwxqZm4dAHafRyEYzfMHpjo64d+9K22m4uSpG
	 vGnygU1Aiqx6Q==
Message-ID: <sashiko-outbox-247074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 02/13] mtd: mtdswap: Initialise mtdswap_ops with
 a page size variable
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Eric Curtin" <eric.curtin@docker.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261202031647.1690622-3-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
 <20261202031647.1690622-3-ericcurtin17@gmail.com>
Date: Thu, 03 Dec 2026 03:17:42 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogbXRkc3dhcDogYnVp
bGQgZmFpbHVyZSBkdWUgdG8gdW5kZWZpbmVkCiAgREVGSU5FX0dMT0JBTF9QQUdFX1NJWkVfVkFS
KCkKLS0KCmNvbW1pdCBiMTc4NTk2YzhmZjc2MDBiZjNhZDczMjdmYzk4ZWYxZjE2MzUzNDY4CkF1
dGhvcjogRXJpYyBDdXJ0aW4gPGVyaWMuY3VydGluQGRvY2tlci5jb20+CgptdGQ6IG10ZHN3YXA6
IEluaXRpYWxpc2UgbXRkc3dhcF9vcHMgd2l0aCBhIHBhZ2Ugc2l6ZSB2YXJpYWJsZQoKVGhpcyBj
b21taXQgd3JhcHMgdGhlIG10ZHN3YXBfb3BzIGRlZmluaXRpb24gaW4gREVGSU5FX0dMT0JBTF9Q
QUdFX1NJWkVfVkFSKCkKc28gdGhhdCBpdHMgLmJsa3NpemUgZmllbGQgY2FuIGJlIGluaXRpYWxp
emVkIHdoZW4gUEFHRV9TSVpFIGlzIG5vdCBhCmNvbXBpbGUtdGltZSBjb25zdGFudC4KCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210ZHN3YXAuYyBiL2RyaXZlcnMvbXRkL210ZHN3YXAuYwo+
IGluZGV4IDkyZTM4ZWNlODkzMTcuLjhkMzIyMGE5Yzk1OTggMTAwNjQ0Cj4gLS0tIGEvZHJpdmVy
cy9tdGQvbXRkc3dhcC5jCj4gKysrIGIvZHJpdmVycy9tdGQvbXRkc3dhcC5jCj4gQEAgLTE0NzIs
NyArMTQ3Miw3IEBAIHN0YXRpYyB2b2lkIG10ZHN3YXBfcmVtb3ZlX2RldihzdHJ1Y3QgbXRkX2Js
a3RyYW5zX2RldiAqZGV2KQo+ICAJa2ZyZWUoZCk7Cj4gIH0KPiAgCj4gLXN0YXRpYyBzdHJ1Y3Qg
bXRkX2Jsa3RyYW5zX29wcyBtdGRzd2FwX29wcyA9IHsKPiArc3RhdGljIERFRklORV9HTE9CQUxf
UEFHRV9TSVpFX1ZBUihzdHJ1Y3QgbXRkX2Jsa3RyYW5zX29wcywgbXRkc3dhcF9vcHMsIHsKPiAg
CS5uYW1lCQk9ICJtdGRzd2FwIiwKPiAgCS5tYWpvcgkJPSAwLAo+ICAJLnBhcnRfYml0cwk9IDAs
Cj4gQEAgLTE0ODUsNyArMTQ4NSw3IEBAIHN0YXRpYyBzdHJ1Y3QgbXRkX2Jsa3RyYW5zX29wcyBt
dGRzd2FwX29wcyA9IHsKPiAgCS5hZGRfbXRkCT0gbXRkc3dhcF9hZGRfbXRkLAo+ICAJLnJlbW92
ZV9kZXYJPSBtdGRzd2FwX3JlbW92ZV9kZXYsCj4gIAkub3duZXIJCT0gVEhJU19NT0RVTEUsCj4g
LX07Cj4gK30pOwo+ICAKPiAgbW9kdWxlX210ZF9ibGt0cmFucyhtdGRzd2FwX29wcyk7CgpbU2V2
ZXJpdHk6IEhpZ2hdCkRvZXMgdGhpcyBicmVhayB0aGUgYnVpbGQgd2hlbiBDT05GSUdfTVREX1NX
QVAgaXMgZW5hYmxlZD8KREVGSU5FX0dMT0JBTF9QQUdFX1NJWkVfVkFSKCkgaXMgbm90IGRlZmlu
ZWQgYW55d2hlcmUgaW4gdGhlIGtlcm5lbCB0cmVlLCBzbwpjb21waWxpbmcgZHJpdmVycy9tdGQv
bXRkc3dhcC5jIGZhaWxzIGFuZCBsZWF2ZXMgbXRkc3dhcF9vcHMgdW5kZWNsYXJlZCBmb3IKbW9k
dWxlX210ZF9ibGt0cmFucyhtdGRzd2FwX29wcykuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAyMDMxNjQ3LjE2OTA2MjItMS1l
cmljY3VydGluMTdAZ21haWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
