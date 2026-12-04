Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE6F606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 06:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eEtq70hb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzV1qSb1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QZmQJ88bmxEwOxZOtFy8LBqTF54kEGYlIiPvE7FyrLU=; b=eEtq70hbSjOpP5HzV7zxpoUBN1
	xhn52VPA8JGAoi4Tc71ZvHrxNi+XkbjQ5H3gYegsUu+roWDzwyqTqxiv9J9oXIz+RLPfVFjKfru1a
	gs68drBcdvR6yTbqevurACDVIibTBcczu87CfJmCox2mOcN8v9bRcfmnZbrOCYmgNXLdZCqVnFJVO
	BZ/B7T0iwE3jBpWPPZupKNwdkM/E1kVrjdknNJ6u1PICLeWTKhbsUG6iPZliAtNLxJmUTMxYqqybu
	1MdmMjA5h3uv+/dCTnwJQ8t9qG+11k0UzsPpApbcsgO/4jEHZKumf6edXVRtcXCU9DbzG3ascwmsE
	6oRSzhKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNt-0000000GkEm-0qK2;
	Fri, 04 Dec 2026 06:03:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMNr-0000000GkD7-2PiL
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 06:03:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AECFD61B12;
	Fri,  4 Dec 2026 06:03:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F041F000C2;
	Fri,  4 Dec 2026 06:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364182;
	bh=1i1vYYScF9dtsR4q/zI1LjCViPe9KPa0Ik1q9HLcfHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IzV1qSb1YWM3U6uMUoHSpxps+k2xb1s81JUZz31P5O7q9wl1Wuw7UWHXrRFkjIbjG
	 PTZvWRyjI56yE7NnYKFTmWDrIBp3NC+bxnXSy2yrmdPAGxyHGib8n9pdQ5n9+z/qCb
	 lRM5fRhoaE/Ue7SY/PW1E2nfHlm1qg/Dlo7CiZVPOc8riQF6hv7bWVNSX6GrqgyYxH
	 horoTt4TH/KycJ2jQUfiLRZaJT32EiUSiYf6Y0GdHR2qNWYwUlnEJpBxNpv1cn9ry/
	 JDcZ8sK+Otdi0edLePDcnp86GS5CTROwdoNw4F3uyog1OxNZ/XTuw9NDepnNBuHdQn
	 WuosnzmcHAXng==
Message-ID: <sashiko-outbox-249174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] mtd: core: add per-device bounce buffer
 allocation helper
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261204054630.3443342-2-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
 <20261204054630.3443342-2-leeonion.muyu@gmail.com>
