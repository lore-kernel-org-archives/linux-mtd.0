Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6335606A321
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 03:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qG4qWTck;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKdqn5up
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1RQ/ZVYpMTj3PS4/FzAcKbR79Ubcns4EedQNmouTq5U=; b=qG4qWTckh+IWFviRJghS2NIGuN
	3p/twkr90wL6J6lCb6vMWGzicoK9TJBgkoK/F/v16bWMEMKGIyJurOo0k2gsnNQ7TyMt6xNza9pyF
	VY5FsOFzaholHRpcIgVb1xWeNh0AHbVKhxGqXtf6eCR2b85YN7O45cSrOvDbfCQecf+7YdcjEg9m0
	/btcxxcHxdH4o1Xcx03S9AqegBAhnbijiQUQqcBXl6a3LVAlov034K5a4ccp+hc+oP4oHhBsmSBmT
	4Hrvw0rDDYzTuBMbwnwamYn9DnYpDAdj/aoMhOY+a4X5ZgSBKDO6sXYLxRfMW6JS2t9Y8N+NdIzjN
	JAEmfyCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOxd-00000004UMA-0pL0;
	Mon, 07 Dec 2026 03:00:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOxY-00000004ULf-3Gby
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 03:00:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FBD541296;
	Mon,  7 Dec 2026 03:00:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C471F00936;
	Mon,  7 Dec 2026 03:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612412;
	bh=JJzVvx0TjGrsv7hRjFewkXUuoDStihGWK6jFP5Cc7Ko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lKdqn5uplmDFRywB/dFVcaDXKKdQB1QrGTzaZANlQTjP/10R9j0mDWDWEopGYJklq
	 FYyy2N7gR99HAvWSVZLp1DRzkkJM9rsYH1BNjn1v3tEXQ4d62QHnxFRYD2CP0Iswcw
	 Q7qSNuCbYS3s0tgSDDSxvJ+5azGnzNS9Ki74QpctWBkez6pCEP+goN/U0rpCKOuBzV
	 nWnWSaQid3ShA4tJJCtTReY7WIOSvf9NgyOST4Q9sYBdZftaqh9BubmC23MzGBj1b5
	 4OZYsC4Iz4rfD/+Q/NbFCpqdXMHfk9roW5lO3mBpE/VS4XaqXczk5ZY8hgAWdr9ATT
	 uG5kkI8Jm1qXA==
Message-ID: <sashiko-outbox-253151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] mtd: hyperbus: rpc-if: accept vmalloc'd bounce
 buffers
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261207023801.1784434-5-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
 <20261207023801.1784434-5-leeonion.muyu@gmail.com>
