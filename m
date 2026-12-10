Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD86606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 08:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fOGkdytw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWS5CVVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jvgnk99FJ2rzVQGujNKdb5iYolA3OtxKCsviMcqMmCg=; b=fOGkdytwgNJMifvVNQFwjaH3lm
	XZ+KKDUf399JriHrI8b3D6y6RjlfQiNswOydRZt5Y0Za6XeU5i7o8qt8zcqrqHhNan6XmCt4zCPSL
	4XuvxXf11+n1hQLxgjzvGM78G1CGOyWZ3ZAjpSLfXdgTQBOBychFSW5HH4v+uykOWtQCZgGYhaINI
	qH/Uf1+vnO4Eq/uUthRyV/c9HJTe6d7s087AvX5ghcDH2Pla15hNkHcWAiVZ/DYz7VGXyGgdTUDa3
	D2AyJe+mg34o3pf3oLQMU5SOjgCH8HmKC0qZu6bE/H5tIc0mhp7/b1uLDbKo0qw6VoM1VLT7AStjn
	/gUUAWzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZGc-0000000E6VY-1DE5;
	Thu, 10 Dec 2026 08:12:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZGb-0000000E6VS-1oO8
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 08:12:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D835E40E5A;
	Thu, 10 Dec 2026 08:12:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B131F00A04;
	Thu, 10 Dec 2026 08:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890360;
	bh=BzvCDbr6lMefuwFS/lLIzlOF3mktr5Zyg57e0yb+bWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWS5CVVdQ2QVVNC6IZDoE+4G2Udb573viMmEn/hHK9nBlZGDim1AK7sEzygy1SFp5
	 ThmH+FvvvrUXvnroRGSdF8zpysqFlIil3KXgac8vbl+QVbiuOXGPsXHrrevDXAYQFw
	 4w9HO5/Ee0z9a82GUIho8eGs6xHk+fUXW7eMZQ7jNt4hzd5sfL53K8IjEj2vW/ciu8
	 8/dSqtK0dB7buWu9XPsJkuSDgY5TlayJS1f5nLdryZce5GYRQ4Q0z5/fDoDD7OqVG/
	 xgSnx+e8QqeMHmDlaChPyGMTXSWynVHPBeh7KuDdBRH8zYExEBthPv57ZnQgWlROx6
	 PDfUc+qYl1jzg==
Message-ID: <sashiko-outbox-260496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] mtd: spi-nor: gigadevice: Add support for
 gd25b512mf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axpbBVO9IHDbG2f0@gigadevice>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
 <axpbBVO9IHDbG2f0@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:12:39 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBn
