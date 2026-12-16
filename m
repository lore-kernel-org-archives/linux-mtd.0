Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487F7606B718
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oSUVJxnt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=n3C6WBiI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qv/al8JFbjZcn5MSZr/27VsqglFgnbFHBBFl7fJnlfM=; b=oSUVJxnttbRZ3mRmseS1OaCrMX
	Enq4IZy2sX4CIGk2i+FyqvYo+nBIxTkTrVzwN7rk9jgaEKBSZ3NsWZngYUl581LGpvelLEgEasST9
	QC8Cp1kY31i2VNXqW73Fpe/8NEVgXvihX8f6M1XndNiTokah+tg8J37HX4PUirdIBpbgYVwcLKONb
	hlgal8Ox0xqlNAMqd4zU1bsu+V3GS3uKNnwoFL63XBq6IXefwEg78A0Y0wDaATOfnZ2FxqS6YfJCU
	fE0YMpI5KUbCkyNFqs7Gvuo7T1HfsYMW6pqkHNrZAYMtMg3Bxol/EKjIo2lOQu+tSQlkUalkMINAJ
	IeXKuIZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmCz-0000000DMzy-1R0D;
	Wed, 16 Dec 2026 10:26:05 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmCw-0000000DMy5-2Qf1
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:26:04 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4928B1A1ADD;
	Wed, 16 Dec 2026 10:25:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1003960887;
	Wed, 16 Dec 2026 10:25:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 542B1103C1E93;
	Wed, 16 Dec 2026 11:25:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797416758; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+DMRsY76UN2qoCYZRfS7sDCCm/hbThaOVBhW0Uof34o=;
	b=n3C6WBiI0y0bNYv+J285TCYDZX7tQc5SqpZMW2dzxJyBbv3bD6B41ko1ygTjAD3dYhSQMb
	K6/zmc+mx+xesv4Yv2CeIwQrjaOmUwDqo1bip4UO+VRz/DIsIvjEqoU+QxogfaWLZnK67l
	HrTwLTfmKvAq0vbPFu0B5bX3WQuO8f6zbjNjV1Ly1m8iCheNZ1hrUJAhjz2aARERtkbX7l
	03l4TwckZOhuYEfIvQT6+lO27KcBMNSofqpbd+UCU4BKvd48IlHil5l2SKOvYnRJzTyYLw
	73n+4JaYaUOOEDdJIixjmw5wZ9hJm432BPLbm2SyXIygmcyD6QBN3YveVrX+pg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>,  "Richard Weinberger"
 <richard@nod.at>,  linux-mtd@lists.infradead.org,
  sashiko-reviews@lists.linux.dev,  "Vignesh Raghavendra" <vigneshr@ti.com>
Subject: Re: [PATCH v2] mtd: rawnand: omap_elm: arm the IRQ after the
 controller is initialized
In-Reply-To: <sashiko-outbox-263408@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 11 Dec 2026 12:38:50 +0000")
References: <sashiko-outbox-262919@kernel.org>
	<20261211122329.1163887-1-yuanfuxie@stu.pku.edu.cn>
	<sashiko-outbox-263408@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 11:25:54 +0100
