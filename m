Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3722606A338
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 21:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4M5WMMZN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCmC6KgH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W3J9bWp43JvEJz0HnClyrt84lZLac2hHF4w5r39GvU0=; b=4M5WMMZNlJfBjCVUBTLQhiZt2j
	9PSFrzVxWSBa5KaG09yiGxiON0CouXG2B9KMBDxME3wnXET+zmL9+wDtHEuhad7IDZ9EYzSOSAYG6
	4dlayX0OcMK9ldxUOpA6FIV639W804c40Xlum0RnRaBg7HtDyi8iuc8slf9qb9hZwPRgMFB98MHJe
	m210YdAzPr2FyUHqiQ64bOliyksXyMI+iWKE307Q/Q91CuhqI61Kq3mvNwgJHGFVKVdQk7UNVdUlh
	K2NffG9XTFaj4oU8aK8s/4tN6ibwP7zP0Jr9knHrz4QxFWHglrUlBBbOHBqZQL97V+3zb4NCPlB9R
	0aIqO27Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefji-00000003hJD-3KuS;
	Fri, 18 Dec 2026 21:43:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefjh-00000003hJ7-47yE
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 21:43:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B6234124A;
	Fri, 18 Dec 2026 21:43:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEAE71F000D9;
	Fri, 18 Dec 2026 21:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630213;
	bh=uwcBw/7gFYnYqRy0QuUu/ifhYEoJCduO+gZ0zZoTcJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gCmC6KgHTFfBQjdFBE5VY3x1Hgw5lm5Gfj6ghLGL2ISRi0OoieLZY3C3tSllpChIR
	 WV3bL7CDjtjQkDFLtnC26IgzeG04sigkfCgHYsVT8Q7p+KeXwnt5KYlSr8bXtRqDGH
	 qdiVn3zJx1ckjWX3A2oaxH2k1u8XSmlXqEQQ/UF07MkwXgeZQ7L6k1EuQjgOmi0WGf
	 tf+OgxNLXpycUh66CExBC+f6ekxIXEKr+s6sjzxlaaU/owJ2Bx5KZnAb0CwWxt9Vyf
	 XKFOL5bRtc/Wb5fU3k41HTEW29Qt43eRkM7Ykhs8yO/sC9y93W1OWuXpCVcQffEwmu
	 fx8pv9FQTtmgg==
Message-ID: <sashiko-outbox-278704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] jffs2: skip inode cache deletion when xattr refs are
 present
To: "Tristan Madani" <tristmd@gmail.com>, "David Woodhouse" <dwmw2@infradead.org>, "Richard
 Weinberger" <richard@nod.at>
