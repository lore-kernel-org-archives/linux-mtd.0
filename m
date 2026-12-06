Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29BB606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 02:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RSaAk3gP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1Ms0nw7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kablEEqC2IEOezI0Kb1Ri1BjesSxYqK48mQFzm9DmFQ=; b=RSaAk3gPho0xJASD6FRd6LaU8i
	uP9/vLtqSb1eW//dTApOtyXoml/8PzIz4dPVSnYeNL+O3vuXA8+GCGPUlFqyHzxjP5+hmn0oXLiSW
	a9xP6/zsoIbQ9wl0EyYZDWyIW6gVcToCzgH3Ckq/2I7Ak40tB71IXHSX/XfKgncqxwHYH3jTrrtDZ
	L/kMr+91VqJc1YA4btGdje1ygE7cq4IK4MIqOXfLKVCN6Huyu5IBDeXzaNVV278ZQmbD2/+YR1cSS
	98lCbQ1Qcup1uuypglKIRqlU5uqJES4R0kuLpabbT6/fdTArotDIaYV8onK8ngRJUH29C6llfwsxg
	XqzJlNHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1kV-000000037W2-1rq3;
	Sun, 06 Dec 2026 02:13:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1kT-000000037Vt-14vS
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 02:13:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4991B6021E;
	Sun,  6 Dec 2026 02:13:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF751F0092B;
	Sun,  6 Dec 2026 02:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796523188;
	bh=p3JOFjf+XZdnItDNsrDy64Pc3bkJ4ne/MliN0tdTS68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j1Ms0nw7wXr0wXAHGZWEBV1T+z1jK4mQYxX5UaaO99u5/mi3tkep1XlBNpgVqqDdr
	 nyDQpevnUtlLBJd+jsme8n1sx47K1i14l7Gp74Fy8p3xGDHW9RzYiEFKNiBC5de50/
	 +pYDfQ8/J/rZuBUua8BdeENFSM2RvKC2yi26I23tDncQjMhzV3W4QiaXeIBrm8Z85h
	 1MDai0umo30Ih7jrs3D9VfhSIdDYSYhJfTmTrOWiSw6CMHMJvMNsP0jU42MHgbdfTJ
	 bPTjAQKYboV6JNIiD+0H/8hezePQFYXGEO+lRxZN4NJsL8Y6nOltJ49Zz6BOSkLDbC
	 IDe0fqkXFkWCg==
Message-ID: <sashiko-outbox-252051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: "Pengji Li" <wjjsn@qq.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org
Cc: "Richard Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Daniel
 Palmer" <daniel@0x0f.com>
