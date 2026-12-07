Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D179E606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 03:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sMecHBIe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onsGIIj+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V7p8Tw6+vE2EOXcqSw3ziQ11HrpSiMkGVD95ww2aNNM=; b=sMecHBIevAMAa3T1NaCzDy7VJP
	LrVY9dC1bnRlLO7ghxErEnZKvwdSuMjTMXzLnDsQ73eUOteTZTKVyMnZrei8n6bvt6ja4UH5sSmBv
	kLZhqbdqqnnov6pgb5kxefb+13hhp/FL+Jynd02LLFVZ3unOmNP9tyI9Mp+DRjmQCLjFhCpjcIpVd
	dFqEe3now02G9Q2x3LlAGE1FuMtLjTIa67vuUh0BMjFI95uV0NNWgB2oPKklOeNo3xfYf6j6DE7oH
	yH+0jXiyyQPWhaeFX8NOOJtieAOnjKLMs60+h1WsjcnkJh+aNLU9lv2o6lLPzIEWPQBxJYzk34ueP
	rgHqtOpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOyM-00000004UPt-1P9D;
	Mon, 07 Dec 2026 03:01:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOyE-00000004UP9-14d3
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 03:01:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9BDF5618E8;
	Mon,  7 Dec 2026 03:00:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6D31F00936;
	Mon,  7 Dec 2026 03:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612453;
	bh=OtBWd7XJNGzD0VqwzIgLejCCoQQx7qt264vUTsg5SL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=onsGIIj+p6w8fCRyyeT81xmSbAm/gfKVJqyGmZ5Vfh8ZeD4GmMjeJKAHxZteJUoK/
	 RkXl955qvEpxcIeizuF4ZhHP4THNYgGDCXHXPe5DatZqxMFXiuU5RwywhLTfV8wGW4
	 VHZY4CfiMAMDDQuVrrWbBO6AoKtadHoWeV7KZbRs7893FN0yjHbQEvVJ2xPCMwGQMB
	 TIqFY2Ie+3u+77gSDDXxZvt+Z7XHX64JR6ZlDzmoaKd4yqzVhnrAmaObndoKzOWf5F
	 NuRYVIAH7bM4iiQJaThqRtV88VpNEBtEN1ZBmmoVI2/M/OPJrgSdbjq3OntaNNNq89
	 lgGwRSt+H5ZJQ==
Message-ID: <sashiko-outbox-253154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] mtd: core: add per-device bounce buffer
 allocation helper
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261207023801.1784434-2-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
 <20261207023801.1784434-2-leeonion.muyu@gmail.com>
