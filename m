Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94E6606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 06:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qrg/pAbe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDqyVB08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EyIqlOYanEg6CCNrkpwBNTbsPyn+/MFaNpWHdSfvdEw=; b=qrg/pAbeVChFeNPlR/KWe1uGPm
	KPCLjfJza/d2ZC+Fk3l6n+89G46GMlrZZm2ZCKz/YmAcTwpdAI3AOwaufWC0ti2eTLe4XUUestvR2
	h+2zDGdIb0YrG7tyDSnGLz5G0sNVLs/Cr8j34FMBDxcTeHjr5lI75xityB4l5GziwCvHCroXY8Cob
	MhWQXccdFsJt9aBFJuK6wqlRami212NwKmgWqBrH+6x9UzIt51P0OXV0cALHiVLHQ26OXi0KV/yrV
	xLKGhuBHr4rjjaEFxIKiaeDzEcmveUp/PyAbi4y8iikMEyxXX3RiXNjxX9vfzgtkPbGzI8hZGtJWy
	idRxLqBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMOx-0000000GkZ0-1zGu;
	Fri, 04 Dec 2026 06:04:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMOv-0000000GkYO-2hCd
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 06:04:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D175F6124B;
	Fri,  4 Dec 2026 06:04:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426291F0092C;
	Fri,  4 Dec 2026 06:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364248;
	bh=7ZRVgUEjHc05QdZUjuHbn52rk06cxM1DgqdlNHZZhPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDqyVB08h+Dp2p4wOVOygOMzZmeuxSx6QxCHd9O2lBB6+xjx+Qbf5/cJ6jsyWzNe4
	 FYgufzx6qNHlLmkTlS6dllHWKGVG3zoEYmblawrj9BwOYNzwnssAPb3hJ/BLUSwUb6
	 oQxrFIK1T5xn+pliqWrC0G1D7COyz+Ya8X+S82IuRDuRIAG2rpVa/1+1JOij4hQ91z
	 YkIA7Al9i6XEuPVVvQoA7NQ3NE40/AcRfEdq4knIgs8lU+vgX6REFh5d8KRATPBQx8
	 hckqkgZylD8X0PfhsVxLp4yHfNiO8/iYRQOnzIyHDRuLlZKylttAmuQHxoY1S7mtxC
	 97jGHjkkLGxjg==
Message-ID: <sashiko-outbox-249176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] mtd: hyperbus: accept vmalloc'd bounce buffers
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261204054630.3443342-4-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
 <20261204054630.3443342-4-leeonion.muyu@gmail.com>
