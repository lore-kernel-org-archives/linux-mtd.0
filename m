Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E18C606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WOml9oDn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut4sMZXF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b+5es6+TI9rtjTNB30jYq57+llMA3xU+LTVzcq55kRQ=; b=WOml9oDnrIOU84y/YplU0hb9pW
	v5Mng4/k2JMqCtPcbF8BTvAmqU3o3a1fNwoLJwmJm7/0c1qFvOvKgrKoKLLrwQ6xUdm7jG8dsHHqX
	zQ3ORXuQU/UQVARBYxfX+uXdRLtuGWoRP96Tp19XaI5C8Lb/D7/o0Ed7jERf0CH6i00fC7r+tao9s
	yO50jFWnbH0wrO0yO2dnchgiwuGgdwswGLWjIrkdLnlsrpfYImHj/UU1c3ltTwn5VOvKmX9nQ/F8x
	/690R/4acYCTqU6DYXs6Gl9PtW0Gic1cWg6ZglaDs6rj7JgIwlDQQUgcx0bkdE+NBmHU/kWSQflMl
	E1QxMt9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd62g-00000007fEn-3jAQ;
	Mon, 14 Dec 2026 13:24:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd62f-00000007fEY-2fSX
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:24:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10E1C609ED;
	Mon, 14 Dec 2026 13:24:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD6B1F00936;
	Mon, 14 Dec 2026 13:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254676;
	bh=0sv+4Af1pqAd+I/2VeLZqFPRYPQWLb6n2V4o/v+Gn7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ut4sMZXFg8SSFlNpOIbVTmCAmfx3nm8euun6LQEZp9VH4r/1YrHsrAR85AvopVvDK
	 GApJLr4iZ07QFnCut1NhG+L7Mh8rapAvA1iwVJc6DkndY0aJ38yWFX5MeBWzeCV44t
	 GwD3l3P85WIzsddSlUA0LwPGHHeyZLr+QSCax4DzJ9pRTbXkKKp8IQnW3H2CemIUVf
	 bPHWePPqPwiuYUP69D6+2tizj/IE/nYY/BJQ0Ye5fLZMI+pSjSQpymGY78WQt8eVac
	 iggY6/88rY40nfyFEK0fOMuT8TJ3FkwSJxCX0urzWUmnRsp/mHEj7DbQttBqqaMoKU
	 dCH3zwJ/B5f+w==
Message-ID: <sashiko-outbox-268589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mtd: rawnand: diskonchip: size nftl parts[] for the
 worst-case partition count
To: "Fang Xieyan" <fangxy@xiaopeng.com>, miquel.raynal@bootlin.com
Cc: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261214131746.53932-3-fangxy@xiaopeng.com>
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
 <20261214131746.53932-3-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:24:34 +0000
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
b25jaGlwOiB3cm9uZyBjb21taXQgc3ViamVjdCBpbiBGaXhlcyB0cmFpbGVyCi0tCgpjb21taXQg
MjRiMjZiMmNjODI2MTkyNWQ0MTdhNTJlNDYxOTIzZjAyYzVjZTQ2OApBdXRob3I6IEZhbmcgWGll
eWFuIDxmYW5neHlAeGlhb3BlbmcuY29tPgoKPiBtdGQ6IHJhd25hbmQ6IGRpc2tvbmNoaXA6IHNp
emUgbmZ0bCBwYXJ0c1tdIGZvciB0aGUgd29yc3QtY2FzZSBwYXJ0aXRpb24gY291bnQKPgo+IG5m
dGxfc2Nhbl9iYnQoKSBkZWNsYXJlcyBzdHJ1Y3QgbXRkX3BhcnRpdGlvbiBwYXJ0c1syXSBvbiBp
dHMgc3RhY2sKPiBhbmQgcGFzc2VzIGl0IHRvIG5mdGxfcGFydHNjYW4oKS4gIFRoZSBjYWxsZWUg
d3JpdGVzIHBhcnRzW251bXBhcnRzXQo+IGZyb20gdGhyZWUgc2l0ZXM6IGEgRmlybXdhcmUgLyBN
ZWRpYSBIZWFkZXIgZW50cnkgd2hlbgo+IHNob3dfZmlybXdhcmVfcGFydGl0aW9uIGlzIHNldCwg
dGhlIEJEVEwgZW50cnksIGFuZCBvbmUgUmVtYWluZGVyCj4gZW50cnkgd2hlbiBvZmZzIDwgbXRk
LT5zaXplIC0tIGEgd29yc3QgY2FzZSBvZiAzLiAgVGhlIHRhaWwgZW50cnkKPiB3cml0ZXMgcGFz
dCB0aGUgY2FsbGVyJ3MgYXJyYXkuCj4KPiBFbmxhcmdlIHBhcnRzW10gdG8gMy4gIFRoZSBvdmVy
ZmxvdyBpcyByZWFjaGFibGUgb25seSB3aGVuCj4gc2hvd19maXJtd2FyZV9wYXJ0aXRpb24gIT0g
MCwgc28gdGhlIGRlZmF1bHQgcGF0aCBpcyB1bmNoYW5nZWQ7Cj4gbWVtc2V0KHBhcnRzLCAwLCBz
aXplb2YocGFydHMpKSBhdCB0aGUgY2FsbCBzaXRlIHNjYWxlcyB3aXRoIHRoZQo+IGFycmF5IGF1
dG9tYXRpY2FsbHkuCj4KPiBGaXhlczogMWE3OGZmNmI0MTE0ICgiW01URF0gRml4dXBzIGZvciB0
aGUgRGlza09uQ2hpcCAyMDAxIE1pbGxlbm5pdW0gZHJpdmVyIikKPiBDYzogc3RhYmxlQHZnZXIu
a2VybmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3Blbmcu
Y29tPgoKW1NldmVyaXR5OiBMb3ddClRoZSBzdWJqZWN0IGluIHRoZSBGaXhlczogdGFnIGRvZXMg
bm90IG1hdGNoIHRoZSBhY3R1YWwgY29tbWl0IHN1YmplY3QuClNob3VsZCB0aGlzIGJlOgoKICBG
aXhlczogMWE3OGZmNmI0MTE0ICgiW01URF0gRGlza09uQ2hpcDogU2NhbiB0aGUgZW50aXJlIGRl
dmljZSBmb3IgTWVkaWEgSGVhZGVycy4iKQoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNDEzMTc0Ni41MzkzMi0xLWZhbmd4eUB4
aWFvcGVuZy5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