Date: Mon, 07 Dec 2026 03:00:11 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBycGMtaWY6IGFs
bG93c192bWFsbG9jX2J1ZnMgcmVncmVzc2VzIC1FTk9NRU0gYW5kIGxhcmdlCiAgSS9PIGxhdGVu
Y3kKLS0KCmNvbW1pdCAzNjBhOTM1MjFmNGM2OTBlODBkMTdlNDQwZjY5OGIyM2E3M2M5OTM0CkF1
dGhvcjogUGluZyBMaSA8bGVlb25pb24ubXV5dUBnbWFpbC5jb20+CgptdGQ6IGh5cGVyYnVzOiBy
cGMtaWY6IGFjY2VwdCB2bWFsbG9jJ2QgYm91bmNlIGJ1ZmZlcnMKClRoaXMgY29tbWl0IGFkZHMg
YW4gYWxsb3dzX3ZtYWxsb2NfYnVmcyBmbGFnIHRvIHN0cnVjdCBoeXBlcmJ1c19kZXZpY2UsCnBy
b3BhZ2F0ZXMgaXQgdG8gdGhlIE1URCBkZXZpY2UgaW4gaHlwZXJidXNfcmVnaXN0ZXJfZGV2aWNl
KCksIGFuZCBlbmFibGVzCml0IGZvciB0aGUgUmVuZXNhcyBSUEMtSUYgSHlwZXJCdXMgZHJpdmVy
LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvaHlwZXJidXMvcnBjLWlmLmMgYi9kcml2ZXJz
L210ZC9oeXBlcmJ1cy9ycGMtaWYuYwo+IGluZGV4IDllYWNjOWVjNzM4MmQuLmRjMTcyNzA5ZDEy
NjcgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvaHlwZXJidXMvcnBjLWlmLmMKPiArKysgYi9k
cml2ZXJzL210ZC9oeXBlcmJ1cy9ycGMtaWYuYwo+IEBAIC0xNDIsNiArMTQyLDcgQEAgc3RhdGlj
IGludCBycGNpZl9oYl9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICAJaHlw
ZXJidXMtPmN0bHIuZGV2ID0gZGV2Owo+ICAJaHlwZXJidXMtPmN0bHIub3BzID0gJnJwY2lmX2hi
X29wczsKPiAgCWh5cGVyYnVzLT5oYmRldi5jdGxyID0gJmh5cGVyYnVzLT5jdGxyOwo+ICsJaHlw
ZXJidXMtPmhiZGV2LmFsbG93c192bWFsbG9jX2J1ZnMgPSB0cnVlOwo+ICAJaHlwZXJidXMtPmhi
ZGV2Lm5wID0gb2ZfZ2V0X25leHRfY2hpbGQocGRldi0+ZGV2LnBhcmVudC0+b2Zfbm9kZSwgTlVM
TCk7Cj4gIAllcnJvciA9IGh5cGVyYnVzX3JlZ2lzdGVyX2RldmljZSgmaHlwZXJidXMtPmhiZGV2
KTsKPiAgCWlmIChlcnJvcikKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gc2V0dGluZyBhbGxvd3Nf
dm1hbGxvY19idWZzIGhlcmUgcmVncmVzcyBycGMtaWYgL2Rldi9tdGRYIHJlYWQoKSBhbmQKd3Jp
dGUoKSBjYWxscyBpbnRvIGZhaWxpbmcgd2l0aCAtRU5PTUVNIHVuZGVyIG1lbW9yeSBwcmVzc3Vy
ZT8KClByZXZpb3VzbHksIG10ZGNoYXJfcmVhZCgpIGFuZCBtdGRjaGFyX3dyaXRlKCkgdXNlZCBt
dGRfa21hbGxvY191cF90bygpLAp3aGljaCBjYXBwZWQgdHJhbnNmZXJzIGF0IEtNQUxMT0NfTUFY
X1NJWkUsIGhhbHZlZCB0aGUgYnVmZmVyIHVuZGVyCnByZXNzdXJlLCBhbmQgZmVsbCBiYWNrIHRv
IHBsYWluIGttYWxsb2MoLi4uLCBHRlBfS0VSTkVMKS4gIFdpdGgKYWxsb3dzX3ZtYWxsb2NfYnVm
cyBzZXQsIG10ZF9hbGxvY19idWYoKSBjYWxscyBrdm1hbGxvYygqc2l6ZSwgR0ZQX0tFUk5FTAp8
IF9fR0ZQX05PV0FSTiB8IF9fR0ZQX05PUkVUUlkpIHdpdGggbm8gY2FwIGFuZCBubyBzaHJpbmtp
bmcgZmFsbGJhY2suCgpVbmRlciBtb2RlcmF0ZSBtZW1vcnkgcHJlc3N1cmUsIF9fR0ZQX05PUkVU
UlkgbWFrZXMKbWVtYWxsb2NfYXBwbHlfZ2ZwX3Njb3BlKCkgZGlzYWJsZSByZWNsYWltIGZvciB2
bWFsbG9jIHBhZ2UtdGFibGUKYWxsb2NhdGlvbnMsIHNvIGxhcmdlIHRyYW5zZmVycyB0aGF0IHBy
ZXZpb3VzbHkgc3VjY2VlZGVkIHZpYSBjaHVua2luZwpub3cgZmFpbCB3aXRoIC1FTk9NRU0uICBF
dmVuIDw9IFBBR0VfU0laRSB0cmFuc2ZlcnMgcmVncmVzcyBiZWNhdXNlCl9fa3ZtYWxsb2Nfbm9k
ZV9ub3Byb2YoKSBza2lwcyB2bWFsbG9jIGFuZCBsZWF2ZXMgX19HRlBfTk9SRVRSWSBpbnRhY3Qs
CmNhdXNpbmcgX19hbGxvY19wYWdlc19zbG93cGF0aCgpIHRvIGJhaWwgb3V0IGFmdGVyIGEgc2lu
Z2xlIHJlY2xhaW0gcGFzcy4KCkluIGFkZGl0aW9uLCB0cmFuc2ZlcnMgb3ZlciBLTUFMTE9DX01B
WF9TSVpFICg0IE1pQiBvbiA0IEtpQi1wYWdlIGFybTY0KQp1bmNvbmRpdGlvbmFsbHkgZW50ZXIg
dm1hbGxvYyBmb3IgdXAgdG8gdGhlIDY0IE1pQiBjaGlwIHNpemUsIGRvdWJsaW5nCnBlYWsgYm91
bmNlLWJ1ZmZlciBtZW1vcnkgYW5kIHRyaWdnZXJpbmcgY3Jvc3MtQ1BVIFRMQiBzaG9vdGRvd25z
IHZpYQpmbHVzaF90bGJfa2VybmVsX3JhbmdlKCkgb24gdmZyZWUoKS4KCkR1cmluZyBtdGRfcmVh
ZCgpLCBkb19yZWFkX29uZWNoaXAoKSBhbHNvIGhvbGRzIGNoaXAtPm11dGV4IGFjcm9zcyB0aGUK
ZW50aXJlIG1hcF9jb3B5X2Zyb20oKSAtPiBycGNpZl9oYl9jb3B5X2Zyb20oKSBsb29wIHdpdGhv
dXQgeWllbGRpbmcsCmV4dGVuZGluZyBsb2NrIGhvbGQgdGltZSB1cCB0byAxNnggb3ZlciB0aGUg
NCBNaUIgY2h1bmtlZCBwYXRoLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNzAyMzgwMS4xNzg0NDM0LTEtbGVlb25pb24ubXV5
dUBnbWFpbC5jb20/cGFydD00CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
