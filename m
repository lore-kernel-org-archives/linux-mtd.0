Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B939C606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 08:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uny/YUUE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5XOuSWG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77Nvmt94kPjpKFnPUt/o28aSNiNzZk0ULyiezyicptg=; b=uny/YUUEJUzgbon2SUyGWauOBC
	tMQ+aIv0Q7+Ed69GNVpJ+Q+r/uc/ez8PvIVYN9aMQ2hc4FJL75lvS0TTfcmkuNkJPUwZ6chVIvcnK
	5Dm65tugxawQV/xkr3yP11zw2Rr/Jcj66saBHCMnYkPIk5r5l00SK/xkL5ke+C/iuFgY9gpDUdX0j
	fJwBQFmZygwdeux0/qoZMEytepYBLLcl5EnzToHccKFJUrV3dx7eCy1sieq2gVaf2x8ehxiq3kJmH
	+mc6zVIX1jQQUUALEGnCsOdLD9UCTVDvCyt/AcNp7p/96VsHwk9pcMvxFSNmRU9OvXbXdg+R58eax
	owUKpMtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ25P-0000000DpSo-0COJ;
	Thu, 03 Dec 2026 08:22:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ25M-0000000DpSN-3xN7
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 08:22:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4FAED45232;
	Thu,  3 Dec 2026 08:22:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027871F00893;
	Thu,  3 Dec 2026 08:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286156;
	bh=jghDweeGC7g75xI8+kFejpul4d1uxu6mqg284QR2oLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n5XOuSWGnZQGaO4IuO8uApsm/qlAusKQ8m+KG1w0ccXDa2fEnybcb99D3bccIJvP6
	 8jD5C5wzj9RNLLcjniVpuJMmM6SHAz6+6nSyTIeL9gRxcgeVi6JNIZ6E3UMfMBhRw2
	 Wcp+AYzeeYRlb1xNgFGhL2kbZA8Ch+t74D0WvISB91rCX3TP810C08cohla20v1N7/
	 jSyP48tuCNbuL0tPZf90+dHDCJwz6rBOl4/Dck4+4YiIupldTYnlYRXS5ipCNwUS07
	 Po7bHZx3UCrxTclPdk2KDZxY/0Pkux4GD//Db8+y8AmY861bDKlHWVrlhkA0VXQvSm
	 YI5UI/LdgdPDg==
Message-ID: <sashiko-outbox-247349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: mtdpart: fix overflow check for partition offset
 and size
