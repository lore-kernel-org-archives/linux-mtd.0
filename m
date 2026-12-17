Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A279606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 02:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kKDDdXMY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNNTnoOd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qx5Ww5rLRdfvQZxoxl5z7vg3lsB6gx93H9qOATWCqp0=; b=kKDDdXMYkN+A32P1fh44rs/OZH
	TH8iB56TjUoVowZ0Dl/lNWjKraaLiAqzBmIP3wZp1OK5PZFvYhymDSFEx2gzLAS3aIrPS5kYIglFe
	XVvW5WhB8aXjPWu+JW2ayllY7qrVJuBF3/xPMevJzaasCQnWCg3vkNBqNwSMc2Ch0d9fRimVEbDNe
	8w71UdApvLpEOKEW6lCCPWUE2CmB8iEwL53mBPkp+EtSKESPAj+ksc2XgFqHAMzJPngEuWMb5KQ5g
	fWWNQiEDglUwE67pW9IgF4ms/i7BXGyifbgv9WDu3uV5ayRBMDe+WOFQwC0PtMooDs2SJt4ZS+O4a
	xwoUtG9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1er-0000000FbDV-47dX;
	Thu, 17 Dec 2026 02:55:53 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1eq-0000000FbDN-2Y1p
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 02:55:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BBC0D4079C;
	Thu, 17 Dec 2026 02:55:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B9461F00936;
	Thu, 17 Dec 2026 02:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476151;
	bh=eJCjrP+FUgXMvGQZHYGAEpKaKXRlGK7Kijki87C/r9g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mNNTnoOdp1e1wtCRXu1CUBgznx/ruOkE5W/QD607hUju4hR+DsxCG35QSA6q/Pwtd
	 pvD9sdhmIYAK4SIdhAYHensky2krnHZKOfptnRhwt1byvLXXegWM8XAN3tq7mut8r4
	 aSQZl59b3kPhEC3bkyxdCtUCifVe9uowfr6L8wAzxb6oO+iGJxnfIS1ZgzlZ3slnmM
	 7VcP/D0l6P8z+zT50urwkc2hDrsnqG//z6RK2tsB3wa6cF1BbrjQJzLc83MhdI3hNj
	 XaJq95jL0ftabC3HD+BE0jjTHmkDj0AZcnlqtDpI1upOjHC9oI1LtkpK2kAyJZMgPJ
	 q6jpT7Qi/8UAg==
Message-ID: <sashiko-outbox-274386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] jffs2: skip inode cache deletion when xattr refs are
 present
To: "Tristan Madani" <tristmd@gmail.com>, "David Woodhouse" <dwmw2@infradead.org>, "Richard
 Weinberger" <richard@nod.at>
Cc: "KaiGai Kohei" <kaigai@ak.jp.nec.com>, "Md Haris Iqbal" <haris.iqbal@linux.dev>, linux-mtd@lists.infradead.org, syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com, "Tristan
 Madani" <tristan@talencesecurity.com>
