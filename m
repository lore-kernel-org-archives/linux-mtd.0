Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FD1606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 06:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c3B2TPZf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTAaWzKi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vVuay1qmH90BRipCvUk4w5HKfIZA5OfqpY61psW9LA0=; b=c3B2TPZfNt4Aw4EgGarxPuDHQI
	+FkQxYtb8nPr+cmcYhHJeHZ9myBxVe5rlFPvm8mGf4kgB+2Gz/vmbp+hAFyEc3ZtmliUsMKrfTe/s
	xF6XK36iez9nN9xagFKjAUR4U0Xhhfwnhge5QJ1WWOmYSELBjq2rGa04tpEYGUQPJn1preMedzPSU
	1YSod04aHi7cyHhMcvQ8GoThAYpDiYUs7h59+Mmec9Tyk9/WU3102bwgjKwWcb2splrBAvWDfSfL9
	RVqr6Gtk2PepmEoiUg7ofrd42qndT4QOUy3OhI7OCHLWLXaxCjkuesUlSx9WkC06F6uHv/HhTA2vg
	1PPMTQVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMP9-0000000Gkbv-2eI2;
	Fri, 04 Dec 2026 06:04:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMP6-0000000GkbI-0lPp
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 06:04:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EFD762090;
	Fri,  4 Dec 2026 06:04:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF5D1F000C2;
	Fri,  4 Dec 2026 06:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364259;
	bh=gbSsmtUyoYyxT13VBro+VsxJyU14Vr8kFrq6x410AWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZTAaWzKige0HrlVMnLZD6tNzLIcRw+gkCCbkbON+gcXskPDBiIBxJtudZe1N4SX9z
	 FsWZateWqjN7I9Uz0PkftUs9X15aQO2nqbaMlyeBe3UAC1kTbfJW9X/Sfu+0b6wCLM
	 JWKSnuo9Lip3M2hdTnsV/9IpSCNhuCvrnrLp/wTQLiYuSF+pkRi1QJslbvKvrOalNh
	 +QChzc5oHUQdn8q0tgFZrPbe8Tdftitxtgl0JGzJMepqf+3kUfJ6R01aiGJgaZH+3i
	 U9X0wMoaqOihFqd7WnggzX6KMLnV4Hv5wq8f49uibRN6ts9IPYAn23BqYM72naC/rK
	 KuyaZz/ROWJtg==
Message-ID: <sashiko-outbox-249177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] mtd: onenand: samsung: accept vmalloc'd bounce
 buffers
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261204054630.3443342-5-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
 <20261204054630.3443342-5-leeonion.muyu@gmail.com>