aWdhZGV2aWNlOiBnZDI1YjUxMm1mIG9taXRzIFNQSV9OT1JfSEFTX0NNUAogIGZsYWcKLS0KCmNv
bW1pdCAyMTNlZGNkOGYzYzA4YzJjMmJlNzU4ZTBmZWU0MWNjNGJmNmU4ZDA2CkF1dGhvcjogVGVu
ZyBXdSA8Z2lnYWRldmljZTIwMjVAZ21haWwuY29tPgoKbXRkOiBzcGktbm9yOiBnaWdhZGV2aWNl
OiBBZGQgc3VwcG9ydCBmb3IgZ2QyNWI1MTJtZgoKVGhpcyBjb21taXQgYWRkcyBhIGZsYXNoX2lu
Zm8gZW50cnkgZm9yIHRoZSBHaWdhRGV2aWNlIEdEMjVCNTEyTUYgU1BJIE5PUgpmbGFzaCB0byBl
bmFibGUgc29mdHdhcmUgd3JpdGUgcHJvdGVjdGlvbiB1c2luZyA0LWJpdCBCUCBhbmQgVEIgYXQg
U1IxIGJpdCA2LgoKTGluazogaHR0cHM6Ly9naXRodWIuY29tL1dULTg4Ni9EQVRBU0hFRVQKCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jIGIvZHJpdmVycy9t
dGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBpbmRleCA2YTJlNmViZGExNDgzLi5mYjI2YjBkNGY0
ZDY0IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gKysr
IGIvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiBAQCAtNjQsNiArNjQsMTYgQEAg
c3RhdGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZvIGdpZ2FkZXZpY2Vfbm9yX3BhcnRzW10gPSB7
Cj4gIAkJLmlkID0gU05PUl9JRCgweGM4LCAweDQwLCAweDE5KSwKPiAgCQkubmFtZSA9ICJnZDI1
cTI1NiIsCj4gIAkJLmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfSEFTX1RCIHwg
U1BJX05PUl9UQl9TUl9CSVQ2LAo+ICsJfSwgewo+ICsJCS8qCj4gKwkJICogR0QyNUI1MTJNRiAv
IEdENTVCMDFHRiAvIEdENTVCMDJHRiAvIEdENTVGMDFHRiAoMy4zVik6Cj4gKwkJICogU1IxIGJp
dHMgUzItUzUgYXJlIEJQMC1CUDMgKDQtYml0IEJQKSwgYW5kIFM2IChsYWJlbGVkIEJQNAo+ICsJ
CSAqIGluIHRoZSBkYXRhc2hlZXQpIHNlbGVjdHMgVXBwZXIgKDApIHZzIExvd2VyICgxKSBwcm90
ZWN0aW9uCj4gKwkJICogd2hlbiBDTVA9MCwgbWF0Y2hpbmcgU1BJX05PUl9IQVNfVEIgfCBTUElf
Tk9SX1RCX1NSX0JJVDYuCj4gKwkJICovCj4gKwkJLmlkID0gU05PUl9JRCgweGM4LCAweDQwLCAw
eDFhKSwgLyogZ2QyNWI1MTJtZiAqLwo+ICsJCS5mbGFncyA9IFNQSV9OT1JfSEFTX0xPQ0sgfCBT
UElfTk9SXzRCSVRfQlAgfAo+ICsJCQkgU1BJX05PUl9IQVNfVEIgfCBTUElfTk9SX1RCX1NSX0JJ
VDYsCgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIC5mbGFncyBhbHNvIGluY2x1ZGUgU1BJX05P
Ul9IQVNfQ01QPwoKVGhlIGNvbW1lbnQgbm90ZXMgdGhhdCB0aGUgQlAvVEIgbWFwcGluZyBhc3N1
bWVzIENNUD0wLCBidXQgd2l0aG91dApTUElfTk9SX0hBU19DTVAsIHNwaV9ub3JfaW5pdF9mbGFn
cygpIGxlYXZlcyBTTk9SX0ZfSEFTX1NSMl9DTVBfQklUNiB1bnNldAphbmQgc3BpX25vcl9nZXRf
c3JfY21wX21hc2soKSByZXR1cm5zIDAuCgpJZiB0aGUgZmxhc2ggYm9vdHMgd2l0aCBpdHMgbm9u
LXZvbGF0aWxlIENNUCBiaXQgc2V0IHRvIDEgKGZvciBleGFtcGxlIGJ5IGEKYm9vdGxvYWRlciks
IHNwaV9ub3JfZ2V0X2xvY2tlZF9yYW5nZV9zcigpIGlnbm9yZXMgQ01QIGFuZCByZXBvcnRzIEJQ
PTAgYXMKdW5sb2NrZWQgaW5zdGVhZCBvZiBmdWxsLWNoaXAgcHJvdGVjdGlvbi4gIHNwaV9ub3Jf
c3JfdW5sb2NrKCkgdGhlbiByZXR1cm5zIDAKYXMgYSBuby1vcCwgbGVhdmluZyB0aGUgZW50aXJl
IGZsYXNoIHdyaXRlLXByb3RlY3RlZC4KCkxpa2V3aXNlLCB1bmxvY2tpbmcgYSBmbGFzaCB3aXRo
IEJQIT0wIGFuZCBDTVA9MSB3cml0ZXMgQlA9MCB3aGlsZSBwcmVzZXJ2aW5nCkNNUD0xIGluIFNS
MiwgbG9ja2luZyB0aGUgZW50aXJlIGNoaXAgaW5zdGVhZCBvZiB1bmxvY2tpbmcgaXQuICBJZiB0
aGUKZGF0YXNoZWV0IHB1dHMgQ01QIGF0IFNSMiBiaXQgNiBhbmQgU1IyIGlzIHdyaXRhYmxlIHZp
YSB0aGUgY29uZmlndXJlZCB3cml0ZQpvcGNvZGUgKDB4MDEgb3IgMHgzMSB2aWEgYSBmaXh1cCks
IGFkZGluZyBTUElfTk9SX0hBU19DTVAgd291bGQgYXZvaWQgdGhpcy4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvM2Y5MGFkMDE0ZDdmNDI0
ZThjNzg3YmNiYWYzYWE4MjVAZ21haWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LW10ZC8K