In-Reply-To: <20261217024122.3982295-1-tristmd@gmail.com>
References: <20261217024122.3982295-1-tristmd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 02:55:50 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gamZmczI6IHVubG9ja2VkIGlj
LT54cmVmIHJlYWQgaW4gamZmczJfaWNfaGFzX3hyZWZzKCkKLS0KCmNvbW1pdCAyZTE2ZDA5OWZj
MTY3MTUwY2NiOTY3Mzg0NWMwMjUwMjNkNTExZDcxCkF1dGhvcjogVHJpc3RhbiBNYWRhbmkgPHRy
aXN0YW5AdGFsZW5jZXNlY3VyaXR5LmNvbT4KCmpmZnMyOiBza2lwIGlub2RlIGNhY2hlIGRlbGV0
aW9uIHdoZW4geGF0dHIgcmVmcyBhcmUgcHJlc2VudAoKVGhpcyBjb21taXQgYWRkcyBhIGpmZnMy
X2ljX2hhc194cmVmcygpIGhlbHBlciBhbmQgdXNlcyBpdCBpbgpqZmZzMl9kb19jbGVhcl9pbm9k
ZSgpIHRvIHNraXAgamZmczJfZGVsX2lub19jYWNoZSgpIHdoZW4gdGhlIGlub2RlIGNhY2hlCnN0
aWxsIGhhcyB4YXR0ciByZWZlcmVuY2VzIGF0dGFjaGVkLgoKPiBkaWZmIC0tZ2l0IGEvZnMvamZm
czIvcmVhZGlub2RlLmMgYi9mcy9qZmZzMi9yZWFkaW5vZGUuYwo+IGluZGV4IDFjYWFiZmY5ZGM5
MTAuLjU1MTY3NzkyNzAyNTUgMTAwNjQ0Cj4gLS0tIGEvZnMvamZmczIvcmVhZGlub2RlLmMKPiAr
KysgYi9mcy9qZmZzMi9yZWFkaW5vZGUuYwo+IEBAIC0xNDEwLDYgKzE0MTAsMjAgQEAgaW50IGpm
ZnMyX2RvX2NyY2NoZWNrX2lub2RlKHN0cnVjdCBqZmZzMl9zYl9pbmZvICpjLCBzdHJ1Y3QgamZm
czJfaW5vZGVfY2FjaGUgKmkKPiAgCXJldHVybiByZXQ7Cj4gIH0KPiAgCj4gKy8qCj4gKyAqIHhy
ZWZzIHBvaW50IHRvIHRoZWlyIGlub2RlIGNhY2hlIGFuZCBHQyByZWFjaGVzIHRoZW0gdmlhIHRo
ZSByYXcgbm9kZQo+ICsgKiByZWZzLCBzbyBhbiBpbm9kZSBjYWNoZSB3aXRoIHhyZWZzIGhhcyB0
byBzdGF5IHVudGlsCj4gKyAqIGpmZnMyX2ZyZWVfaW5vX2NhY2hlcygpIHRlYXJzIGRvd24gYm90
aC4KPiArICovCj4gK3N0YXRpYyBib29sIGpmZnMyX2ljX2hhc194cmVmcyhzdHJ1Y3QgamZmczJf
aW5vZGVfY2FjaGUgKmljKQo+ICt7Cj4gKyNpZmRlZiBDT05GSUdfSkZGUzJfRlNfWEFUVFIKPiAr
CXJldHVybiBpYy0+eHJlZjsKPiArI2Vsc2UKPiArCXJldHVybiBmYWxzZTsKPiArI2VuZGlmCj4g
K30KPiArCj4gIHZvaWQgamZmczJfZG9fY2xlYXJfaW5vZGUoc3RydWN0IGpmZnMyX3NiX2luZm8g
KmMsIHN0cnVjdCBqZmZzMl9pbm9kZV9pbmZvICpmKQo+ICB7Cj4gIAlzdHJ1Y3QgamZmczJfZnVs
bF9kaXJlbnQgKmZkLCAqZmRzOwo+IEBAIC0xNDM5LDcgKzE0NTMsOCBAQCB2b2lkIGpmZnMyX2Rv
X2NsZWFyX2lub2RlKHN0cnVjdCBqZmZzMl9zYl9pbmZvICpjLCBzdHJ1Y3QgamZmczJfaW5vZGVf
aW5mbyAqZikKPiAgCj4gIAlpZiAoZi0+aW5vY2FjaGUgJiYgZi0+aW5vY2FjaGUtPnN0YXRlICE9
IElOT19TVEFURV9DSEVDS0lORykgewo+ICAJCWpmZnMyX3NldF9pbm9jYWNoZV9zdGF0ZShjLCBm
LT5pbm9jYWNoZSwgSU5PX1NUQVRFX0NIRUNLRURBQlNFTlQpOwo+IC0JCWlmIChmLT5pbm9jYWNo
ZS0+bm9kZXMgPT0gKHZvaWQgKilmLT5pbm9jYWNoZSkKPiArCQlpZiAoZi0+aW5vY2FjaGUtPm5v
ZGVzID09ICh2b2lkICopZi0+aW5vY2FjaGUgJiYKPiArCQkgICAgIWpmZnMyX2ljX2hhc194cmVm
cyhmLT5pbm9jYWNoZSkpCj4gIAkJCWpmZnMyX2RlbF9pbm9fY2FjaGUoYywgZi0+aW5vY2FjaGUp
Owo+ICAJfQoKW1NldmVyaXR5OiBMb3ddCkNhbiBqZmZzMl9pY19oYXNfeHJlZnMoKSByYWNlIG9u
IGljLT54cmVmIHdpdGhvdXQgaG9sZGluZyBjLT54YXR0cl9zZW0/Cgpmcy9qZmZzMi9SRUFETUUu
TG9ja2luZyBkb2N1bWVudHMgdGhhdCBjLT54YXR0cl9zZW0gcHJvdGVjdHMgaWMtPnhyZWYsCmJ1
dCBqZmZzMl9kb19jbGVhcl9pbm9kZSgpIGNhbGxzIGpmZnMyX2ljX2hhc194cmVmcygpIGhvbGRp
bmcgb25seSBmLT5zZW0uCkR1cmluZyBwb3N0LW1vdW50IGJhY2tncm91bmQgQ1JDIGNoZWNraW5n
IChjLT51bmNoZWNrZWRfc2l6ZSA+IDApIGZvciBhbgp1bmxpbmtlZCBpbm9kZSAoaWMtPnBpbm9f
bmxpbmsgPT0gMCksIEdDIGNhbiBjb25jdXJyZW50bHkgd3JpdGUgaWMtPnhyZWY6CgpDUFUwICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgQ1BVMQpqZmZzMl9kb19jbGVhcl9pbm9kZSgpCiAg
amZmczJfeGF0dHJfZGVsZXRlX2lub2RlKCkKICBtdXRleF9sb2NrKCZmLT5zZW0pCiAgc3RhdGUg
PSBJTk9fU1RBVEVfQ0xFQVJJTkcKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGpm
ZnMyX2dhcmJhZ2VfY29sbGVjdF9wYXNzKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgbWF0Y2hlcyBJTk9fU1RBVEVfQ0xFQVJJTkcgaWMKICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgc3Bpbl91bmxvY2soJmMtPmlub2NhY2hlX2xvY2spCiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGpmZnMyX3hhdHRyX2RlbGV0ZV9pbm9kZSgpCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZG93bl93cml0ZSgmYy0+eGF0dHJfc2Vt
KQogIHN0YXRlID0gSU5PX1NUQVRFX0NIRUNLRURBQlNFTlQKICBqZmZzMl9pY19oYXNfeHJlZnMo
KQogICAgcmV0dXJuIGljLT54cmVmOyAgICAgICAgICAgICAgICAgIGljLT54cmVmID0gTlVMTDsg
IDwtLSBkYXRhIHJhY2UKCkJlY2F1c2UgamZmczJfZG9fY2xlYXJfaW5vZGUoKSBhbHJlYWR5IGNs
ZWFyZWQgaWMtPnhyZWYgdG8gTlVMTCB3aGVuCnBpbm9fbmxpbmsgaXMgemVybywgdGhlIHJhY2lu
ZyBzdG9yZSB3cml0ZXMgTlVMTCBvdmVyIE5VTEwgYW5kIGRvZXMgbm90CmNoYW5nZSB0aGUgYnJh
bmNoIHRha2VuLCBidXQgaXQgaXMgYSBkYXRhIHJhY2UgKHJlcG9ydGFibGUgYnkgS0NTQU4gd2hl
bgpDT05GSUdfS0NTQU5fUkVQT1JUX1ZBTFVFX0NIQU5HRV9PTkxZIGlzIGRpc2FibGVkKS4KClJl
YWRpbmcgaWMtPnhyZWYgdW5kZXIgZG93bl9yZWFkKCZjLT54YXR0cl9zZW0pIGJlZm9yZSBsZWF2
aW5nCklOT19TVEFURV9DTEVBUklORyAob3IgdXNpbmcgUkVBRF9PTkNFKCkvV1JJVEVfT05DRSgp
IGlmIGxvY2tsZXNzIHJlYWRpbmcKaXMgaW50ZW5kZWQpIHdvdWxkIHNhdGlzZnkgdGhlIGxvY2tp
bmcgY29udHJhY3QuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjE3MDI0MTIyLjM5ODIyOTUtMS10cmlzdG1kQGdtYWlsLmNvbT9w
YXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
