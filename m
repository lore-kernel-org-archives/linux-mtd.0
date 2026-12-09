Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73845606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R275GdHP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPcXvjBU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rBC17fDcWQ9QCJFqofvdlMN4QwdUWbA/q9k+kscnuXI=; b=R275GdHPUh8iIaMvcnp/1lTOJo
	mI9QcOktxz/+942vNwDMfN6BsxSwqp5vYuYzqP4WOW2HepwIY1z3X9l+uc/j9qe2Q/nqK/nADZKka
	VXZZmBMHdno9vliV5UuPXCL4XvP61NmRpY+2kTjbfeue+ZuOo8KgJGIYLyBz2bYVI8gATglf3cp5U
	X5b5+4Kip3SLFr2NgicIDEvg6UUdJAMroXpqUqTgJnlLaNo7cKhAdJxZKelKdQXXi6xtSWUCNyKCl
	PzzX3Z1lVUQMq07Mzk5FHuB45HX8fqFxcx+99l5WcHWNHjlJlpqlWUZmN6/Hp6W/Mjfd54dfw3nI1
	hVXZba6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDZX-0000000BJkG-3gCO;
	Wed, 09 Dec 2026 09:02:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDZW-0000000BJjb-3gRX
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:02:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B9A3439CA;
	Wed,  9 Dec 2026 09:02:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F751F0092B;
	Wed,  9 Dec 2026 09:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806966;
	bh=/I03GOGloXouTvRm/vyUwvCCRP/T3x3MnHTm9mn/IFw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lPcXvjBUTq2n57l+nfum5DHuqeTmMA/H3fSg49l6+ZR0IlQhRaqeyyOtxirqkI4u7
	 eNO7EDprfMw+zn5WjJSxNS9kGeK5hk9gYzftaJ5aJuWQLUhTkhZsA+4+GNv4D29V/a
	 fyG1DYplBb1+bBYBJUYIuqmjyGes17XMbZ+mNRuWHaI48kZX92AJTVCsDWLGu5moBR
	 zL0cf/Z2y4dbyz5y0/ebuoFQBHosPTwhSsfZzoC4950ntvtvfpkcLY8dwyJBdCKP3s
	 hSmR8FrRKTanP7KDsnfdmqmknVrBYLNWT5nmRnAEk0wwvbKu7GrHSyPUOBOSOR6JXb
	 wdFJ0EAsXu4gg==
Message-ID: <sashiko-outbox-258324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] mtd: spi-nor: swp: Clear volatile WIP/WEL bits
 before writing SR1
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkTuhB9n24SGcrs@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkTuhB9n24SGcrs@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:02:45 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGktbm9yOiBtaXNz
aW5nIEZpeGVzIHRyYWlsZXIgZm9yIGNvbW1pdCA0MGI3ZDVjY2NjNTkKLS0KCmNvbW1pdCAwODk5
ZWI3ZDVkMTYzZTM5ZjQ0MGI2OGFiN2FlNzRiYjY2N2E2YTM0CkF1dGhvcjogVGVuZyBXdSA8Z2ln
YWRldmljZTIwMjVAZ21haWwuY29tPgoKPiBtdGQ6IHNwaS1ub3I6IHN3cDogQ2xlYXIgdm9sYXRp
bGUgV0lQL1dFTCBiaXRzIGJlZm9yZSB3cml0aW5nIFNSMQo+Cj4gV2hlbiBhIHByb2dyYW0gb3Ig
ZXJhc2UgY29tbWFuZCB0YXJnZXRzIGEgYmxvY2stcHJvdGVjdGVkIHJlZ2lvbiwgc29tZQo+IFNQ
SSBOT1IgZmxhc2hlcyAoc3VjaCBhcyBHaWdhRGV2aWNlIEdEMjUvR0Q1NSBzZXJpZXMpIHJlamVj
dCB0aGUKPiBvcGVyYXRpb24gd2l0aG91dCBjbGVhcmluZyB0aGUgV3JpdGUgRW5hYmxlIExhdGNo
IChXRUwpIGJpdCBpbiBTUjEuCj4KPiBJZiBhIHN1YnNlcXVlbnQgbG9jay91bmxvY2sgb3BlcmF0
aW9uIHJlYWRzIFNSMSB2aWEKPiBzcGlfbm9yX3JlYWRfc3IxX2FuZF9zcjJfY2FyZWZ1bCgpLCBT
Ul9XRUwgcmVtYWlucyBzZXQgaW4gc3RhdHVzX29sZFswXQo+IGFuZCBpcyBjYXJyaWVkIGludG8g
YmVzdF9zdGF0dXNfbmV3WzBdLiBCZWNhdXNlIFdSU1IgaWdub3JlcyB0aGUKPiByZWFkLW9ubHkg
V0lQL1dFTCBiaXRzIGFuZCBhdXRvbWF0aWNhbGx5IHJlc2V0cyBXRUwgdG8gMCB1cG9uCj4gY29t
cGxldGlvbiwgdGhlIHJlYWRiYWNrIGNvbXBhcmlzb24gaW4KPiBzcGlfbm9yX3dyaXRlX3NyMV9h
bmRfc3IyX2FuZF9jaGVjaygpIGZhaWxzIHdpdGggLUVJTyBldmVuIHRob3VnaCB0aGUKPiBmbGFz
aCBzdGF0dXMgcmVnaXN0ZXIgd2FzIHVwZGF0ZWQgYXMgcmVxdWVzdGVkLgo+Cj4gTWFzayBvdXQg
U1JfV0lQIGFuZCBTUl9XRUwgd2hlbiByZWFkaW5nIFNSMSBpbgo+IHNwaV9ub3JfcmVhZF9zcjFf
YW5kX3NyMl9jYXJlZnVsKCkuCj4KPiBTaWduZWQtb2ZmLWJ5OiBUZW5nIFd1IDxnaWdhZGV2aWNl
MjAyNUBnbWFpbC5jb20+CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBmaXhlcyBhIGJ1ZyBpbnRyb2R1
Y2VkIHdoZW4gU1IxIHJlYWRiYWNrIHZlcmlmaWNhdGlvbiB3YXMgY2hhbmdlZApmcm9tIG1hc2tl
ZCBCUCBiaXRzIHRvIGFuIHVubWFza2VkIGZ1bGwtYnl0ZSBjb21wYXJpc29uIHdpdGhvdXQgY2xl
YXJpbmcKU1JfV0lQL1NSX1dFTCBmcm9tIHRoZSByZWFkLW1vZGlmeS13cml0ZSB2YWx1ZS4gIFNo
b3VsZCB0aGlzIGluY2x1ZGU6CgogIEZpeGVzOiA0MGI3ZDVjY2NjNTkgKCJtdGQ6IHNwaS1ub3I6
IENoZWNrIGFsbCB0aGUgYml0cyB3cml0dGVuLCBub3QganVzdCB0aGUgQlAgb25lcyIpCgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzYzNzdi
MDJjNjk4ZTQyZTliMWZmY2I5MmQ0ZDRiMzY3QGdtYWlsLmNvbT9wYXJ0PTEKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlz
Y3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1tdGQvCg==
