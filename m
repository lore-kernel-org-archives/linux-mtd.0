Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F81606A33B
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 14:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GIIZkHPp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X65hhmqd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TBUDaw1ySMxs6yv7KcRGUgMDt9siZ7Vjy09ufUlvnjg=; b=GIIZkHPp4hPenw5rIKR+JKSl9V
	yDw90yPrkZrQjdw66UM9qiC6YfCFNiNy6xFawAU1UGj0qVvFAjJ81tuVS5T1+n0PCxdVetB6CdO1r
	rnZehg0iJGtD/sVswgkdV8bM27UDzbuNe/euXW9DDVaa8C2Ab8D8tJOLPDgeXjEtDwXdPzuK2KeaD
	PZesJHNXqsMWFhJHseQZWMzxiS/4a1ePwnwLNFMgM7y1zKLP5xJLBp7lnDojejuymmiUbe48K+3HE
	ZAG0KwCQrzyABSnFcK57FIJ/ks6PpY+0WgfzffjxWj511bJGyP2sn+7QBZqO+97ekenuuLng1roT6
	B8KDUPkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTgN-0000000ArsF-1Apa;
	Tue, 15 Dec 2026 14:39:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTgM-0000000Ars8-0OSy
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 14:39:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C714744199;
	Tue, 15 Dec 2026 14:39:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83F461F01564;
	Tue, 15 Dec 2026 14:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345549;
	bh=96198hCxX8H3zOmXwyhILqqLVE6rx1dRw8sgEhoKDTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X65hhmqdq0eNVKXzJI4E0JWHddjLoyyVxucOWLHQ6gvO1Y/4qQ9xjX5I0/XR/huMo
	 Q47G+28WmSLIUnotKbmQL+sMzeYy0E7WHC/7iloAHjz2pi/N+ue8d9z9vYqJcphbJB
	 qKSVuNnUR/hA8s14Rho+04UidsX18iK09WmRKwJopzcZ/XOCOk92Dx2SGVQ/Ag36ux
	 qPcNsD/tF7x9FXJ90HeWGDgwMDKRFrT12qylZlFQ9AMbCbDrCgC++rF0wyHAIlp6Wa
	 7xHDuHocuYnqXryj5ySgrFq73u0aXjNczyxnn4maRud93gu8T/V6OAhQUxr0HRnkun
	 Pu8rKSaO0zhmg==
