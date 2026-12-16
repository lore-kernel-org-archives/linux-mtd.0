Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871E5606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zx6wqR0S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emwNZsyc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MS7FxHAsoLyj8qGirWOur1D6m1vA+QaiVN8RH15ooNA=; b=Zx6wqR0S7nh/Dy+3/YQHBlez40
	kcH6rP7UvAc6OeB0WHjtiCTF3VrixEoYGOvJfgQesS4AWZcmTtQMy5It/HCAA5MLBzj1fl9QD7dqT
	D25775UFojAgwGyU0tIq+3fE+L936r4BZm0ra1gTra5S5qk7Wk3wUnB1dO4q28xCEvTO1ATUPJqs3
	5SzgTL0tZlKVSJ92JKf3FIUinSXlkBjBrYY33OYIUEvFwWM3iJLT+g+5QeBQIhr0dLhz11Kj7nzkp
	y6JmztBb1L7L/rLmrA/2B03U0zpbpQCVtOilzD7TePRIUGB79WUalSEoZIToZr9eHHi3FWTYKx3A7
	N4Ym4E3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmT0-0000000DS50-1AQB;
	Wed, 16 Dec 2026 10:42:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmSy-0000000DS4t-3CKq
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:42:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83A434554E;
	Wed, 16 Dec 2026 10:42:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329911F00936;
	Wed, 16 Dec 2026 10:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417755;
	bh=Gplwb1kZj+bimI+dR9/jlcnb0NvZkfLJoPhN98BS/tE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=emwNZsycgxavSSEWB5K0jj00twBJP0rdAXKPE/wed9P7hlNeQFX88JlY3txZb+zyB
	 4s0ccqgi9n1tPitqXBUxlNK3sKWrxcQ9jWwdPyB1PcdU5xqANcnMa+2Zb0nqsnj1uF
	 yo7LAkwhYxWGvB993ILr22lSdviwiDP0r3/WNDJOxfxiFyg01AL4Ebpm1E0w3ynGes
	 InQOuop3O+i5s1t+CKPqr3RuQvGFYeGLWPXwXdRldEqXs3Yew+u2EUqHIIDkd6NcQ5
	 8IzTEPo+wLKBNIyifPLwLSqhSqneLRYwDib2Ta9XXs2gg/sCWnbUILGYf6ehKSnO0b
	 uDMXh7/YGeyPA==
Message-ID: <sashiko-outbox-272777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] mtd: mtdpstore: preserve retained records when
 flushing removals
To: shao.mingyin@zte.com.cn, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261216183144689LuXcTU3-YYtG3ixbZy_2d@zte.com.cn>
References: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
 <20261216183144689LuXcTU3-YYtG3ixbZy_2d@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:42:34 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBtdGRwc3RvcmU6
