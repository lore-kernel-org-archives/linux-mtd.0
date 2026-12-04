Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D49560A2608
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 11:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=naPNwHQD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtbHF0OE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b+uhEJpVtlTxF10+oDSr0GXwSzttColvOFXH+0IVGPA=; b=naPNwHQD/f/h6xQVudYQezvsX+
	YjMC/qtlMXSe1Lu+9qeedMbMoeAtkLhUkR7oEqo50YcZzhzrivPkc+GQgR0DWxPWk0xIueBvLxUpX
	HrjZcFZCI8EXQDNwRHfOBB06wWXp7hJpNLu1mYq2KMtBM/BAWzP7VJsWHgdqucyZ+cekBB//UvRDP
	3NlrhOY0IyyHHIuiYw9/jdl4onPboi9/CHP8GX6HW0LEDdCzqRbxg4rrybaypDkARCi5er03vlHCu
	Td17blCr+oZwNzxqg9rYI6iDKVFSHEc+Yo/mWi02leje2RldrRsLCkVViL5k9kCQxzra1lVUzXE40
	qXbdZ14g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZROU-000000008ny-2s35;
	Fri, 04 Dec 2026 11:24:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZROS-000000008nU-2brZ
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 11:24:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D8D542384;
	Fri,  4 Dec 2026 11:24:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9C41F00933;
	Fri,  4 Dec 2026 11:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796383439;
	bh=MwU5UaJqvwx3K55dwNombXwSKd3k/4C+pcpUINVC6mM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UtbHF0OENPwM8BMgli3i+d6iEwROa84dk8jzkVLn7E+aZmQuYGKiOWSd7Vtdxu3AX
	 F9qhwR66E3XmFQytfOv77ZNR4axzd8VJ2gZOhca7Q0Lv1Gmu7KUuM84j3HjvaQgEut
	 0OJq6P6OhThfH9hyvVscPedDd3T4/pQ+PSlzFzTq4VIspQdurussLIoHcmpKFJ6UPW
	 7DqDmot7CX9hD3+QpbEZrUzA3ZHFXYkh3lFVrpeNrlIIjRgp6alziZE7eUjn5Rydf1
	 wkCyztMhFxxWhCes9G6pN5QaIRBTIDX0LZqJ55ehfDTENPbBxC5m4QSklCTMbqNx1i
	 zN98sydCgjtUQ==
Message-ID: <sashiko-outbox-249668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Alan
 Borzeszkowski" <alan.borzeszkowski@linux.intel.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