Date: Mon, 07 Dec 2026 03:00:52 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBtdGRfYWxsb2Nf
YnVmKCkgaW1wb3NlcyBubyB1cHBlciBib3VuZCBvbiB2bWFsbG9jIGJvdW5jZQogIGJ1ZmZlciBz
aXplCi0tCgpjb21taXQgZDRhYzJlZjQyYmMwNDkxNGFkMjJkMDY4MzRhNTY5YzdjNWZhZjc3ZgpB
dXRob3I6IFBpbmcgTGkgPGxlZW9uaW9uLm11eXVAZ21haWwuY29tPgoKbXRkOiBjb3JlOiBhZGQg
cGVyLWRldmljZSBib3VuY2UgYnVmZmVyIGFsbG9jYXRpb24gaGVscGVyCgpUaGlzIGNvbW1pdCBh
ZGRzIG10ZC0+YWxsb3dzX3ZtYWxsb2NfYnVmcyBhbG9uZyB3aXRoIG10ZF9hbGxvY19idWYoKSBh
bmQKbXRkX2ZyZWVfYnVmKCkgc28gZHJpdmVycyB0aGF0IGhhbmRsZSB2bWFsbG9jIGJ1ZmZlcnMg
Y2FuIHVzZSBrdm1hbGxvYygpCmluc3RlYWQgb2YgbXRkX2ttYWxsb2NfdXBfdG8oKS4KCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210ZGNvcmUuYyBiL2RyaXZlcnMvbXRkL210ZGNvcmUuYwo+
IGluZGV4IGIxNzBjMzE0NGNhOGYuLmJjNTE4NTdjMTM4MDEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVy
cy9tdGQvbXRkY29yZS5jCj4gKysrIGIvZHJpdmVycy9tdGQvbXRkY29yZS5jCj4gQEAgLTI1NjYs
NiArMjU2Niw1MyBAQCB2b2lkICptdGRfa21hbGxvY191cF90byhjb25zdCBzdHJ1Y3QgbXRkX2lu
Zm8gKm10ZCwgc2l6ZV90ICpzaXplKQo+ICB9Cj4gIEVYUE9SVF9TWU1CT0xfR1BMKG10ZF9rbWFs
bG9jX3VwX3RvKTsKPiAgCgpbIC4uLiBdCgo+ICt2b2lkICptdGRfYWxsb2NfYnVmKGNvbnN0IHN0
cnVjdCBtdGRfaW5mbyAqbXRkLCBzaXplX3QgKnNpemUpCj4gK3sKPiArCWlmICghSVNfRU5BQkxF
RChDT05GSUdfTU1VKSB8fCAhbXRkLT5hbGxvd3Nfdm1hbGxvY19idWZzKQo+ICsJCXJldHVybiBt
dGRfa21hbGxvY191cF90byhtdGQsIHNpemUpOwo+ICsKPiArCXJldHVybiBrdm1hbGxvYygqc2l6
ZSwgR0ZQX0tFUk5FTCB8IF9fR0ZQX05PV0FSTiB8IF9fR0ZQX05PUkVUUlkpOwo+ICt9CgpbU2V2
ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIG10ZF9hbGxvY19idWYoKSBjbGFtcCAqc2l6ZSB0byBhbiB1
cHBlciBib3VuZCBiZWZvcmUgY2FsbGluZwprdm1hbGxvYygpPwoKVW5saWtlIG10ZF9rbWFsbG9j
X3VwX3RvKCksIHdoaWNoIGNhcHMgKnNpemUgYXQgS01BTExPQ19NQVhfU0laRSwgdGhpcwpwYXRo
IHBhc3NlcyB0aGUgZnVsbCAqc2l6ZSBzdHJhaWdodCB0byBrdm1hbGxvYygpIHdpdGggbm8gZmFs
bGJhY2suCkNodW5rZWQgY2FsbGVycyBsaWtlIG10ZGNoYXJfcmVhZCgpIGFuZCBtdGRjaGFyX3dy
aXRlKCkgcGFzcyB0aGUgZnVsbApyZW1haW5pbmcgY291bnQgYW5kIHJlbHkgb24gdGhlIGhlbHBl
ciB0byBib3VuZCB0aGUgYm91bmNlIGJ1ZmZlci4KCk9uIGEgbWVtb3J5LWNvbnN0cmFpbmVkIGJv
YXJkIHdpdGggYSBsYXJnZSBmbGFzaCAoc3VjaCBhcyB0aGUgMzg0IE1pQgpSLUNhciBEMyBEcmFh
ayB3aXRoIGEgNjQgTWlCIFJQQy1JRiBIeXBlckZsYXNoKSwgYSBzaW5nbGUgbGFyZ2UgcmVhZCgp
Cm9yIHdyaXRlKCkgdGhlbiByZXF1ZXN0cyBvbmUgbXVsdGktdGVucy1vZi1NaUIgdW5hY2NvdW50
ZWQgdm1hbGxvYwpidWZmZXIgaW5zdGVhZCBvZiBzdHJlYW1pbmcgaW4gYm91bmRlZCBjaHVua3Mu
CgpUcmFuc2ZlcnMgdGhhdCBwcmV2aW91c2x5IHN1Y2NlZWRlZCBpbiBjaHVua3MgY2FuIHJlZ3Jl
c3MgdG8gLUVOT01FTQp3aGVuICpzaXplIGV4Y2VlZHMgZnJlZSBtZW1vcnksIDMyLWJpdCB2bWFs
bG9jIHNwYWNlLCBvciBJTlRfTUFYLCBvcgp3aGVuIF9fR0ZQX05PUkVUUlkgY2F1c2VzIG5vd2Fp
dCBwYWdlLXRhYmxlIGFsbG9jYXRpb24gZmFpbHVyZSB1bmRlcgptZW1vcnkgcHJlc3N1cmUgdmlh
IG1lbWFsbG9jX2FwcGx5X2dmcF9zY29wZSgpLgoKQW55IHRyYW5zZmVyIGxhcmdlciB0aGFuIEtN
QUxMT0NfTUFYX1NJWkUgYWxzbyBkcm9wcyBvZmYgdGhlIGNvbnRpZ3VvdXMKa21hbGxvYygpIGZh
c3QgcGF0aCBldmVuIHdoZW4gY29udGlndW91cyBtZW1vcnkgaXMgYXZhaWxhYmxlLiAgRnJlZWlu
ZwpsYXJnZSBwZXItc3lzY2FsbCB2bWFsbG9jIGJ1ZmZlcnMgY2FuIGFsc28gZXhjZWVkIGxhenlf
bWF4X3BhZ2VzKCksCnRyaWdnZXJpbmcgZ2xvYmFsIHZtYXAgcHVyZ2luZyBhbmQgY3Jvc3MtQ1BV
IFRMQiBzaG9vdGRvd25zLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNzAyMzgwMS4xNzg0NDM0LTEtbGVlb25pb24ubXV5dUBn
bWFpbC5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