Message-ID: <87qzfhed3h.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_022602_763384_63DF1A16 
X-CRM114-Status: GOOD (  21.41  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTEvMTIvMjAyNiBhdCAxMjozODo1MCBHTVQsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3Jv
dGU6Cgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3
IGZvdW5kIDIgcG90ZW50aWFsCj4gaXNzdWVzIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1bV0gbXRk
OiBvbWFwX2VsbTogZWxtX3Byb2JlKCkgbGVhdmVzIEVMTV9QQUdFX0NUUkwgYW5kCj4gICBFTE1f
SVJRU1RBVFVTWzc6MF0gZGlydHkKPiAtIFtMb3ddIG10ZDogcmF3bmFuZDogb21hcF9lbG06IGNv
bW1pdCBtZXNzYWdlIG1pc3N0YXRlcyBwcmUtcGF0Y2ggSVJRCj4gICBjcmFzaCBtb2RlCj4gLS0K
Pgo+IGNvbW1pdCA1MjNmY2YzMjNiNDM5ZjJmODEzYjUyYjg0ZmE1MGVlZDc3ZDUyNTY4Cj4gQXV0
aG9yOiBZdWFuZnUgWGllIDx5dWFuZnV4aWVAc3R1LnBrdS5lZHUuY24+Cj4KPiBtdGQ6IHJhd25h
bmQ6IG9tYXBfZWxtOiBhcm0gdGhlIElSUSBhZnRlciB0aGUgY29udHJvbGxlciBpcyBpbml0aWFs
aXplZAo+Cj4gVGhpcyBjb21taXQgbW92ZXMgZGV2bV9yZXF1ZXN0X2lycSgpIGluIGVsbV9wcm9i
ZSgpIGFmdGVyIHJ1bnRpbWUgUE0KPiBlbmFibGVtZW50LCBJUlEgbWFza2luZy9jbGVhcmluZywg
YW5kIGNvbXBsZXRpb24gaW5pdGlhbGl6YXRpb24sIGFuZAo+IHJlaW5pdGlhbGl6ZXMgZWxtX2Nv
bXBsZXRpb24gYXQgdGhlIHN0YXJ0IG9mIGVsbV9kZWNvZGVfYmNoX2Vycm9yX3BhZ2UoKS4KPgo+
IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMTEwODQwNDMuNDM0NjA0LTEt
eXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNuCj4KPj4gQSBib290bG9hZGVyIGNhbiBsZWF2ZSB0aGUg
cGFnZS12YWxpZCBpbnRlcnJ1cHQgbGF0Y2hlZCBpbgo+PiBFTE1fSVJRU1RBVFVTIHdpdGggdGhl
IHBhZ2UgaW50ZXJydXB0IGVuYWJsZWQuICBBcyBzb29uIGFzCj4+IGRldm1fcmVxdWVzdF9pcnEo
KSBoYXMgcnVuLCBlbG1faXNyKCkgY29tcGxldGVzIGVsbV9jb21wbGV0aW9uIGFuZCB0aGUKPj4g
ZG9uZSBjb3VudCBzdGF5cyBzZXQsIHNvIHRoZSBmaXJzdCBlbG1fZGVjb2RlX2JjaF9lcnJvcl9w
YWdlKCkgcmV0dXJucwo+PiBmcm9tIHdhaXRfZm9yX2NvbXBsZXRpb24oKSBiZWZvcmUgdGhlIEVM
TSBoYXMgbG9jYXRlZCB0aGUgZXJyb3JzLCBhbmQKPj4gZXZlcnkgbGF0ZXIgZGVjb2RlIGlzIG9m
ZiBieSBvbmUuCj4KPiBbU2V2ZXJpdHk6IExvd10KPiBJcyB0aGlzIGRlc2NyaXB0aW9uIG9mIHRo
ZSBwcmUtcGF0Y2ggZmFpbHVyZSBhY2N1cmF0ZT8KPgo+IEJlZm9yZSB0aGlzIHBhdGNoLCBkZXZt
X3JlcXVlc3RfaXJxKCkgcmFuIGJlZm9yZSBwbV9ydW50aW1lX2dldF9zeW5jKCkgYW5kCj4gaW5p
dF9jb21wbGV0aW9uKCkuICBBbiBpbW1lZGlhdGUgaW50ZXJydXB0IHdvdWxkIHJlYWQgRUxNX0lS
UVNUQVRVUyB3aGlsZQo+IHVuY2xvY2tlZCBhbmQgdGhlbiBjYWxsIGNvbXBsZXRlKCkgb24gYSB6
ZXJvZWQgY29tcGxldGlvbiwgY2F1c2luZyBhIE5VTEwKPiBwb2ludGVyIGRlcmVmZXJlbmNlIGlu
IHN3YWtlX3VwX2xvY2tlZCgpLgo+Cj4gRXZlbiB3aXRob3V0IHRoYXQgY3Jhc2gsIGluaXRfY29t
cGxldGlvbigpIHJhbiBhZnRlcndhcmQgYW5kIHJlc2V0IGRvbmUgdG8KPiAwLCBzbyBhIHByb2Jl
LXRpbWUgaW50ZXJydXB0IGNvdWxkIG5vdCBsZWF2ZSB0aGUgZG9uZSBjb3VudCBzZXQgZm9yIHRo
ZQo+IGZpcnN0IGVsbV9kZWNvZGVfYmNoX2Vycm9yX3BhZ2UoKS4KPgo+PiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9tdGQvbmFuZC9yYXcvb21hcF9lbG0uYyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L29t
YXBfZWxtLmMKPj4gaW5kZXggNjczNmRhYzI2YjJkMi4uMTgxZjhiZGQ5MTAyMiAxMDA2NDQKPj4g
LS0tIGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvb21hcF9lbG0uYwo+PiArKysgYi9kcml2ZXJzL210
ZC9uYW5kL3Jhdy9vbWFwX2VsbS5jCj4KPiBbIC4uLiBdCj4KPj4gQEAgLTQxNSw4ICs0MTAsMjEg
QEAgc3RhdGljIGludCBlbG1fcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPj4g
IAkJcmV0dXJuIHJldDsKPj4gIAl9Cj4+ICAKPj4gKwllbG1fd3JpdGVfcmVnKGluZm8sIEVMTV9J
UlFFTkFCTEUsIDApOwo+PiArCWVsbV93cml0ZV9yZWcoaW5mbywgRUxNX0lSUVNUQVRVUywgSU5U
Ul9TVEFUVVNfUEFHRV9WQUxJRCk7Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBTaG91bGQgZWxt
X3Byb2JlKCkgYWxzbyBjbGVhciBFTE1fUEFHRV9DVFJMIGFuZCB0aGUgcGVyLXZlY3RvciBzdGF0
dXMgYml0cwo+IChCSVQoMCkuLkJJVCg3KSkgaW4gRUxNX0lSUVNUQVRVUz8KPgo+IE9uIHBsYXRm
b3JtcyB3aGVyZSBFTE0gaXMgbm90IHJlc2V0IGJlZm9yZSBwcm9iZSAoc3VjaCBhcyBUSSBLMyBB
TTY0L0FNNjIKPiB3aXRoIHRpLGFtNjQtZWxtKSwgYm9vdGxvYWRlciBzdGF0ZSBpbiB0aG9zZSBy
ZWdpc3RlcnMgcGVyc2lzdHMgaW50bwo+IGVsbV9wcm9iZSgpLgo+Cj4gQmVjYXVzZSBlbG1fY29u
ZmlndXJlX3BhZ2VfbW9kZSgpIG9ubHkgcmVhZC1tb2RpZnktd3JpdGVzIEVMTV9QQUdFX0NUUkwg
Zm9yCj4gc2VjdG9ycyB3aXRoIGVycm9yX3JlcG9ydGVkIHNldCwgYSBzdGFsZSBiaXQgZm9yIGFu
IHVudXNlZCBzZWN0b3IgaXMgbmV2ZXIKPiBjbGVhcmVkIG9yIHN0YXJ0ZWQuICBUaGF0IHByZXZl
bnRzIElOVFJfU1RBVFVTX1BBR0VfVkFMSUQgZnJvbSBhc3NlcnRpbmcKPiBhbmQgaGFuZ3Mgd2Fp
dF9mb3JfY29tcGxldGlvbigpIGluZGVmaW5pdGVseS4KPgo+IFN0YWxlIHBlci12ZWN0b3Igc3Rh
dHVzIGJpdHMgQklUKDApLi5CSVQoNykgbGVmdCBsYXRjaGVkIGluIEVMTV9JUlFTVEFUVVMKPiBj
YW4gYWxzbyBjYXVzZSBwcmVtYXR1cmUgcGFnZS12YWxpZCBjb21wbGV0aW9uIGJlZm9yZSBlbG1f
c3RhcnRfcHJvY2Vzc2luZygpCj4gZmluaXNoZXMgdGhlIG5ld2x5IGxvYWRlZCBzeW5kcm9tZXMu
Cj4KPiBDbGVhcmluZyBFTE1fUEFHRV9DVFJMIHRvIDAgYW5kIGNsZWFyaW5nIGFsbCBzdGF0dXMg
Yml0cyBpbiBFTE1fSVJRU1RBVFVTCj4gKG9yIHNvZnQtcmVzZXR0aW5nIHRoZSBtb2R1bGUpIGlu
IGVsbV9wcm9iZSgpIHdvdWxkIHNhbml0aXplIHRoZSBsZWZ0b3Zlcgo+IGJvb3Rsb2FkZXIgc3Rh
dGUuCgpJJ20gbm90IHN1cmUgdGhlc2UgY29tbWVudHMgYXJlIHRvdGFsbHkgcmVsZXZhbnQuIEZv
ciBleGFtcGxlLCBpdCBpcyBub3QKcG9zc2libGUgdG8gaGF2ZSBhbiAidW51c2VkIHNlY3RvciIg
aW4gTGludXggdGhhdCB3b3VsZCBiZSB1c2VkIGluClUtQm9vdC4gQnkgZGVmaW5pdGlvbiB0aGUg
Y2hpcCBnZW9tZXRyaWVzIGFyZSBpZGVudGljYWwgYW5kIHRoZSBFQ0MKY29uZmlndXJhdGlvbiAq
bXVzdCogYmUgaWRlbnRpY2FsLgoKSXQgaXMgYW55d2F5IG5vdCBhIGJhZCBpZGVhIHRvIGNsZWFy
IHRob3NlIHJlZ2lzdGVycyBjb3JyZWN0bHkgYW5kIHRvCmJlIG1vcmUgYWNjdXJhdGUgaW4gdGhl
IGNvbW1pdCBsb2cuCgpQbGVhc2Ugc2VuZCBhIHYyIHdpdGggdGhpcyBmaXhlZC4KClRoYW5rcywK
TWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