Cc: "KaiGai Kohei" <kaigai@ak.jp.nec.com>, "Md Haris Iqbal" <haris.iqbal@linux.dev>, linux-mtd@lists.infradead.org, syzbot+44664704c1494ad5f7a0@syzkaller.appspotmail.com, tristan@talencesecurity.com
In-Reply-To: <20261218212950.2970754-1-tristmd@gmail.com>
References: <20261218212950.2970754-1-tristmd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 21:43:32 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gamZmczI6IHVubG9ja2VkIFJF
QURfT05DRShpYy0+eHJlZikgcmFjZXMgd2l0aCBwbGFpbiBpYy0+eHJlZgogIHN0b3JlcwotLQoK
Y29tbWl0IGUzNDY2ODU0NTM2ZjgwZmRiYTkzOWZhOGJjZWJhNzRjMGU0YWJiMTYKQXV0aG9yOiBU
cmlzdGFuIE1hZGFuaSA8dHJpc3RhbkB0YWxlbmNlc2VjdXJpdHkuY29tPgoKamZmczI6IHNraXAg
aW5vZGUgY2FjaGUgZGVsZXRpb24gd2hlbiB4YXR0ciByZWZzIGFyZSBwcmVzZW50CgpUaGlzIGNv
bW1pdCBhZGRzIGEgamZmczJfaWNfaGFzX3hyZWZzKCkgaGVscGVyIGFuZCBza2lwcwpqZmZzMl9k
ZWxfaW5vX2NhY2hlKCkgaW4gamZmczJfZG9fY2xlYXJfaW5vZGUoKSB3aGVuIHhhdHRyIHJlZmVy
ZW5jZXMKYXJlIHN0aWxsIGF0dGFjaGVkIHRvIHRoZSBpbm9kZSBjYWNoZS4KCj4gZGlmZiAtLWdp
dCBhL2ZzL2pmZnMyL3JlYWRpbm9kZS5jIGIvZnMvamZmczIvcmVhZGlub2RlLmMKPiBpbmRleCAx
Y2FhYmZmOWRjOTEwLi5kYmM3NDRhZWFlYjFhIDEwMDY0NAo+IC0tLSBhL2ZzL2pmZnMyL3JlYWRp
bm9kZS5jCj4gKysrIGIvZnMvamZmczIvcmVhZGlub2RlLmMKPiBAQCAtMTQxMCw2ICsxNDEwLDIw
IEBAIGludCBqZmZzMl9kb19jcmNjaGVja19pbm9kZShzdHJ1Y3QgamZmczJfc2JfaW5mbyAqYywg
c3RydWN0IGpmZnMyX2lub2RlX2NhY2hlICppCj4gIAlyZXR1cm4gcmV0Owo+ICB9Cj4gIAo+ICsv
Kgo+ICsgKiB4cmVmcyBwb2ludCB0byB0aGVpciBpbm9kZSBjYWNoZSBhbmQgR0MgcmVhY2hlcyB0
aGVtIHZpYSB0aGUgcmF3IG5vZGUKPiArICogcmVmcywgc28gYW4gaW5vZGUgY2FjaGUgd2l0aCB4
cmVmcyBoYXMgdG8gc3RheSB1bnRpbAo+ICsgKiBqZmZzMl9mcmVlX2lub19jYWNoZXMoKSB0ZWFy
cyBkb3duIGJvdGguCj4gKyAqLwo+ICtzdGF0aWMgYm9vbCBqZmZzMl9pY19oYXNfeHJlZnMoc3Ry
dWN0IGpmZnMyX2lub2RlX2NhY2hlICppYykKPiArewo+ICsjaWZkZWYgQ09ORklHX0pGRlMyX0ZT
X1hBVFRSCj4gKwlyZXR1cm4gUkVBRF9PTkNFKGljLT54cmVmKTsKPiArI2Vsc2UKPiArCXJldHVy
biBmYWxzZTsKPiArI2VuZGlmCj4gK30KPiArCj4gIHZvaWQgamZmczJfZG9fY2xlYXJfaW5vZGUo
c3RydWN0IGpmZnMyX3NiX2luZm8gKmMsIHN0cnVjdCBqZmZzMl9pbm9kZV9pbmZvICpmKQo+ICB7
Cj4gIAlzdHJ1Y3QgamZmczJfZnVsbF9kaXJlbnQgKmZkLCAqZmRzOwo+IEBAIC0xNDM5LDcgKzE0
NTMsOCBAQCB2b2lkIGpmZnMyX2RvX2NsZWFyX2lub2RlKHN0cnVjdCBqZmZzMl9zYl9pbmZvICpj
LCBzdHJ1Y3QgamZmczJfaW5vZGVfaW5mbyAqZikKPiAgCj4gIAlpZiAoZi0+aW5vY2FjaGUgJiYg
Zi0+aW5vY2FjaGUtPnN0YXRlICE9IElOT19TVEFURV9DSEVDS0lORykgewo+ICAJCWpmZnMyX3Nl
dF9pbm9jYWNoZV9zdGF0ZShjLCBmLT5pbm9jYWNoZSwgSU5PX1NUQVRFX0NIRUNLRURBQlNFTlQp
Owo+IC0JCWlmIChmLT5pbm9jYWNoZS0+bm9kZXMgPT0gKHZvaWQgKilmLT5pbm9jYWNoZSkKPiAr
CQlpZiAoZi0+aW5vY2FjaGUtPm5vZGVzID09ICh2b2lkICopZi0+aW5vY2FjaGUgJiYKPiArCQkg
ICAgIWpmZnMyX2ljX2hhc194cmVmcyhmLT5pbm9jYWNoZSkpCj4gIAkJCWpmZnMyX2RlbF9pbm9f
Y2FjaGUoYywgZi0+aW5vY2FjaGUpOwo+ICAJfQoKW1NldmVyaXR5OiBMb3ddCkNhbiBSRUFEX09O
Q0UoaWMtPnhyZWYpIGhlcmUgc3RpbGwgdHJpZ2dlciBhIEtDU0FOIGRhdGEgcmFjZSB3aXRoIHBs
YWluCnN0b3JlcyB0byBpYy0+eHJlZj8KCmZzL2pmZnMyL1JFQURNRS5Mb2NraW5nIHNwZWNpZmll
cyBjLT54YXR0cl9zZW0gZm9yIGljLT54cmVmLCBhbmQgd3JpdGVycwppbiBmcy9qZmZzMi94YXR0
ci5jIHVzZSBwbGFpbiBzdG9yZXMgdW5kZXIgZG93bl93cml0ZSgmYy0+eGF0dHJfc2VtKS4KRHVy
aW5nIHBvc3QtbW91bnQgQ1JDIGNoZWNraW5nIChjLT51bmNoZWNrZWRfc2l6ZSAhPSAwKSwgZXZp
Y3RpbmcgYW4KdW5saW5rZWQgaW5vZGUgY2FuIHJhY2Ugd2l0aCBqZmZzMl9nYXJiYWdlX2NvbGxl
Y3RfcGFzcygpOgoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQ1BVMQpqZmZz
Ml9ldmljdF9pbm9kZSgpCiAgamZmczJfZG9fY2xlYXJfaW5vZGUoKQogICAgamZmczJfc2V0X2lu
b2NhY2hlX3N0YXRlKC4uLiwKICAgICAgSU5PX1NUQVRFX0NMRUFSSU5HKQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBqZmZzMl9nYXJiYWdlX2NvbGxlY3RfcGFzcygpCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLyogbWF0Y2hlcyBJTk9fU1RBVEVfQ0xF
QVJJTkcgKi8KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpZiAoIWljLT5w
aW5vX25saW5rKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3Bpbl91
bmxvY2soJmMtPmlub2NhY2hlX2xvY2spCiAgICAuLi4KICAgIGpmZnMyX2ljX2hhc194cmVmcyhp
YykgICAgICAgICAgICBqZmZzMl94YXR0cl9kZWxldGVfaW5vZGUoYywgaWMpCiAgICAgIFJFQURf
T05DRShpYy0+eHJlZikgICAgICAgICAgICAgICBkb3duX3dyaXRlKCZjLT54YXR0cl9zZW0pCiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpYy0+eHJlZiA9IE5VTEwgIDwt
LSBkYXRhIHJhY2UKCkV2ZW4gdGhvdWdoIGpmZnMyX2RvX2NsZWFyX2lub2RlKCkgYWxyZWFkeSBj
bGVhcmVkIGljLT54cmVmIGVhcmxpZXIsIGEKcGxhaW4gc3RvcmUgcmFjaW5nIHdpdGggUkVBRF9P
TkNFKCkgaXMgc3RpbGwgYSBmb3JtYWwgZGF0YSByYWNlIHVuZGVyCkNPTkZJR19LQ1NBTl9TVFJJ
Q1QuICBUYWtpbmcgZG93bl9yZWFkKCZjLT54YXR0cl9zZW0pIGFyb3VuZCB0aGUgY2hlY2sKb3Ig
cGFpcmluZyB3aXRoIFdSSVRFX09OQ0UoKSBvbiBpYy0+eHJlZiBzdG9yZXMgYXZvaWRzIGl0LgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIxODIxMjk1MC4yOTcwNzU0LTEtdHJpc3RtZEBnbWFpbC5jb20/cGFydD0xCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVRE
IGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtbXRkLwo=