To: "Fang Xieyan" <fangxy@xiaopeng.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261203080547.15619-1-fangxy@xiaopeng.com>
References: <20261203080547.15619-1-fangxy@xiaopeng.com>
Date: Thu, 03 Dec 2026 08:22:35 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBjb21taXQgbWVzc2Fn
ZSBvbWl0cyBwYXJlbnRfc2l6ZSBjaGFuZ2UgaW4KICBhbGxvY2F0ZV9wYXJ0aXRpb24oKQotLQoK
Y29tbWl0IDdjNGIwOGU4NWYzNjE2NWRhMWZhZjAwMDhmNWM5MTdhNWM5MDk2Y2UKQXV0aG9yOiBG
YW5nIFhpZXlhbiA8ZmFuZ3h5QHhpYW9wZW5nLmNvbT4KCj4gbXRkOiBtdGRwYXJ0OiBmaXggb3Zl
cmZsb3cgY2hlY2sgZm9yIHBhcnRpdGlvbiBvZmZzZXQgYW5kIHNpemUKPgo+IGFsbG9jYXRlX3Bh
cnRpdGlvbigpIGNoZWNrcyB3aGV0aGVyIGEgcGFydGl0aW9uIGV4dGVuZHMgYmV5b25kIGl0cwo+
IHBhcmVudCBieSBhZGRpbmcgdGhlIHBhcnRpdGlvbiBvZmZzZXQgYW5kIHNpemUuICBCb3RoIHZh
bHVlcyBhcmUgdTY0LAo+IHNvIHRoZSBhZGRpdGlvbiBjYW4gb3ZlcmZsb3cgYW5kIHdyYXAgdG8g
YSB2YWx1ZSBzbWFsbGVyIHRoYW4gdGhlCj4gcGFyZW50IHNpemUuICBUaGlzIGFsbG93cyBhbiBv
dmVyc2l6ZWQgcGFydGl0aW9uIHRvIGJ5cGFzcyB0aGUgc2FuaXR5Cj4gY2hlY2sgYW5kIGJlIHJl
Z2lzdGVyZWQgd2l0aG91dCB0cnVuY2F0aW9uLCBwb3RlbnRpYWxseSBjYXVzaW5nCj4gc3Vic2Vx
dWVudCBwYXJ0aXRpb25zIHRvIGJlIHBsYWNlZCBhdCBpbmNvcnJlY3Qgb2Zmc2V0cy4KPgo+IFBh
cnRpdGlvbiBkZWZpbml0aW9ucyBzdXBwbGllZCBieSBNVEQgcGFydGl0aW9uIHBhcnNlcnMsIHN1
Y2ggYXMgdGhlCj4gbXRkcGFydHM9IGNvbW1hbmQgbGluZSBwYXJzZXIgYW5kIGRldmljZSB0cmVl
IGZpeGVkLXBhcnRpdGlvbnMsIGNhbgo+IHByb3ZpZGUgdmFsdWVzIHRoYXQgdHJpZ2dlciB0aGlz
IG92ZXJmbG93Lgo+Cj4gQ29tcGFyZSB0aGUgcGFydGl0aW9uIHNpemUgYWdhaW5zdCB0aGUgcmVt
YWluaW5nIHNwYWNlIGFmdGVyIGl0cwo+IG9mZnNldCBpbnN0ZWFkLiAgVGhlIHByZWNlZGluZyBj
aGVjayBndWFyYW50ZWVzIHRoYXQgdGhlIG9mZnNldCBpcwo+IGxlc3MgdGhhbiBwYXJlbnRfc2l6
ZSwgc28gdGhlIHN1YnRyYWN0aW9uIGNhbm5vdCB1bmRlcmZsb3cuCj4KPiBGaXhlczogMWRhMTc3
ZTRjM2Y0ICgiTGludXgtMi42LjEyLXJjMiIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcK
PiBTaWduZWQtb2ZmLWJ5OiBGYW5nIFhpZXlhbiA8ZmFuZ3h5QHhpYW9wZW5nLmNvbT4KCltTZXZl
cml0eTogTG93XQpTaG91bGQgdGhlIGNvbW1pdCBtZXNzYWdlIGFsc28gbWVudGlvbiB0aGF0IHRo
ZSBjaGVjayBzd2l0Y2hlcyBmcm9tCnBhcmVudC0+c2l6ZSB0byBwYXJlbnRfc2l6ZT8KCkZvciBh
IHBhcmVudCBwYXJ0aXRpb24gd2l0aCBNVERfU0xDX09OX01MQ19FTVVMQVRJT04gc2V0LAphZGRf
bXRkX2RldmljZSgpIHNjYWxlcyBwYXJlbnQtPnNpemUgZG93biB3aGlsZSBwYXJlbnQtPnBhcnQu
c2l6ZSBrZWVwcwp0aGUgZnVsbCBwaHlzaWNhbCBzaXplLgoKQ29tbWl0IDllMzMwN2ExNjk1MyAo
Im10ZDogQWRkIHN1cHBvcnQgZm9yIGVtdWxhdGVkIFNMQyBtb2RlIG9uIE1MQwpOQU5EcyIpIHVw
ZGF0ZWQgdGhlIG90aGVyIHBhcmVudC0+c2l6ZSB1c2VzIGluIGFsbG9jYXRlX3BhcnRpdGlvbigp
IHRvCnBhcmVudF9zaXplLCBidXQgbWlzc2VkIHRoaXMgY2hlY2ssIGFsbG93aW5nIHZhbGlkIHN1
YnBhcnRpdGlvbnMKYmV0d2VlbiBwYXJlbnQtPnNpemUgYW5kIHBhcmVudF9zaXplIHRvIGJlIGV4
cGFuZGVkIG9uIHRydW5jYXRpb24uCgpOb3RpbmcgdGhpcyBzZWNvbmRhcnkgZml4IHdvdWxkIGdp
dmUgcmV2aWV3ZXJzIGFuZCBzdGFibGUgbWFpbnRhaW5lcnMKYWNjdXJhdGUgY29udGV4dCBmb3Ig
dGhlIGNoYW5nZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2
LyMvcGF0Y2hzZXQvMjAyNjEyMDMwODA1NDcuMTU2MTktMS1mYW5neHlAeGlhb3BlbmcuY29tP3Bh
cnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