Date: Fri, 04 Dec 2026 06:04:07 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogaHlwZXJidXM6
IGFsbG93c192bWFsbG9jX2J1ZnMgYnlwYXNzZXMgRE1BIG9uIGhibWMtYW02NTQKICByZWFkcwot
IFtNZWRpdW1dIG10ZDogaHlwZXJidXM6IGFsbG93c192bWFsbG9jX2J1ZnMgZXhwb3NlcyB1bmNs
YW1wZWQgbXRkY2hhcgogIGt2bWFsbG9jKCkKLS0KCmNvbW1pdCAyOWMzZmNlMWU1NjM0ZmZiZTIx
ZGJlYjU2NTU5N2RhNTVhMWEwNzRlCkF1dGhvcjogUGluZyBMaSA8bGVlb25pb24ubXV5dUBnbWFp
bC5jb20+CgptdGQ6IGh5cGVyYnVzOiBhY2NlcHQgdm1hbGxvYydkIGJvdW5jZSBidWZmZXJzCgpU
aGlzIGNvbW1pdCBzZXRzIGFsbG93c192bWFsbG9jX2J1ZnMgb24gTVREIGRldmljZXMgcmVnaXN0
ZXJlZCB0aHJvdWdoCmh5cGVyYnVzX3JlZ2lzdGVyX2RldmljZSgpIHNvIHRoYXQgbXRkX2FsbG9j
X2J1ZigpIGNhbiBhbGxvY2F0ZSB2bWFsbG9jCmJvdW5jZSBidWZmZXJzIGZvciBIeXBlckJ1cyB0
cmFuc2ZlcnMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9oeXBlcmJ1cy9oeXBlcmJ1cy1j
b3JlLmMgYi9kcml2ZXJzL210ZC9oeXBlcmJ1cy9oeXBlcmJ1cy1jb3JlLmMKPiBpbmRleCA0ZDgw
NDdkNDNlNDhlLi5kNjFiZDRmYmM5NjZhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL2h5cGVy
YnVzL2h5cGVyYnVzLWNvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL2h5cGVyYnVzL2h5cGVyYnVz
LWNvcmUuYwo+IEBAIC0xMTQsNiArMTE0LDcgQEAgaW50IGh5cGVyYnVzX3JlZ2lzdGVyX2Rldmlj
ZShzdHJ1Y3QgaHlwZXJidXNfZGV2aWNlICpoYmRldikKPiAgCj4gIAloYmRldi0+bXRkLT5kZXYu
cGFyZW50ID0gZGV2Owo+ICAJbXRkX3NldF9vZl9ub2RlKGhiZGV2LT5tdGQsIG5wKTsKPiArCWhi
ZGV2LT5tdGQtPmFsbG93c192bWFsbG9jX2J1ZnMgPSB0cnVlOwo+ICAKPiAgCXJldCA9IG10ZF9k
ZXZpY2VfcmVnaXN0ZXIoaGJkZXYtPm10ZCwgTlVMTCwgMCk7Cj4gIAlpZiAocmV0KSB7CgpbU2V2
ZXJpdHk6IE1lZGl1bV0KQ2FuIHNldHRpbmcgYWxsb3dzX3ZtYWxsb2NfYnVmcyB1bmNvbmRpdGlv
bmFsbHkgcmVncmVzcyByZWFkIHRocm91Z2hwdXQgb24KaGJtYy1hbTY1NCBieSBieXBhc3Npbmcg
RE1BPwoKV2l0aCBhbGxvd3Nfdm1hbGxvY19idWZzIHNldCwgbXRkX2FsbG9jX2J1ZigpIHVzZXMg
a3ZtYWxsb2MoKnNpemUsCkdGUF9LRVJORUwpIGluc3RlYWQgb2YgbXRkX2ttYWxsb2NfdXBfdG8o
KS4gIEFib3ZlIFBBR0VfU0laRSwKa21hbGxvY19nZnBfYWRqdXN0KCkgZHJvcHMgX19HRlBfRElS
RUNUX1JFQ0xBSU0sIHNvIG1vZGVzdCBmcmFnbWVudGF0aW9uCnNlbmRzIGt2bWFsbG9jKCkgdG8g
dm1hbGxvYyBpbnN0ZWFkIG9mIGEgc21hbGxlciBjb250aWd1b3VzIG9yZGVyLgoKYW02NTRfaGJt
Y19kbWFfcmVhZCgpIHJlamVjdHMgdm1hbGxvYyBhZGRyZXNzZXMgdmlhICF2aXJ0X2FkZHJfdmFs
aWQodG8pLApzbyBhbTY1NF9oYm1jX3JlYWQoKSBmYWxscyBiYWNrIHRvIENQVSBtZW1jcHlfZnJv
bWlvKCkgZm9yIHRoZSBlbnRpcmUKdHJhbnNmZXIsIGxvc2luZyB0aGUgRE1BIHNwZWVkdXAgZnJv
bSAwMGM5Y2Y0OWE2MTMgKCJtdGQ6IGh5cGVyYnVzOgpoYm1jLWFtNjU0OiBBZGQgRE1BIHN1cHBv
cnQgZm9yIHJlYWRzIikuCgpNYWtpbmcgYWxsb3dzX3ZtYWxsb2NfYnVmcyBhIHBlci1jb250cm9s
bGVyIG9wdC1pbiB3b3VsZCBwcmVzZXJ2ZSBETUEgb24KaGJtYy1hbTY1NCB3aGlsZSBsZXR0aW5n
IENQVS1jb3B5IGNvbnRyb2xsZXJzIGxpa2UgcmVuZXNhcy1ycGMtaWYgb3B0IGluLgpUaGUgY29t
bWl0IG1lc3NhZ2UgYWxzbyBzYXlzIGJvdGggY3VycmVudCBjb250cm9sbGVycyBmYWxsIGJhY2sg
ZnJvbSBhIERNQQplbmdpbmUsIHdoZXJlYXMgcmVuZXNhcy1ycGMtaWYgaGFzIG5vIERNQSBzdXBw
b3J0LgoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgb3B0aW5nIEh5cGVyQnVzIGludG8gYWxsb3dz
X3ZtYWxsb2NfYnVmcyBleHBvc2UgYW4gdW5jbGFtcGVkCmFsbG9jYXRpb24gaW4gbXRkY2hhcl9y
ZWFkKCkgYW5kIG10ZGNoYXJfd3JpdGUoKT8KCkJvdGggZnVuY3Rpb25zIGNhcHR1cmUgc2l6ZSA9
IGNvdW50IGJlZm9yZSBjbGFtcGluZyBjb3VudCB0bwptdGQtPnNpemUgLSAqcHBvcywgdGhlbiBw
YXNzIHNpemUgdG8gbXRkX2FsbG9jX2J1ZigpLiAgV2l0aAphbGxvd3Nfdm1hbGxvY19idWZzIHNl
dCwgbXRkX2FsbG9jX2J1ZigpIGNhbGxzIGt2bWFsbG9jKCpzaXplLCBHRlBfS0VSTkVMKQpjYXBw
ZWQgb25seSBhdCBLTUFMTE9DX01BWF9TSVpFLCB3aXRoIG5vIHNpemUgYmFja29mZiB1bmRlciBw
cmVzc3VyZS4KCk9uIEFSTTY0IGtlcm5lbHMgd2l0aCAxNksgb3IgNjRLIHBhZ2VzLCBLTUFMTE9D
X01BWF9TSVpFIGlzIDMyIE1pQiBvcgo1MTIgTWlCLiAgQSByZWFkIG9yIHdyaXRlIHdpdGggYSBs
YXJnZSBjb3VudCB3aGVuIG9ubHkgYSBmZXcgYnl0ZXMgcmVtYWluCmluIGEgSHlwZXJCdXMgcGFy
dGl0aW9uIHRoZXJlZm9yZSByZXF1ZXN0cyB1cCB0byA1MTIgTWlCIG9mIG5vbi1zd2FwcGFibGUK
a2VybmVsIG1lbW9yeSwgcmlza2luZyByZWNsYWltIHN0YWxscywgc3B1cmlvdXMgLUVOT01FTSwg
b3IgT09NLgoKQ2xhbXBpbmcgc2l6ZSBhZnRlciBjb3VudCBpcyBib3VuZGVkIGJ5IG10ZC0+c2l6
ZSAtICpwcG9zIGluCm10ZGNoYXJfcmVhZCgpIGFuZCBtdGRjaGFyX3dyaXRlKCkgd291bGQgYXZv
aWQgYWxsb2NhdGluZyBtb3JlIHRoYW4gdGhlCnRyYW5zZmVyIGNhbiB1c2UuCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA0MDU0
NjMwLjM0NDMzNDItMS1sZWVvbmlvbi5tdXl1QGdtYWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlz
Y3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1tdGQvCg==