In-Reply-To: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
Date: Sun, 06 Dec 2026 02:13:07 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGluYW5kOiBm
b3Jlc2VlOiBtaXNzaW5nIGZhc3QgMVMtMVMtMVMgcmVhZCBjYWNoZSBvcAogIGZvciBGUzM1TkQw
MUctUzFZMgotLQoKY29tbWl0IDI2OGViM2IwMTQ4MmQ0OWNlNTFjNmJiYTk1NjljM2UwMjlkZDI0
MzgKQXV0aG9yOiBQZW5namkgTGkgPHdqanNuQHFxLmNvbT4KCm10ZDogc3BpbmFuZDogZm9yZXNl
ZTogQWRkIHN1cHBvcnQgZm9yIEZTMzVORDAxRy1TMVkyCgpUaGlzIGNvbW1pdCBhZGRzIFNQSS1O
QU5EIHN1cHBvcnQgZm9yIHRoZSBGT1JFU0VFIEZTMzVORDAxRy1TMVkyIGZsYXNoCmNoaXAgd2l0
aCBpdHMgZ2VvbWV0cnksIEVDQyBjb25maWd1cmF0aW9uLCBhbmQgcmVhZCBjYWNoZSBvcCB2YXJp
YW50cy4KCkxpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LW10ZC8yMDIxMDgxMTA4
NDkyNC41MjI5My0xLWRhbmllbEAweDBmLmNvbS8KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRk
L25hbmQvc3BpL2ZvcmVzZWUuYyBiL2RyaXZlcnMvbXRkL25hbmQvc3BpL2ZvcmVzZWUuYwo+IGlu
ZGV4IDVmZjE4MzE2MDkyY2QuLmYzMjNmNWM5ODM2YzAgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9t
dGQvbmFuZC9zcGkvZm9yZXNlZS5jCj4gKysrIGIvZHJpdmVycy9tdGQvbmFuZC9zcGkvZm9yZXNl
ZS5jCj4gQEAgLTk0LDYgKzk0LDEzIEBAIHN0YXRpYyBpbnQgZjM1c3FiMDAyZ19lY2NfZ2V0X3N0
YXR1cyhzdHJ1Y3Qgc3BpbmFuZF9kZXZpY2UgKnNwaW5hbmQsIHU4IHN0YXR1cykKPiAgCXJldHVy
biAtRUlOVkFMOwo+ICB9Cj4gIAo+ICtzdGF0aWMgU1BJTkFORF9PUF9WQVJJQU5UUyhmczM1bmQw
MWdfcmVhZF9jYWNoZV92YXJpYW50cywKPiArCQlTUElOQU5EX1BBR0VfUkVBRF9GUk9NX0NBQ0hF
XzFTXzRTXzRTX09QKDAsIDIsIE5VTEwsIDAsIDApLAo+ICsJCVNQSU5BTkRfUEFHRV9SRUFEX0ZS
T01fQ0FDSEVfMVNfMVNfNFNfT1AoMCwgMSwgTlVMTCwgMCwgMCksCj4gKwkJU1BJTkFORF9QQUdF
X1JFQURfRlJPTV9DQUNIRV8xU18yU18yU19PUCgwLCAxLCBOVUxMLCAwLCAwKSwKPiArCQlTUElO
QU5EX1BBR0VfUkVBRF9GUk9NX0NBQ0hFXzFTXzFTXzJTX09QKDAsIDEsIE5VTEwsIDAsIDApLAo+
ICsJCVNQSU5BTkRfUEFHRV9SRUFEX0ZST01fQ0FDSEVfMVNfMVNfMVNfT1AoMCwgMSwgTlVMTCwg
MCwgMCkpOwo+ICsKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgZnMzNW5kMDFnX3JlYWRfY2Fj
aGVfdmFyaWFudHMgaW5jbHVkZQpTUElOQU5EX1BBR0VfUkVBRF9GUk9NX0NBQ0hFX0ZBU1RfMVNf
MVNfMVNfT1AoMCwgMSwgTlVMTCwgMCwgMCkgYmVmb3JlClNQSU5BTkRfUEFHRV9SRUFEX0ZST01f
Q0FDSEVfMVNfMVNfMVNfT1A/CgpVbmxpa2UgcmVhZF9jYWNoZV92YXJpYW50cyBpbiB0aGlzIGZp
bGUgYW5kIHRoZSBvdGhlciBTUEktTkFORCBkcml2ZXJzLApvbWl0dGluZyBvcGNvZGUgMHgwYiBm
b3JjZXMgMS1iaXQgU1BJIGJ1c2VzIHRvIHNlbGVjdCBvcGNvZGUgMHgwMyBpbgpzcGluYW5kX3Nl
bGVjdF9vcF92YXJpYW50KCkuCgpPbiBjb250cm9sbGVycyBzdWNoIGFzIHNwaS1xcGljLXNuYW5k
LCBxY29tX3NwaV9zdXBwb3J0c19vcCgpIGFjY2VwdHMKMHgwMyBkdXJpbmcgcHJvYmUsIGJ1dCBx
Y29tX3NwaV9yZWFkX3BhZ2UoKSAtPiBxY29tX3NwaV9jbWRfbWFwcGluZygpCm9ubHkgbWFwcyAw
eDBiIGZvciAxLWJpdCBjYWNoZSByZWFkcyBhbmQgZmFpbHMgcGFnZSByZWFkcyB3aXRoCi1FT1BO
T1RTVVBQLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC90ZW5jZW50XzFDMkVCMDUyOUJBN0YzNUVDM0QyOTgwMUYxNTQ3OTY2NzkwOUBxcS5j
b20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
