Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA0E606A31F
	for <linux-mtd@archiver.kernel.org>; Tue, 29 Dec 2026 10:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kOR0C1UQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WGvJ5D3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CkeSSQ9qnMKOm22yxd50un1hTIjojeMQK1SRAjbMrfU=; b=kOR0C1UQTYW/ptSa0c8m4PiFNk
	oV1LK1IXCNrUYKM6EZgVgj8ElU1uMZeAyWPW88zaMX1rRkCn5NOo7yfAhztrh1l/XAn/mmVWF8f1j
	G7o7OmJ6k5yVUS0ysbeIiUwDMsOZtefq0koXfJrT0HEXbyx8LXs8PSmRAgDG5anoBloDT2qpZGkoy
	EQq23kAdWdDd8sR/PmBUiLF2uA82m1PZGGBXCrsD1p1Myh3/oqdbyZsiWTsRc2rDpisqCbbg+wG2j
	S6+g3gsiMr5ATUKvJBY4N8ikZoIsVJ0topB8MvRl6galsmXqrv5420U2xAcUFJ39bRjS7Unza86jp
	NpVE/3Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUtB-00000003oVH-1EFZ;
	Tue, 29 Dec 2026 10:57:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUt9-00000003oVA-3Kvz
	for linux-mtd@lists.infradead.org;
	Tue, 29 Dec 2026 10:57:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3427D411E9;
	Tue, 29 Dec 2026 10:57:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62251F000D9;
	Tue, 29 Dec 2026 10:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798541827;
	bh=jKB5aMYKIRCCURL3kyEvpJsMkFkBRVOK3iyjj8QB1J4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WGvJ5D3f6dDNv4MUKTblkMNYOXEYU3Z6hWLrzfCudgdHg7BFaEv6SnORceKH+Gqd3
	 qE/p9g+5TgAFaHUJKKga50ZEB7SZWqgURuli6KtEQDj1m7hWK+NYg0cEJkcoc0US0J
	 zwYenxf0zeAjKHo3nm+EQ9OXoBtQRgy9KshrPN0rVv2zUvRmpHc3m9Ddz1CyfNtUKN
	 Dks5KmBYbetekf1wDaOxz3rA064Mq2onyQqx/qplqco867W6yRL4tvSrUm17qYdWxx
	 +CEEjTOKcpvxF95Xpf4M4xPYkJ1JMtQ/TCDEZvBHGWuNJeDMRmB88uc7lWz9TMlA/r
	 iVBaE3OqXbVzQ==