References: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
Date: Fri, 04 Dec 2026 11:23:59 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBz
cGlfbm9yX290cF9sb2NrX3NyMigpIGNsb2JiZXJzIFNSMiB3aGVuCiAgcmVhZF9zcjIgaXMgdW5z
ZXQKLS0KCmNvbW1pdCA5NDU0MDcxMzY2YWE5ZTM0NzA4MDg4N2ZlMDBjNTRiMTRkMGU5MmMzCkF1
dGhvcjogTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4KCm10ZDogc3Bp
LW5vcjogUmVwb3J0IG1pc3NpbmcgU1IyIHN1cHBvcnQgYXMgLUVPUE5PVFNVUFAKClRoaXMgY29t
bWl0IGNoYW5nZXMgc3BpX25vcl9yZWFkX3NyMigpIHRvIHJldHVybiAtRU9QTk9UU1VQUCBpbnN0
ZWFkIG9mCi1FSU5WQUwgd2hlbiBwYXJhbXMtPm9wY29kZXMucmVhZF9zcjIgaXMgdW5zZXQsIGFs
bG93aW5nIE9UUCBOVk1FTQpyZWdpc3RyYXRpb24gdG8gaWdub3JlIHVuc3VwcG9ydGVkIFNSMiBy
ZWFkcyBpbnN0ZWFkIG9mIGZhaWxpbmcgcHJvYmUuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210
ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gaW5kZXggYTA0
ZDIyZDJlMmUxYy4uMjM3NGUxZjVmYWRiOSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGkt
bm9yL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gQEAgLTg0Miw3
ICs4NDIsNyBAQCBpbnQgc3BpX25vcl9yZWFkX3NyMihzdHJ1Y3Qgc3BpX25vciAqbm9yLCB1OCAq
c3IyKQo+ICAJc3RydWN0IHNwaV9ub3JfZmxhc2hfcGFyYW1ldGVyICpwYXJhbXMgPSBub3ItPnBh
cmFtczsKPiAgCj4gIAlpZiAoIXBhcmFtcy0+b3Bjb2Rlcy5yZWFkX3NyMikKPiAtCQlyZXR1cm4g
LUVJTlZBTDsKPiArCQlyZXR1cm4gLUVPUE5PVFNVUFA7Cj4gIAo+ICAJcmV0dXJuIHNwaV9ub3Jf
cmVhZF9zcl9sbChub3IsIHBhcmFtcy0+b3Bjb2Rlcy5yZWFkX3NyMiwgc3IyLCAxKTsKPiAgfQoK
W1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgYWxsb3dpbmcgcHJvYmUgdG8gc3VjY2VlZCB3aXRoIG9w
Y29kZXMucmVhZF9zcjIgdW5zZXQgZXhwb3NlCnNwaV9ub3Jfb3RwX2xvY2tfc3IyKCkgdG8gY2xv
YmJlcmluZyBTUjI/CgpPbiBJbnRlbCBTUEkgYW5kIHNpbWlsYXIgY29udHJvbGxlcnMgdGhhdCBz
dXBwb3J0IFdSU1Igd2l0aG91dCBSRENSLApzcGlfbm9yX3NwaW1lbV9hZGp1c3RfaHdjYXBzKCkg
Y2xlYXJzIG9wY29kZXMucmVhZF9zcjIgd2hpbGUgbGVhdmluZwp3cml0ZV9zcjFfYW5kX3NyMiBh
bmQgdGhlIE1URCBPVFAgY2FsbGJhY2tzIGFjdGl2ZS4gIE9uY2UgcmVnaXN0ZXJlZCwKT1RQTE9D
SyBydW5zIHNwaV9ub3Jfb3RwX2xvY2tfc3IyKCkgLT4gc3BpX25vcl9yZWFkX3NyMV9hbmRfc3Iy
KCk6Cgpkcml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYzpzcGlfbm9yX3JlYWRfc3IxX2FuZF9zcjIo
KSB7CiAgICAuLi4KCWlmIChub3ItPnBhcmFtcy0+b3Bjb2Rlcy5yZWFkX3NyMikKCQlyZXQgPSBz
cGlfbm9yX3JlYWRfc3IyKG5vciwgJnNyWzFdKTsKCWVsc2UKCQlzclsxXSA9IDA7CgoJcmV0dXJu
IHJldDsKfQoKQmVjYXVzZSBzclsxXSBpcyBzeW50aGVzaXplZCBhcyAwLCBzcGlfbm9yX290cF9s
b2NrX3NyMigpIHdyaXRlcwpzclsxXSB8PSBsb2NrX2JpdCB2aWEgc3BpX25vcl93cml0ZV9zcjFf
YW5kX3NyMl9hbmRfY2hlY2soKS4gIFRoYXQKY2xlYXJzIGFsbCBvdGhlciBub24tdm9sYXRpbGUg
U1IyIGJpdHMgKHN1Y2ggYXMgUUUgYW5kIENNUCksIHNraXBzIFNSMgpyZWFkLWJhY2sgdmVyaWZp
Y2F0aW9uIGJlY2F1c2Ugb3Bjb2Rlcy5yZWFkX3NyMiBpcyAwLCBhbmQgcmV0dXJucyAwLgoKU2hv
dWxkIHNwaV9ub3Jfb3RwX2xvY2tfc3IyKCkgY2FsbCBzcGlfbm9yX3JlYWRfc3IxKCkgYW5kCnNw
aV9ub3JfcmVhZF9zcjIoKSBkaXJlY3RseSAob3IgcmVqZWN0ICFub3ItPnBhcmFtcy0+b3Bjb2Rl
cy5yZWFkX3NyMgp3aXRoIC1FT1BOT1RTVVBQKSBzbyBpdCBmYWlscyBjbGVhbmx5IGxpa2Ugc3Bp
X25vcl9vdHBfaXNfbG9ja2VkX3NyMigpPwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNC13aW5ib25kLXVwc3RyZWFtaW5nLWZp
eC1zcjItZWludmFsLXYxLTEtYWIxMzZiZmIyMTI5QGJvb3RsaW4uY29tP3BhcnQ9MQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