IG1pc2FsaWduZWQgem9uZXMgaW4KICBtdGRwc3RvcmVfZmx1c2hfcmVtb3ZlZF9kbygpCi0tCgpj
b21taXQgMGI4ZjllNTMxYjQxZTI3NmFjZTAzZWJiNDE5ZTQ0YmMzYTk3YWIzZgpBdXRob3I6IFNo
YW8gTWluZ3lpbiA8c2hhby5taW5neWluQHp0ZS5jb20uY24+CgptdGQ6IG10ZHBzdG9yZTogcHJl
c2VydmUgcmV0YWluZWQgcmVjb3JkcyB3aGVuIGZsdXNoaW5nIHJlbW92YWxzCgpUaGlzIGNvbW1p
dCB1cGRhdGVzIG10ZHBzdG9yZV9mbHVzaF9yZW1vdmVkX2RvKCkgdG8gYWR2YW5jZSB0aGUgc291
cmNlCmJ1ZmZlciBwb2ludGVyIHdoZW4gd3JpdGluZyBiYWNrIHJldGFpbmVkIHpvbmVzIGFuZCB0
byBjbGFtcCB0aGUgd3JpdGUKbGVuZ3RoIHRvIHRoZSByZW1haW5pbmcgYnl0ZXMgaW4gdGhlIGVy
YXNlYmxvY2suCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9tdGRwc3RvcmUuYyBiL2RyaXZl
cnMvbXRkL210ZHBzdG9yZS5jCj4gaW5kZXggOWNmMzg3MmUzN2FlMS4uNjkzY2UzMjY4NzIyYyAx
MDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9tdGRwc3RvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRk
L210ZHBzdG9yZS5jCj4gQEAgLTQ3MSwxOCArNDcxLDE5IEBAIHN0YXRpYyBpbnQgbXRkcHN0b3Jl
X2ZsdXNoX3JlbW92ZWRfZG8oc3RydWN0IG10ZHBzdG9yZV9jb250ZXh0ICpjeHQsCj4gIAo+ICAJ
LyogM3JkLiB3cml0ZSBiYWNrICovCj4gIAl3aGlsZSAoc2l6ZSkgewo+IC0JCXVuc2lnbmVkIGlu
dCB6b25lc2l6ZSA9IGN4dC0+aW5mby5rbXNnX3NpemU7Cj4gKwkJdW5zaWduZWQgaW50IHpvbmVz
aXplID0gbWluX3QodW5zaWduZWQgaW50LCBjeHQtPmluZm8ua21zZ19zaXplLCBzaXplKTsKPiAg
Cj4gIAkJLyogdGhlcmUgaXMgdmFsaWQgZGF0YSBvbiBibG9jaywgd3JpdGUgYmFjayAqLwo+ICAJ
CWlmIChtdGRwc3RvcmVfaXNfdXNlZChjeHQsIG9mZikpIHsKPiAtCQkJcmV0ID0gbXRkX3dyaXRl
KG10ZCwgb2ZmLCB6b25lc2l6ZSwgJnJldGxlbiwgYnVmKTsKPiArCQkJcmV0ID0gbXRkX3dyaXRl
KG10ZCwgb2ZmLCB6b25lc2l6ZSwgJnJldGxlbiwKPiArCQkJCQlidWYgKyAobXRkLT5lcmFzZXNp
emUgLSBzaXplKSk7Cj4gIAkJCWlmIChyZXQpCj4gIAkJCQlkZXZfZXJyKCZtdGQtPmRldiwgIndy
aXRlIGZhaWx1cmUgYXQgJWxsZCAoJXp1IG9mICV1IHdyaXR0ZW4pLCBlcnIgJWRcbiIsCj4gIAkJ
CQkJCW9mZiwgcmV0bGVuLCB6b25lc2l6ZSwgcmV0KTsKPiAgCQl9Cj4gIAo+ICAJCW9mZiArPSB6
b25lc2l6ZTsKPiAtCQlzaXplIC09IG1pbl90KHVuc2lnbmVkIGludCwgem9uZXNpemUsIHNpemUp
Owo+ICsJCXNpemUgLT0gem9uZXNpemU7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHRoaXMgbWlz
YWxpZ24gd3JpdGVzIGFuZCBjb3JydXB0IHJldGFpbmVkIHpvbmVzIG9uIG5vbi16ZXJvIGVyYXNl
YmxvY2tzCndoZW4gbXRkLT5lcmFzZXNpemUgaXMgbm90IGEgbXVsdGlwbGUgb2Yga21zZ19zaXpl
PwoKWm9uZXMgaW4gcHN6X2luaXRfem9uZXMoKSBhcmUgbGFpZCBvdXQgY29udGlndW91c2x5IGZy
b20gb2Zmc2V0IDAsIGFuZAptdGRwc3RvcmVfaXNfdXNlZCgpIG1hcHMgb2ZmIGdsb2JhbGx5IHZp
YSBkaXZfdTY0KG9mZiwgY3h0LT5pbmZvLmttc2dfc2l6ZSkuCldoZW4gZXJhc2VzaXplIGlzIG5v
dCBhIG11bHRpcGxlIG9mIGttc2dfc2l6ZSwgYSBub24temVybyBlcmFzZWJsb2NrIHN0YXJ0cwpt
aWQtem9uZSwgc28gYSBrbXNnX3NpemUgc3RlcCBzdHJhZGRsZXMgaW50byB0aGUgbmV4dCB6b25l
LgoKV2l0aCBhIDEyIEtpQiBlcmFzZXNpemUgYW5kIDggS2lCIGttc2dfc2l6ZSwgZXJhc2VibG9j
ayAxIHN0YXJ0cyBhdCAxMiBLaUIKaW5zaWRlIHpvbmUgMSBbOEssIDE2SykgYW5kIGNoZWNrcyB1
c2VkbWFwIG9ubHkgZm9yIHpvbmUgMS4gIElmIHpvbmUgMSB3YXMKcmVtb3ZlZCBhbmQgem9uZSAy
IFsxNkssIDI0SykgaXMgcmV0YWluZWQsIHNraXBwaW5nIDggS2lCIHdpcGVzIHRoZSBmaXJzdAo0
IEtpQiBvZiB6b25lIDIsIGluY2x1ZGluZyBpdHMgcHN6X2J1ZmZlciBoZWFkZXIuCgpDbGFtcGlu
ZyB6b25lc2l6ZSB0byBib3RoIHNpemUgYW5kIHRoZSByZW1haW5pbmcgYnl0ZXMgaW4gdGhlIGN1
cnJlbnQgem9uZQooa21zZ19zaXplIC0gcmVtLCB3aGVyZSByZW0gaXMgb2ZmICUga21zZ19zaXpl
KSB3b3VsZCBrZWVwIGVhY2ggaXRlcmF0aW9uCmFsaWduZWQgdG8gem9uZSBib3VuZGFyaWVzLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIxNjE4MzE0MjM3N3J2aUJvTzhONDNiTUs3SzBqUTBDd0B6dGUuY29tLmNuP3BhcnQ9MQoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
