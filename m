Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB80606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 10:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=00BBd/o2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ierxpWPG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p70m0j0aU52Igx2pfO3xduTC13l7heYuIiq33SEbyJ0=; b=00BBd/o2H+jBTQ/KozNNfweg62
	H5doW0kYeizBseycyJO0uFdzHUG74WS1RtdpYM+m0JMTX7zK7z3zluGmk7bp0R5WYsvGZjpvKTCdb
	kXO2y8n1F0DXsz28XZLncqUJ+c3aLrZxZMbxbcGQ3x1nz8RYo1s+yYVXDjCjAlkRDsbHq8kxPQQdi
	9oH8+Ug/On63EwqXhUnyGFSrffMyD2HRbThfzvUGNJULEeGG/VhKVAQ6Ik+FgJS2UPOODzO3GTu7I
	y4TZyWQkaZw2ApAL9InVIW1YQ+Fls/f+siDaQrsIql/55fp2F3X2OiVEmCCnSFsTtKZdyyjT2ewbU
	DT6txjjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasBD-00000008jNN-1QhG;
	Tue, 08 Dec 2026 10:12:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasB6-00000008jNG-1KDe
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 10:12:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C17060233;
	Tue,  8 Dec 2026 10:12:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050DF1F0092B;
	Tue,  8 Dec 2026 10:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724727;
	bh=86lHXyMetrOs3pOFIpsc6Aa5arMVAi0efxyYwv/dbDE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ierxpWPGOl5F+bBkJudsK3AzZCQfQWs6ssvxIx/yklPCeGLztqhVZS/MJqNhMeDSO
	 RtFxJTw/D1Ug/4UVChHBL+PqSzriT3jU+6n0TbeeRNvnCHFViNVXKbidyoPUxw+p48
	 Cl3KnRV7Ch7X6tEjH7/HrPRi6gXSw0OQ+KrhOT09f5FlC9SWu/yP1ZPnZtoHcua8Fv
	 /UAlxay8Yt587stgbp1DdicUyFhjiQdVTMtWxEh4oH+3AWP7jLKnLBZ/ITcK33Pk4P
	 Tqj3a1P9wJOjKyBYFK2b4a7c9uw1a5m4VQKeP8aoVwkBWsLywtyenQnFk+ndnsGD0p
	 RDzKcFrv82T+g==
Message-ID: <sashiko-outbox-256144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: spi-nor: Use device-specific logging in
 spi_nor_check()
To: "Mihai Sain" <mihai.sain@microchip.com>, pratyush@kernel.org, mwalle@kernel.org, takahiro.kuwano@infineon.com, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261208100528.1744-1-mihai.sain@microchip.com>
References: <20261208100528.1744-1-mihai.sain@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:12:06 +0000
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGktbm9yOiBzcGlf
bm9yX2NoZWNrKCkgcGFzc2VzIHBvdGVudGlhbGx5IE5VTEwgbm9yLT5kZXYKICB0byBkZXZfZXJy
KCkKLS0KCmNvbW1pdCA2MmZlOGExOTJkOTZiMzgwODAxMDI5MzYyOTgzZWU2MjQ0YzJkYTAxCkF1
dGhvcjogTWloYWkgU2FpbiA8bWloYWkuc2FpbkBtaWNyb2NoaXAuY29tPgoKbXRkOiBzcGktbm9y
OiBVc2UgZGV2aWNlLXNwZWNpZmljIGxvZ2dpbmcgaW4gc3BpX25vcl9jaGVjaygpCgpUaGlzIGNv
bW1pdCByZXBsYWNlcyBwcl9lcnIoKSB3aXRoIGRldl9lcnIoKSBpbiBzcGlfbm9yX2NoZWNrKCkg
d2hlbgpyZXBvcnRpbmcgbWlzc2luZyByZXF1aXJlZCBmaWVsZHMuCgo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL210ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4g
aW5kZXggYzhhYWM4ZGEwZmVhMi4uOGFmMWVhYjljOWI1YiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJz
L210ZC9zcGktbm9yL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4g
QEAgLTIxMTYsNyArMjExNiw3IEBAIHN0YXRpYyBpbnQgc3BpX25vcl9jaGVjayhzdHJ1Y3Qgc3Bp
X25vciAqbm9yKQo+ICAJICAgICAhbm9yLT5jb250cm9sbGVyX29wcy0+d3JpdGUgfHwKPiAgCSAg
ICAgIW5vci0+Y29udHJvbGxlcl9vcHMtPnJlYWRfcmVnIHx8Cj4gIAkgICAgICFub3ItPmNvbnRy
b2xsZXJfb3BzLT53cml0ZV9yZWcpKSkgewo+IC0JCXByX2Vycigic3BpLW5vcjogcGxlYXNlIGZp
bGwgYWxsIHRoZSBuZWNlc3NhcnkgZmllbGRzIVxuIik7Cj4gKwkJZGV2X2Vycihub3ItPmRldiwg
InBsZWFzZSBmaWxsIGFsbCB0aGUgbmVjZXNzYXJ5IGZpZWxkcyFcbiIpOwo+ICAJCXJldHVybiAt
RUlOVkFMOwo+ICAJfQoKW1NldmVyaXR5OiBMb3ddCkNhbiBub3ItPmRldiBiZSBOVUxMIGhlcmU/
CgpUaGUgZW5jbG9zaW5nIGNvbmRpdGlvbiBpbiBzcGlfbm9yX2NoZWNrKCkgc3RhcnRzIHdpdGgg
ImlmICghbm9yLT5kZXYgfHwKLi4uKSIuICBXaGVuIG5vci0+ZGV2IGlzIE5VTEwsIF9fZGV2X3By
aW50aygpIGxvZ3MgIihOVUxMIGRldmljZSAqKToKcGxlYXNlIGZpbGwgYWxsIHRoZSBuZWNlc3Nh
cnkgZmllbGRzISIsIGFuZCB3aXRob3V0IHRoZSAic3BpLW5vcjogIgpwcmVmaXggb3IgYSBkZXZf
Zm10LCB0aGUgbWVzc2FnZSBsb3NlcyBpdHMgc3Vic3lzdGVtIGNvbnRleHQuCgpDaGVja2luZyBp
ZiAoIW5vci0+ZGV2KSBzZXBhcmF0ZWx5IHdpdGggcHJfZXJyKCkgYmVmb3JlIHZhbGlkYXRpbmcg
dGhlCnJlbWFpbmluZyBmaWVsZHMgd2l0aCBkZXZfZXJyKCkgd291bGQgYXZvaWQgcGFzc2luZyBO
VUxMIHRvIGRldl9lcnIoKQp3aGlsZSBrZWVwaW5nIGRldmljZS1zcGVjaWZpYyBsb2dnaW5nIGZv
ciB2YWxpZCBkZXZpY2VzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwODEwMDUyOC4xNzQ0LTEtbWloYWkuc2FpbkBtaWNyb2No
aXAuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