Message-ID: <sashiko-outbox-270840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jffs2: reject undersized XATTR nodes during scan
To: "Shawn Shao" <shawnq1@163.com>, dwmw2@infradead.org, richard@nod.at
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261215142500.1841838-1-shawnq1@163.com>
References: <20261215142500.1841838-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:39:09 +0000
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIGpmZnMyOiBtaXNzaW5nIEZp
eGVzIHRyYWlsZXIgZm9yIHVuZGVyc2l6ZWQgWEFUVFIgc2NhbiBmaXgKLSBbTG93XSBqZmZzMjog
amZmczJfc2Nhbl9lcmFzZWJsb2NrKCkgdHJ1c3RzIGludmFsaWQgdG90bGVuIG9uIHNob3J0CiAg
WEFUVFIKLS0KCmNvbW1pdCBiMTViOTVkN2QyYTE2ZGRhYWYzZmQ3OGIzOWNiMTQxMTM4ODc5N2Ix
CkF1dGhvcjogU2hhd24gU2hhbyA8c2hhd25xMUAxNjMuY29tPgoKPiBqZmZzMjogcmVqZWN0IHVu
ZGVyc2l6ZWQgWEFUVFIgbm9kZXMgZHVyaW5nIHNjYW4KPgo+IEEgSkZGUzIgWEFUVFIgbm9kZSBj
YW4gYWR2ZXJ0aXNlIGEgdG90YWwgbGVuZ3RoIHNtYWxsZXIgdGhhbiBzdHJ1Y3QKPiBqZmZzMl9y
YXdfeGF0dHIuIFRoZSBzY2FubmVyIHBhc3NlcyBpdCB0byBqZmZzMl9zY2FuX3hhdHRyX25vZGUo
KSwgd2hpY2gKPiBjaGVja3MgYSBDUkMgb3ZlciB0aGUgZml4ZWQtc2l6ZSBzdHJ1Y3R1cmUuIFdo
ZW4gdGhlIG5vZGUgZW5kcyBhdCB0aGUKPiBzY2FuLWJ1ZmZlciBib3VuZGFyeSwgdGhhdCByZWFk
IGdvZXMgYmV5b25kIHRoZSBidWZmZXIuCj4KPiBSZWplY3QgYSBub2RlIHNob3J0ZXIgdGhhbiBp
dHMgZml4ZWQgaGVhZGVyIGJlZm9yZSBjYWxsaW5nIHRoZSBYQVRUUgo+IHNjYW5uZXIsIGFuZCBh
Y2NvdW50IGZvciB0aGUgcmVqZWN0ZWQgYnl0ZXMgYXMgZGlydHkgc3BhY2UuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBTaGF3biBTaGFvIDxzaGF3bnExQDE2My5jb20+CgpbU2V2ZXJpdHk6IExvd10KVGhp
cyBmaXhlcyBhbiBvdXQtb2YtYm91bmRzIHJlYWQgZHVyaW5nIHhhdHRyIG5vZGUgc2Nhbm5pbmcu
ICBTaG91bGQgdGhpcwppbmNsdWRlOgoKICBGaXhlczogYWE5OGQ3Y2Y1OWI1ICgiW0pGRlMyXVtY
QVRUUl0gWEFUVFIgc3VwcG9ydCBvbiBKRkZTMiAodmVyc2lvbi4gNSkiKQoKPiBkaWZmIC0tZ2l0
IGEvZnMvamZmczIvc2Nhbi5jIGIvZnMvamZmczIvc2Nhbi5jCj4gaW5kZXggMDZlNDk0Nzk3NzI0
Mi4uMjg3Y2Y4NjJkYmE0ZSAxMDA2NDQKPiAtLS0gYS9mcy9qZmZzMi9zY2FuLmMKPiArKysgYi9m
cy9qZmZzMi9zY2FuLmMKPiBAQCAtODM1LDYgKzgzNSwxNyBAQCBzdGF0aWMgaW50IGpmZnMyX3Nj
YW5fZXJhc2VibG9jayAoc3RydWN0IGpmZnMyX3NiX2luZm8gKmMsIHN0cnVjdCBqZmZzMl9lcmFz
ZWJsbwo+ICAKPiAgI2lmZGVmIENPTkZJR19KRkZTMl9GU19YQVRUUgo+ICAJCWNhc2UgSkZGUzJf
Tk9ERVRZUEVfWEFUVFI6Cj4gKwkJCWlmIChqZTMyX3RvX2NwdShub2RlLT50b3RsZW4pIDwKPiAr
CQkJICAgIHNpemVvZihzdHJ1Y3QgamZmczJfcmF3X3hhdHRyKSkgewo+ICsJCQkJcHJfd2Fybigi
WEFUVFIgYXQgMHglMDh4IGhhcyB0b28gc2hvcnQgbGVuZ3RoIDB4JXhcbiIsCj4gKwkJCQkJb2Zz
LCBqZTMyX3RvX2NwdShub2RlLT50b3RsZW4pKTsKPiArCQkJCWVyciA9IGpmZnMyX3NjYW5fZGly
dHlfc3BhY2UoYywgamViLAo+ICsJCQkJCQkJICAgICBQQUQoamUzMl90b19jcHUobm9kZS0+dG90
bGVuKSkpOwo+ICsJCQkJaWYgKGVycikKPiArCQkJCQlyZXR1cm4gZXJyOwo+ICsJCQkJb2ZzICs9
IFBBRChqZTMyX3RvX2NwdShub2RlLT50b3RsZW4pKTsKPiArCQkJCWJyZWFrOwo+ICsJCQl9Cgpb
U2V2ZXJpdHk6IExvd10KV2hhdCBoYXBwZW5zIGhlcmUgd2hlbiBub2RlLT50b3RsZW4gaXMgMCBv
ciBzbWFsbGVyIHRoYW4gdGhlIDEyLWJ5dGUKc3RydWN0IGpmZnMyX3Vua25vd25fbm9kZSBoZWFk
ZXI/CgpXaGVuIHRvdGxlbiBpcyAwLCBQQUQoMCkgaXMgMCBzbyBqZmZzMl9zY2FuX2RpcnR5X3Nw
YWNlKCkgaXMgYSBuby1vcCBhbmQKb2ZzIGRvZXMgbm90IGFkdmFuY2UsIHRyaXBwaW5nIHRoZSBv
ZnMgPT0gcHJldm9mcyBzYWZlZ3VhcmQgb24gdGhlIG5leHQKaXRlcmF0aW9uLiAgV2hlbiB0b3Rs
ZW4gaXMgMS4uOCwgYWR2YW5jaW5nIGJ5IFBBRCh0b3RsZW4pIGxhbmRzIGluc2lkZSB0aGUKcmVq
ZWN0ZWQgaGVhZGVyIGFuZCByZS1zY2FucyBpdHMgcmVtYWluaW5nIGZpZWxkcyBhcyBuZXcgbm9k
ZXMuCgpTaG91bGQgdGhpcyBza2lwIGF0IGxlYXN0IFBBRChzaXplb2Yoc3RydWN0IGpmZnMyX3Vu
a25vd25fbm9kZSkpLCBzaW1pbGFyCnRvIHRoZSBKRkZTMl9OT0RFVFlQRV9DTEVBTk1BUktFUiBp
bnZhbGlkLXRvdGxlbiBjaGVjayBiZWxvdz8KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTUxNDI1MDAuMTg0MTgzOC0xLXNoYXdu
cTFAMTYzLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