Date: Fri, 04 Dec 2026 06:04:18 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBvbmVuYW5kOiBz
YW1zdW5nOiB2bWFsbG9jIGJ1ZmZlcnMgZGVtb3RlIHVuYWxpZ25lZAogIFM1UEMxMTAgcmVhZHMg
dG8gUElPCi0tCgpjb21taXQgNjZjZTg3MmJjZTYxYmU1NmExYWVhNGExYmMwZTdiYzBkMjQxZTMw
MwpBdXRob3I6IFBpbmcgTGkgPGxlZW9uaW9uLm11eXVAZ21haWwuY29tPgoKbXRkOiBvbmVuYW5k
OiBzYW1zdW5nOiBhY2NlcHQgdm1hbGxvYydkIGJvdW5jZSBidWZmZXJzCgpUaGlzIGNvbW1pdCBz
ZXRzIG10ZC0+YWxsb3dzX3ZtYWxsb2NfYnVmcyB0byB0cnVlIGluIHMzY19vbmVuYW5kX3Byb2Jl
KCkKc28gbXRkY2hhciB0cmFuc2ZlcnMgY2FuIGFsbG9jYXRlIHZtYWxsb2MgYm91bmNlIGJ1ZmZl
cnMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL29uZW5hbmQvb25lbmFuZF9zYW1z
dW5nLmMgYi9kcml2ZXJzL210ZC9uYW5kL29uZW5hbmQvb25lbmFuZF9zYW1zdW5nLmMKPiBpbmRl
eCA4YzJkMzg2NmE2ZDZkLi5hNTAwMDkzNDViNWNiIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRk
L25hbmQvb25lbmFuZC9vbmVuYW5kX3NhbXN1bmcuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQv
b25lbmFuZC9vbmVuYW5kX3NhbXN1bmcuYwo+IEBAIC05MzEsNiArOTMxLDggQEAgc3RhdGljIGlu
dCBzM2Nfb25lbmFuZF9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQo+ICAJaWYg
KHMzY19yZWFkX3JlZyhNRU1fQ0ZHX09GRlNFVCkgJiBPTkVOQU5EX1NZU19DRkcxX1NZTkNfUkVB
RCkKPiAgCQlkZXZfaW5mbygmb25lbmFuZC0+cGRldi0+ZGV2LCAiT25lTkFORCBTeW5jLiBCdXJz
dCBSZWFkIGVuYWJsZWRcbiIpOwo+ICAKPiArCW10ZC0+YWxsb3dzX3ZtYWxsb2NfYnVmcyA9IHRy
dWU7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyBlbmFibGluZyBhbGxvd3Nfdm1hbGxvY19idWZz
IGRlbW90ZSB1bmFsaWduZWQgUzVQQzExMCByZWFkcyBmcm9tIERNQQp0byBDUFUgUElPPwoKQ29u
dHJhcnkgdG8gdGhlIGNvbW1pdCBtZXNzYWdlLCBzNXBjMTEwX3JlYWRfYnVmZmVycmFtKCkgZG9l
cyBub3QgbWFwIGEKY3Jvc3MtcGFnZSB2bWFsbG9jIGJ1ZmZlciBwYWdlIGJ5IHBhZ2U7IGl0IGJh
aWxzIG91dCB0byBQSU8gbWVtY3B5X2Zyb21pbygpCndoZW5ldmVyIGEgc2luZ2xlLXBhZ2UgdHJh
bnNmZXIgY3Jvc3NlcyBhIFBBR0VfU0laRSBib3VuZGFyeToKCmRyaXZlcnMvbXRkL25hbmQvb25l
bmFuZC9vbmVuYW5kX3NhbXN1bmcuYzpzNXBjMTEwX3JlYWRfYnVmZmVycmFtKCkgewoJLi4uCglp
ZiAoYnVmID49IGhpZ2hfbWVtb3J5KSB7CgkJc3RydWN0IHBhZ2UgKnBhZ2U7CgoJCWlmICgoKHNp
emVfdCkgYnVmICYgUEFHRV9NQVNLKSAhPQoJCSAgICAoKHNpemVfdCkgKGJ1ZiArIGNvdW50IC0g
MSkgJiBQQUdFX01BU0spKQoJCQlnb3RvIG5vcm1hbDsKCS4uLgp9CgpXaXRoIGFsbG93c192bWFs
bG9jX2J1ZnMgc2V0LCBtdGRjaGFyX3JlYWQoKSBhbGxvY2F0ZXMgdmlhIGt2bWFsbG9jKCkKaW5z
dGVhZCBvZiBoYWx2aW5nIGNvbnRpZ3VvdXMga21hbGxvYygpIGFsbG9jYXRpb25zLCBzbyBtdWx0
aS1wYWdlIHJlYWRzCmZhbGwgYmFjayB0byB2bWFsbG9jKCkgcmVhZGlseSB1bmRlciBmcmFnbWVu
dGF0aW9uIGJlY2F1c2UKa21hbGxvY19nZnBfYWRqdXN0KCkgc3RyaXBzIF9fR0ZQX0RJUkVDVF9S
RUNMQUlNIGFib3ZlIFBBR0VfU0laRS4KCldoZW4gcmVhZGluZyBmcm9tIGEgNC1ieXRlLWFsaWdu
ZWQsIG5vbi13cml0ZXNpemUtYWxpZ25lZCBvZmZzZXQsCm9uZW5hbmRfcmVhZF9vcHNfbm9sb2Nr
KCkgYWR2YW5jZXMgYnVmIGJ5IHdyaXRlc2l6ZSAtIGNvbHVtbiBhZnRlciB0aGUKaW5pdGlhbCBw
YXJ0aWFsIHBhZ2UsIHNvIDUwJSAoMiBLaUIpIHRvIDEwMCUgKDQgS2lCKSBvZiBsYXRlciBmdWxs
LXBhZ2UKcmVhZHMgY3Jvc3MgUEFHRV9TSVpFIGFuZCBkZW1vdGUgdG8gUElPIGluc3RlYWQgb2Yg
dXNpbmcgZG1hX21hcF9zaW5nbGUoKS4KCkV2ZW4gZm9yIGFsaWduZWQgcmVhZHMsIGZhbGxpbmcg
ZGlyZWN0bHkgdG8gdm1hbGxvYygpIGFkZHMgdm1hbGxvYyBQVEUvVExCCm92ZXJoZWFkLCBwZXIt
cGFnZSB2bWFsbG9jX3RvX3BhZ2UoKSB3YWxrcywgYW5kIGttYXBfYXRvbWljX3BmbigpIGNhY2hl
Cm1haW50ZW5hbmNlIGluIGRtYV9jYWNoZV9tYWludF9wYWdlKCkgb24gMzItYml0IEFSTSB3aXRo
IENPTkZJR19ISUdITUVNLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNDA1NDYzMC4zNDQzMzQyLTEtbGVlb25pb24ubXV5dUBn
bWFpbC5jb20/cGFydD00CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