Message-ID: <sashiko-outbox-291392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: spi-nor: do not read the status register on resume
To: "Wiktor Krokosz" <krokosik@pm.me>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261229-spi-nor-resume-sr-v1-1-0811129592c8@pm.me>
References: <20261229-spi-nor-resume-sr-v1-1-0811129592c8@pm.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:57:06 +0000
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGktbm9yOiBzdGFs
ZSBkZnNfc3JfY2FjaGUgaW4gZGVidWdmcyBhY3Jvc3MKICBzdXNwZW5kL3Jlc3VtZQotLQoKY29t
bWl0IDVlYzFjZTcwNmEwMTVhMGQxZjY4OTFiNDgyODJhMmFlZjIwOWZhZjYKQXV0aG9yOiBXaWt0
b3IgS3Jva29zeiA8a3Jva29zaWtAcG0ubWU+CgptdGQ6IHNwaS1ub3I6IGRvIG5vdCByZWFkIHRo
ZSBzdGF0dXMgcmVnaXN0ZXIgb24gcmVzdW1lCgpUaGlzIGNvbW1pdCBtb3ZlcyB0aGUgc3BpX25v
cl9jYWNoZV9zcl9sb2NrX2JpdHMoKSBjYWxsIGZyb20gc3BpX25vcl9pbml0KCkKdG8gc3BpX25v
cl9zY2FuKCkgc28gdGhlIHN0YXR1cyByZWdpc3RlciBpcyByZWFkIG9ubHkgYXQgcHJvYmUgdGlt
ZSByYXRoZXIKdGhhbiBvbiBldmVyeSByZXN1bWUuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210
ZC9zcGktbm9yL2NvcmUuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gaW5kZXggOTFl
MTQwZjQ3MjFhZi4uMGE3MDE1YTUwMDhhNyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGkt
bm9yL2NvcmUuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCj4gQEAgLTMxNjks
NyArMzE2OSw2IEBAIHN0YXRpYyBpbnQgc3BpX25vcl9pbml0KHN0cnVjdCBzcGlfbm9yICpub3Ip
Cj4gIAkgKiBwcm90ZWN0aW9uIGJpdHMgYXJlIHZvbGF0aWxlLiBUaGUgbGF0dGVyIGlzIGluZGlj
YXRlZCBieQo+ICAJICogU05PUl9GX1NXUF9JU19WT0xBVElMRS4KPiAgCSAqLwo+IC0Jc3BpX25v
cl9jYWNoZV9zcl9sb2NrX2JpdHMobm9yLCBOVUxMKTsKPiAgCWlmIChJU19FTkFCTEVEKENPTkZJ
R19NVERfU1BJX05PUl9TV1BfRElTQUJMRSkgfHwKPiAgCSAgICAoSVNfRU5BQkxFRChDT05GSUdf
TVREX1NQSV9OT1JfU1dQX0RJU0FCTEVfT05fVk9MQVRJTEUpICYmCj4gIAkgICAgIHBhcmFtcy0+
ZmxhZ3MgJiBTTk9SX0ZfU1dQX0lTX1ZPTEFUSUxFKSkgewoKW1NldmVyaXR5OiBMb3ddCkNhbiBy
ZW1vdmluZyBzcGlfbm9yX2NhY2hlX3NyX2xvY2tfYml0cygpIGZyb20gc3BpX25vcl9pbml0KCkg
bGVhdmUKbm9yLT5kZnNfc3JfY2FjaGUgc3RhbGUgYWZ0ZXIgc3VzcGVuZC9yZXN1bWUgb24gZmxh
c2hlcyB3aXRoClNOT1JfRl9TV1BfSVNfVk9MQVRJTEU/CgpXaGVuIGEgZmxhc2ggd2l0aCB2b2xh
dGlsZSBwcm90ZWN0aW9uIGJpdHMgbG9zZXMgcG93ZXIgZHVyaW5nIHN1c3BlbmQsIGl0cwpsb2Nr
IGJpdHMgcmVzZXQgdG8gcG93ZXItb24gZGVmYXVsdHMuICBVbmRlciBDT05GSUdfTVREX1NQSV9O
T1JfU1dQX0tFRVAsCnNwaV9ub3JfcmVzdW1lKCkgLT4gc3BpX25vcl9pbml0KCkgc2tpcHMgc3Bp
X25vcl90cnlfdW5sb2NrX2FsbCgpLCBzbwpub3ItPmRmc19zcl9jYWNoZSBpcyBuZXZlciByZWZy
ZXNoZWQgYW5kIGRlYnVnZnMgcmVwb3J0cyBzdGFsZSBsb2NrIHN0YXRlLgoKUmVmcmVzaGluZyB0
aGUgY2FjaGUgaW4gc3BpX25vcl9pbml0KCkgb25seSB3aGVuIFNOT1JfRl9TV1BfSVNfVk9MQVRJ
TEUgaXMKc2V0IHdvdWxkIHN0aWxsIGF2b2lkIHRoZSByZXN1bWUgcmVhZCBvbiBub24tdm9sYXRp
bGUgZmxhc2hlcyB3aGlsZSBrZWVwaW5nCmRlYnVnZnMgYWNjdXJhdGUgZm9yIHZvbGF0aWxlIG9u
ZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjI5LXNwaS1ub3ItcmVzdW1lLXNyLXYxLTEtMDgxMTEyOTU5MmM4QHBtLm1lP3Bh
cnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
