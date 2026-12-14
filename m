Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F18EB606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3fNTucw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yo2Y6Iaw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fQZGQjg2RRP3ScXB/MknoGsvoHSN/NM4JJWZnUxfZTY=; b=E3fNTucw69LvRZU7I4ER9cvSWc
	1UxufJgTDihz5UoLtHJNOnJ03ShQymSADliRNV3nhpaHCSbMRWttRN1S78C6pXPbAI3CEziA6QPu+
	+HlvScJlvl/RPpxqkljQoVMlQm/8QbpEmQeZob23O+L5A20t/UqNXAhL8r43qkjoZ8U/JEssQhK1p
	FQWOS7ng8/wGhCOyVCNS3Hp7Z7TrlH/LEfHs4MaSTXxyY8tjTuscLGu2gOzZc6z4t2ZZsBWauXByj
	/IHbXq0Mw2X2JPP2etilFft2ut0B2V7PLEtbLdRfwSKSL4f+JfWxElwp/9cd9sZ3mwq/x9ZPRZtFr
	rS2DdObw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd61b-00000007etj-1d2y;
	Mon, 14 Dec 2026 13:23:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd61a-00000007et9-0mvh
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:23:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5AAE161874;
	Mon, 14 Dec 2026 13:23:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98781F00936;
	Mon, 14 Dec 2026 13:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254609;
	bh=BIweKLWG9M88HLYUQXhWRaL1dXK0SdNHIOVzdTZKTIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yo2Y6IaweUsFQdj9WCmm0fypF2wHnkFhOMNwgrbHIUd/Y0TDbmjkgRCcQw8bInqjk
	 pZt/jNDNEODcVkQW/KPpN2Eos43u2aUkanQrjnT5l8UWcvVkVlToa4zHc4o2YS4tNI
	 etqmji+hq566StG8eN/+vazRr0UsH+66r+HvOC1q0B+e7JLORKFrMIQonRnbbmv6cP
	 4xFlr1Q5U8IXbEC4FcYNWsGPcZHiIRhRPxMDtqxD+E2Au4ECBj9NZUIy3bugI9/p8L
	 LhNkb1JZPQi273O4enwUUCspS6UvCL692DCq77+1yT1aodc96dRKNNI0B0XqxOc274
	 UBMVcD6EhDAGg==
Message-ID: <sashiko-outbox-268586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mtd: rawnand: diskonchip: size inftl parts[] for
 the worst-case partition count
To: "Fang Xieyan" <fangxy@xiaopeng.com>, miquel.raynal@bootlin.com
Cc: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261214131746.53932-2-fangxy@xiaopeng.com>
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
 <20261214131746.53932-2-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:23:28 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiByYXduYW5kOiBkaXNr
b25jaGlwOiB3cm9uZyBzdWJqZWN0IGluIEZpeGVzIHRyYWlsZXIgZm9yCiAgMWE3OGZmNmI0MTE0
Ci0tCgpjb21taXQgNWYwNTZhYTIwYmIzZmEzYzIxNzFmYjk1ZDcwMTM3OGE3NGUwODhlNQpBdXRo
b3I6IEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3BlbmcuY29tPgoKPiBtdGQ6IHJhd25hbmQ6IGRp
c2tvbmNoaXA6IHNpemUgaW5mdGwgcGFydHNbXSBmb3IgdGhlIHdvcnN0LWNhc2UgcGFydGl0aW9u
IGNvdW50Cj4KPiBpbmZ0bF9zY2FuX2JidCgpIGRlY2xhcmVzIHN0cnVjdCBtdGRfcGFydGl0aW9u
IHBhcnRzWzVdIG9uIGl0cyBzdGFjawo+IGFuZCBwYXNzZXMgaXQgdG8gaW5mdGxfcGFydHNjYW4o
KS4gIFRoZSBjYWxsZWUgd3JpdGVzIHBhcnRzW251bXBhcnRzXQo+IGZyb20gdGhyZWUgc2l0ZXM6
IGFuIElQTCBlbnRyeSB3aGVuIHNob3dfZmlybXdhcmVfcGFydGl0aW9uIGlzIHNldCwKPiB1cCB0
byBmb3VyIEJESy9CRFRMIGVudHJpZXMgZnJvbSB0aGUgaSA8IDQgbG9vcCwgYW5kIG9uZSBSZW1h
aW5kZXIKPiBlbnRyeSBhZnRlciB0aGUgbG9vcCAtLSBhIHdvcnN0IGNhc2Ugb2YgNi4gIFRoZSB0
YWlsIGVudHJ5IHdyaXRlcwo+IHBhc3QgdGhlIGNhbGxlcidzIGFycmF5Lgo+Cj4gRW5sYXJnZSBw
YXJ0c1tdIHRvIDYuICBUaGUgb3ZlcmZsb3cgaXMgcmVhY2hhYmxlIG9ubHkgd2hlbgo+IHNob3df
ZmlybXdhcmVfcGFydGl0aW9uICE9IDAsIHNvIHRoZSBkZWZhdWx0IHBhdGggaXMgdW5jaGFuZ2Vk
Owo+IG1lbXNldChwYXJ0cywgMCwgc2l6ZW9mKHBhcnRzKSkgYXQgdGhlIGNhbGwgc2l0ZSBzY2Fs
ZXMgd2l0aCB0aGUKPiBhcnJheSBhdXRvbWF0aWNhbGx5Lgo+Cj4gRml4ZXM6IDFhNzhmZjZiNDEx
NCAoIltNVERdIEZpeHVwcyBmb3IgdGhlIERpc2tPbkNoaXAgMjAwMSBNaWxsZW5uaXVtIGRyaXZl
ciIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBGYW5nIFhp
ZXlhbiA8ZmFuZ3h5QHhpYW9wZW5nLmNvbT4KCltTZXZlcml0eTogTG93XQpUaGUgc3ViamVjdCBp
biB0aGUgRml4ZXM6IHRyYWlsZXIgZG9lcyBub3QgbWF0Y2ggdGhlIGFjdHVhbCBjb21taXQKc3Vi
amVjdC4gIFNob3VsZCB0aGlzIGJlOgoKICBGaXhlczogMWE3OGZmNmI0MTE0ICgiW01URF0gRGlz
a09uQ2hpcDogU2NhbiB0aGUgZW50aXJlIGRldmljZSBmb3IgTWVkaWEgSGVhZGVycy4iKQoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIxNDEzMTc0Ni41MzkzMi0xLWZhbmd4eUB4aWFvcGVuZy5jb20/cGFydD0xCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRp
c2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtbXRkLwo=
