Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFE2606A334
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 20:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2voV0OQL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOIkD0bg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Da3Vf8O9e3RhrvxbwRfgH4C+YxSdCLhYXCOalq4sBI=; b=2voV0OQLy8ddfz6U9HYA2BjGY3
	YmQtOF2WXJwlanXFArX49ogwCu2jDe+KQA3YoAAAortd4dBp86Lng1iO3jmSdqp+oQ6v7bymbOIVr
	b73yXvR+FXRYy42ozDSxZaRjBwOqqhex2hg4ErBvgHhorU3lh3dMoROsakQSz5LiXGwkrqOHxRBk9
	9L8faRhOXwloovkLSWsdraGW5iuPq+XBojc5M6McvKMOi5xDXo3pOxwFwZMqEYC3Nqouhhd+ur9PI
	KTfNX6lF7A5NxJE8mdNDY3lpTwKi6x9cpVVsgGDM7m2hDFOza5n2aWh3DvbBWn6a0E5KqYnUe/iRZ
	dj1wwqxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6hm-0000000BWht-0Hq2;
	Tue, 22 Dec 2026 20:43:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6hl-0000000BWhU-084U
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 20:43:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6415960E30;
	Tue, 22 Dec 2026 20:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C281F000D9;
	Tue, 22 Dec 2026 20:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972208;
	bh=4P/WTDP4CZLpO8h/Fnwi/SFmK21PoAlau8Um84M6oWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOIkD0bg8jNlWzMGtg9omVCEPcdJyG/7cTX+8RLr+NjUbqs2/dOw/glcQGGX9F8kA
	 uvGzCt+RrPsy5s6x02Tzrkltt1FIPOic7ANIptm8mFNNiOyq5Hs3loc/Z5ehT8+BHr
	 3AdtNXP7LcH/265le9O1aE44aoloLHV0ZKnbK3gfjoOqKMdJypGNfjwuUNHgABCXP6
	 gI0cBFfDnmFmlYI3DNcSsRnRbNhgtOKlpOhEY0DuM7578alNn02Gw72nFNCDZYoOsx
	 TZ3J7lsMkpdmMu2UPN1UJ1QL+Dwgr1KZ/PAtdzB5BZNkbqr4eJcG2LnyiSbIR7ocoK
	 yfHKqltdYgFIg==
Message-ID: <sashiko-outbox-284957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/19] spi: cadence-quadspi: skip DDR PHY tuning for
 2-byte-address ops (i2383)
To: "Santhosh Kumar K" <s-k6@ti.com>, broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, grmoore@opensource.altera.com, marex@denx.de, computersforpeace@gmail.com
Cc: devicetree@vger.kernel.org, linux-mtd@lists.infradead.org, praneeth@ti.com, sebin.francis@ti.com, u-kumar1@ti.com, srikanth.boyapally@amd.com, m-shah@ti.com
In-Reply-To: <20261222203126.648930-11-s-k6@ti.com>
References: <20261222203126.648930-1-s-k6@ti.com>
 <20261222203126.648930-11-s-k6@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:43:26 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gc3BpOiBjYWRlbmNlLXF1YWRz