Date: Fri, 04 Dec 2026 06:03:01 +0000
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBtdGRfYWxsb2Nf
YnVmKCkgYWxsb3dzIGh1Z2UgT09NLXByb25lIEdGUF9LRVJORUwKICBrdm1hbGxvYygpIGJ1ZmZl
cnMKLS0KCmNvbW1pdCA0NWU2NDNiMDk0MTdhNzAzOWU4Y2VmNGQ2MTk0Yzk5YzJhMTU0NWI5CkF1
dGhvcjogUGluZyBMaSA8bGVlb25pb24ubXV5dUBnbWFpbC5jb20+CgptdGQ6IGNvcmU6IGFkZCBw
ZXItZGV2aWNlIGJvdW5jZSBidWZmZXIgYWxsb2NhdGlvbiBoZWxwZXIKClRoaXMgY29tbWl0IGFk
ZHMgdGhlIG10ZC0+YWxsb3dzX3ZtYWxsb2NfYnVmcyBmbGFnIGFuZCB0aGUKbXRkX2FsbG9jX2J1
ZigpL210ZF9mcmVlX2J1ZigpIGhlbHBlcnMgc28gb3B0ZWQtaW4gTVREIGRyaXZlcnMgY2FuCnJl
Y2VpdmUgdm1hbGxvYy1iYWNrZWQgYm91bmNlIGJ1ZmZlcnMgdmlhIGt2bWFsbG9jKCkgaW5zdGVh
ZCBvZgptdGRfa21hbGxvY191cF90bygpLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbXRk
Y29yZS5jIGIvZHJpdmVycy9tdGQvbXRkY29yZS5jCj4gaW5kZXggYjE3MGMzMTQ0Y2E4Zi4uODMz
NjVjMGZiZjA2MyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9tdGRjb3JlLmMKPiArKysgYi9k
cml2ZXJzL210ZC9tdGRjb3JlLmMKPiBAQCAtMjU2Niw2ICsyNTY2LDUwIEBAIHZvaWQgKm10ZF9r
bWFsbG9jX3VwX3RvKGNvbnN0IHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBzaXplX3QgKnNpemUpCgpb
IC4uLiBdCgo+ICt2b2lkICptdGRfYWxsb2NfYnVmKGNvbnN0IHN0cnVjdCBtdGRfaW5mbyAqbXRk
LCBzaXplX3QgKnNpemUpCj4gK3sKPiArCWlmICghbXRkLT5hbGxvd3Nfdm1hbGxvY19idWZzKQo+
ICsJCXJldHVybiBtdGRfa21hbGxvY191cF90byhtdGQsIHNpemUpOwo+ICsKPiArCSpzaXplID0g
bWluX3Qoc2l6ZV90LCAqc2l6ZSwgS01BTExPQ19NQVhfU0laRSk7Cj4gKwlyZXR1cm4ga3ZtYWxs
b2MoKnNpemUsIEdGUF9LRVJORUwpOwo+ICt9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIGt2bWFs
bG9jKCpzaXplLCBHRlBfS0VSTkVMKSB3aXRoIG9ubHkgYSBLTUFMTE9DX01BWF9TSVpFIGNhcCB0
cmlnZ2VyIHRoZQpvdXQtb2YtbWVtb3J5IGtpbGxlciBvciBhbGxvY2F0ZSBvdmVyc2l6ZWQgYm91
bmNlIGJ1ZmZlcnMgb24gbGFyZ2UgdHJhbnNmZXJzPwoKS01BTExPQ19NQVhfU0laRSBzY2FsZXMg
d2l0aCBNQVhfUEFHRV9PUkRFUiArIFBBR0VfU0hJRlQsIHJlYWNoaW5nIDUxMiBNaUIKb24gYXJt
NjQgd2l0aCA2NEsgcGFnZXMgKDMyIE1pQiB3aXRoIDE2SyBwYWdlcykuICBJbiBtdGRfa21hbGxv
Y191cF90bygpLAp0aGF0IGNhcCBvbmx5IGJvdW5kZWQgYW4gb3B0aW1pc3RpYyBfX0dGUF9OT1JF
VFJZIGttYWxsb2MoKSBhdHRlbXB0IHRoYXQKaGFsdmVkIGRvd24gdW5kZXIgcHJlc3N1cmUuCgpX
aXRoIGt2bWFsbG9jKCpzaXplLCBHRlBfS0VSTkVMKSwgdGhlIHZtYWxsb2MgZmFsbGJhY2sgYWxs
b2NhdGVzIG9yZGVyLTAKcGFnZXMgd2l0aCBwbGFpbiBHRlBfS0VSTkVMLCB3aGljaCBkcml2ZXMg
cmVjbGFpbSBhbmQgY2FuIGludm9rZSB0aGUKb3V0LW9mLW1lbW9yeSBraWxsZXIgaW5zdGVhZCBv
ZiByZXR1cm5pbmcgTlVMTCBjbGVhbmx5LgoKRXhpc3Rpbmcga3ZtYWxsb2MoKSBib3VuY2UgYnVm
ZmVycyBpbiBtdGRjaGFyX3dyaXRlX2lvY3RsKCkgY2FwIGFsbG9jYXRpb25zCmF0IG10ZC0+ZXJh
c2VzaXplLiAgQm91bmRpbmcgKnNpemUgdG8gYSBzbWFsbGVyIGNlaWxpbmcgYW5kIHBhc3NpbmcK
X19HRlBfUkVUUllfTUFZRkFJTCBvciBfX0dGUF9OT1JFVFJZIHdvdWxkIGF2b2lkIG92ZXJzaXpl
ZCBidWZmZXJzIGFuZApvdXQtb2YtbWVtb3J5IGtpbGxzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNDA1NDYzMC4zNDQzMzQy
LTEtbGVlb25pb24ubXV5dUBnbWFpbC5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFp
bGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtbXRkLwo=