cGk6IGNxc3BpX2FtNjU0X29zcGlfZXhlY3V0ZV90dW5pbmcoKSBsZWF2ZXMKICBzdGFsZSBQSFkg
c3RhdGUKLS0KCmNvbW1pdCA5Y2JjZGRkNGMzNWQ4M2RmZTg1ODAwZTY2ODBkNmVjYThjMTFjMzk1
CkF1dGhvcjogU2FudGhvc2ggS3VtYXIgSyA8cy1rNkB0aS5jb20+CgpzcGk6IGNhZGVuY2UtcXVh
ZHNwaTogc2tpcCBERFIgUEhZIHR1bmluZyBmb3IgMi1ieXRlLWFkZHJlc3Mgb3BzIChpMjM4MykK
ClRoaXMgY29tbWl0IGFkZHMgdGhlIENRU1BJX05PX1BIWV9UVU5JTkdfV0lUSF9PRERSXzJCX0FE
RFIgcXVpcmsgZm9yCkFNNjU0IE9TUEkgYW5kIHNraXBzIEREUiBQSFkgdHVuaW5nIGluIGNxc3Bp
X2FtNjU0X29zcGlfZXhlY3V0ZV90dW5pbmcoKQp3aGVuIGEgRFRSIHJlYWQgb3BlcmF0aW9uIHVz
ZXMgYSAyLWJ5dGUgYWRkcmVzcywgY2xlYXJpbmcKcmVhZF9vcC0+bWF4X2ZyZXEgYW5kIHJldHVy
bmluZyAwLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9zcGkvc3BpLWNhZGVuY2UtcXVhZHNwaS5j
IGIvZHJpdmVycy9zcGkvc3BpLWNhZGVuY2UtcXVhZHNwaS5jCj4gaW5kZXggY2M2NmEwMDBhZDgy
My4uZGRiMzE0ZWViYjEwOSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3NwaS9zcGktY2FkZW5jZS1x
dWFkc3BpLmMKPiArKysgYi9kcml2ZXJzL3NwaS9zcGktY2FkZW5jZS1xdWFkc3BpLmMKClsgLi4u
IF0KCj4gQEAgLTMxNzEsNiArMzE3NCwxOCBAQCBzdGF0aWMgaW50IGNxc3BpX2FtNjU0X29zcGlf
ZXhlY3V0ZV90dW5pbmcoc3RydWN0IHNwaV9tZW0gKm1lbSwKPiAgCQlyZXR1cm4gLUVPUE5PVFNV
UFA7Cj4gIAl9Cj4gIAo+ICsJLyoKPiArCSAqIEVycmF0dW0gaTIzODM6IGluIFBIWSBERFIgbW9k
ZSwgYSAyLWJ5dGUgY29sdW1uIGFkZHJlc3MgbG9ja3MgdXAKPiArCSAqIHRoZSBhZGRyZXNzIHBo
YXNlLiBTa2lwIEREUiBQSFkgdHVuaW5nIGZvciBzdWNoIG9wZXJhdGlvbnMuCj4gKwkgKi8KPiAr
CWlmICgoY3FzcGktPmRkYXRhLT5xdWlya3MgJiBDUVNQSV9OT19QSFlfVFVOSU5HX1dJVEhfT0RE
Ul8yQl9BRERSKSAmJgo+ICsJICAgIHJlYWRfb3AtPmFkZHIubmJ5dGVzID09IDIgJiYgb3BfaXNf
ZHRyKSB7Cj4gKwkJZGV2X2RiZyhkZXYsCj4gKwkJCSJpMjM4Mzogc2tpcHBpbmcgRERSIFBIWSB0
dW5pbmcgKDItYnl0ZSBhZGRyZXNzKVxuIik7Cj4gKwkJcmVhZF9vcC0+bWF4X2ZyZXEgPSAwOwo+
ICsJCXJldHVybiAwOwo+ICsJfQo+ICsKPiAgCWlmICh3cml0ZV9vcCkgewo+ICAJCS8qCj4gIAkJ
ICogRm9yIE5BTkQ6IHdyaXRlIHRoZSBjYWxpYnJhdGlvbiBwYXR0ZXJuIHRvIHRoZSBwYWdlIGNh
Y2hlLgoKW1NldmVyaXR5OiBMb3ddCkNhbiB0aGlzIGVhcmx5IHJldHVybiBsZWF2ZSBmX3BkYXRh
LT51c2VfdHVuZWRfcGh5IGFuZCBmX3BkYXRhLT5kbGxfbG9ja2VkCnNldCBmcm9tIGEgcHJldmlv
dXMgdHVuaW5nIHJ1bj8KCnNwaV9tZW1fZXhlY3V0ZV90dW5pbmcoKSBjbGVhcnMgbWVtLT50dW5l
ZCBvbiBldmVyeSBjYWxsLCB3aGlsZQpjcXNwaS0+Zl9wZGF0YVtjc10gcGVyc2lzdHMgYWNyb3Nz
IHNsYXZlIHVuYmluZCBhbmQgcmViaW5kLiAgQmVjYXVzZQpmX3BkYXRhLT51c2VfdHVuZWRfcGh5
IGlzIG9ubHkgY2xlYXJlZCBpbiBjcXNwaV9waHlfdHVuaW5nX2RkcigpIGFuZApjcXNwaV9waHlf
dHVuaW5nX3NkcigpLCBlYXJseSBleGl0cyBsZWF2ZSBpdCBzdGFsZSB3aGlsZSBtZW0tPnR1bmVk
IGlzIGZhbHNlLgoKT25jZSBjb21taXQgInNwaTogY2FkZW5jZS1xdWFkc3BpOiByZXByb2dyYW0g
UEhZIERMTCBvbiBydW50aW1lIHJlc3VtZSIKY2hlY2tzIGZfcGRhdGFbY3NdLnVzZV90dW5lZF9w
aHkgaW4gY3FzcGlfcnVudGltZV9yZXN1bWUoKSwgdGhhdCBzdGFsZQpmbGFnIHRyaWdnZXJzIHVu
bmVjZXNzYXJ5IFBIWSBETEwgbWFzdGVyIHNldHVwIGFuZCByZXN5bmMgcG9sbGluZyBvbiBldmVy
eQpydW50aW1lIHJlc3VtZS4KCkNsZWFyaW5nIGZfcGRhdGEtPnVzZV90dW5lZF9waHkgYW5kIGZf
cGRhdGEtPmRsbF9sb2NrZWQgb24gZW50cnkgdG8KY3FzcGlfYW02NTRfb3NwaV9leGVjdXRlX3R1
bmluZygpIHdvdWxkIGtlZXAgY29udHJvbGxlciBzdGF0ZSBzeW5jaHJvbml6ZWQKd2l0aCBtZW0t
PnR1bmVkIGFjcm9zcyBhbGwgZWFybHkgZXhpdHMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIyMjAzMTI2LjY0ODkzMC0xLXMt
azZAdGkuY29tP3BhcnQ9MTAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
