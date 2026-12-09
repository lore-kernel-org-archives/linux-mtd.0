Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5553606A335
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VtDxGxb9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrkIQbxX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ilwDrJShGbK/deJDAgBAoXVxKsJF962y2/iw5yFfG/o=; b=VtDxGxb9sJiom6YPGmPkszaU23
	+n+I3+RKsAvuhhjHlpBEgvFU3nrc6it/4a07gkukpO5fKi57tOwws49qLxx950CYYZaMsn9cojEpk
	9KObWYh9V/n88FOhIl+6Sjg2nZ1etluxCkqEYRqqJvVMZ6s7l00htVM3Yt3W1SHURUZ6XR96j9s2h
	6hj1XUVpgi0IGFo8aA2P2JKgwfFRBNFkhK7Hz3ySSZTr/PF8hs4JQB25jpAQ/POx76dPKago2kXbC
	oEYkZ3d3sALzQxoONf+GK20ZSrBV6w6bHGMyfp13pzNnMNwaqyS3c+73OYEs6kp7xKU7fNNpbOWCS
	vFMscK1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEAt-0000000BQpc-1GmG;
	Wed, 09 Dec 2026 09:41:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEAs-0000000BQpB-0UHA
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:41:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ADB744367C;
	Wed,  9 Dec 2026 09:41:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A80D1F00936;
	Wed,  9 Dec 2026 09:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809281;
	bh=8FFsuhG+Y3MY0WNK3+a+agn3xBREh+q4UE5tSgJ3Zuw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BrkIQbxXD+6kk7a7Aeuhu1/2A6poYmTdcyDgBfpqeAM9piF/bjTvrbsFGmNf0vLU9
	 ZTUXEAYMF062qp1Sx46hIACrVeY2GWAJB8WjP/dHIvJXCCk1MC9z2ELE+O9P5dyy2+
	 yMIPFj1G109Kgs4zGRL+4ohFpbMLqzbh7R6r97gKHed/GfbSCLBeOYb4SbH204rPfu
	 4V9Pg750lfs+Ic3ljircMoG6Bg46kQEmLFigqzPQ6RWCC1bhvi19jSBPUemA6zyT/X
	 1oT6lzop/vnuZZl0cBRWdWG+jRJu11grInJpuZErh22b36A5G6WQSiifXkeM9THiZU
	 qo7wBWvLds/AQ==
Message-ID: <sashiko-outbox-258422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] mtd: spi-nor: gigadevice: Add support for
 gd55lb02gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkT9SkrkmO5PeQr@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkT9SkrkmO5PeQr@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:41:20 +0000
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
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtdGQ6IHNwaS1ub3I6IGdk
NTVsYjAyZ2YgU1dQIGlnbm9yZXMgYW5kIHByZXNlcnZlcyBTUjEgYml0IDYKICAoQlA0KQotIFtI
aWdoXSBtdGQ6IHNwaS1ub3I6IGdkNTVsYjAyZ2YgU1dQIGlnbm9yZXMgU1IyIENNUCBhbmQgY2xv
YmJlcnMgU1IyCiAgb24gV1JTUgotIFtMb3ddIG10ZDogc3BpLW5vcjogZ2lnYWRldmljZTogZ2Q1
NWxiMDJnZiBwbGFjZWQgb3V0IG9mIHNvcnRlZAogIEpFREVDLUlEIG9yZGVyCi0tCgpjb21taXQg
NDJiNzg1N2U5MzcwNGU0NTgyMDUzYTcwNmMwODhhMDQzYzEwODBiYQpBdXRob3I6IFRlbmcgV3Ug
PGdpZ2FkZXZpY2UyMDI1QGdtYWlsLmNvbT4KCm10ZDogc3BpLW5vcjogZ2lnYWRldmljZTogQWRk
IHN1cHBvcnQgZm9yIGdkNTVsYjAyZ2YKClRoaXMgY29tbWl0IGFkZHMgYSBmbGFzaF9pbmZvIGVu
dHJ5IGZvciB0aGUgR2lnYURldmljZSBHRDU1TEIwMkdGIFNQSSBOT1IKZmxhc2ggd2l0aCBTUElf
Tk9SX0hBU19MT0NLIGFuZCBTUElfTk9SXzRCSVRfQlAgdG8gZW5hYmxlIHNvZnR3YXJlIHdyaXRl
CnByb3RlY3Rpb24gd2hpbGUgcmVseWluZyBvbiBTRkRQIGZvciB0aGUgcmVtYWluaW5nIHBhcmFt
ZXRlcnMuCgpMaW5rOiBodHRwczovL2dpdGh1Yi5jb20vV1QtODg2L0RBVEFTSEVFVAoKPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMgYi9kcml2ZXJzL210ZC9z
cGktbm9yL2dpZ2FkZXZpY2UuYwo+IGluZGV4IDE2MjIxYjVhNjE5OWQuLjUzYzQ2ZmFkNTRhNWEg
MTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvc3BpLW5vci9naWdhZGV2aWNlLmMKPiArKysgYi9k
cml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYwo+IEBAIC01Myw2ICs1Myw5IEBAIHN0YXRp
YyBjb25zdCBzdHJ1Y3QgZmxhc2hfaW5mbyBnaWdhZGV2aWNlX25vcl9wYXJ0c1tdID0gewo+ICAJ
fSwgewo+ICAJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg2MCwgMHgxYiksIC8qIGdkNTVsYjAxZ2Yg
Ki8KPiAgCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwgU1BJX05PUl80QklUX0JQLAo+ICsJ
fSwgewo+ICsJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg2MCwgMHgxYyksIC8qIGdkNTVsYjAyZ2Yg
Ki8KPiArCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwgU1BJX05PUl80QklUX0JQLAoKW1Nl
dmVyaXR5OiBIaWdoXQpEb2VzIGxlYXZpbmcgU1IxIGJpdCA2IChCUDQpIG91dHNpZGUgdGhlIFNX
UCBtYXNrcyBicmVhayBsb2NraW5nIGFuZAp1bmxvY2tpbmcgd2hlbiBub24tdm9sYXRpbGUgQlA0
IGlzIGFscmVhZHkgc2V0IGJ5IGEgYm9vdGxvYWRlciBvciBmYWN0b3J5CnByb2dyYW1tZXI/CgpX
aXRoIG9ubHkgU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfNEJJVF9CUCwgYnBfbWFzayBjb3Zl
cnMgYml0cyAyLTUgYW5kCnRiX21hc2sgaXMgMC4gIHNwaV9ub3JfZ2V0X2xvY2tlZF9yYW5nZV9z
cigpIG1hc2tzIFNSMSB3aXRoIGJwX21hc2sgYW5kCmRpc2NhcmRzIEJQNCwgc28gd2hlbiBCUDQ9
MSBhbmQgQlAzOjA9MCBpdCByZXBvcnRzIHRoZSBmbGFzaCBhcyB1bmxvY2tlZCwKY2F1c2luZyBz
cGlfbm9yX3NyX3VubG9jaygpIHRvIHJldHVybiAwIGVhcmx5IHdpdGhvdXQgY2xlYXJpbmcgQlA0
LgoKV2hlbiBCUDQ9MSBhbmQgQlAzOjAgaXMgbm9uLXplcm8sIHNwaV9ub3JfYnVpbGRfc3IoKSBw
cmVzZXJ2ZXMgQlA0PTEgdmlhCm9sZF9zclswXSAmIH5icF9tYXNrICYgfnRiX21hc2sgb24gZXZl
cnkgV1JTUiB3cml0ZS4gIFVubG9jayB0aGVuIGxlYXZlcwpCUDQ9MSBzZXQgaW4gaGFyZHdhcmUs
IGFuZCBsb2NrIGNvbWJpbmVzIEJQND0xIHdpdGggNC1iaXQgQlAzOjAgdmFsdWVzCnRoYXQgcHJv
dGVjdCBhIGRpZmZlcmVudCByYW5nZSB0aGFuIExpbnV4IHJlcG9ydHMuCgpbU2V2ZXJpdHk6IEhp
Z2hdCkNhbiBldmVyeSBTV1Agd3JpdGUgb24gZ2Q1NWxiMDJnZiBjbG9iYmVyIG5vbi12b2xhdGls
ZSBTUjIgYml0cyBhbmQgaWdub3JlCnRoZSBDTVAgYml0IGluIFNSMiAoUzE0KT8KCkluIHRoZSBT
RkRQIGR1bXAsIEJGUFQgRFdPUkQxNSBzZXRzIFFFUiB0byAwMDFiLCBzbyBzcGlfbm9yX3BhcnNl
X2JmcHQoKQpjbGVhcnMgb3Bjb2Rlcy5yZWFkX3NyMiBhbmQgb3Bjb2Rlcy53cml0ZV9zcjEgd2hp
bGUga2VlcGluZyAyLWJ5dGUgV1JTUgooMHgwMSkuICBXaXRoIHJlYWRfc3IyIGNsZWFyZWQsIHNw
aV9ub3JfcmVhZF9zcjJfY2FyZWZ1bCgpIG5ldmVyIHJlYWRzClNSMiBhbmQgaW5zdGVhZCBzeW50
aGVzaXplcyAweDAyIChxdWFkKSBvciAweDAwIChub24tcXVhZCkuCgpFdmVyeSBsb2NrIG9yIHVu
bG9jayB0aGVuIHdyaXRlcyB0aGF0IHN5bnRoZXNpemVkIGJ5dGUgdmlhCnNwaV9ub3Jfd3JpdGVf
c3IxX2FuZF9zcjIoKSwgb3ZlcndyaXRpbmcgbm9uLXZvbGF0aWxlIFNSMiBiaXRzIHN1Y2ggYXMK
U1JQMSwgQ01QLCBhbmQgKG9uIDEtYml0LzItYml0IGhvc3RzKSBRRS4gIFdpdGhvdXQgU1BJX05P
Ul9IQVNfQ01QLCBDTVA9MQphbmQgQlAzOjA9MCBhbHNvIG1ha2VzIHNwaV9ub3Jfc3JfdW5sb2Nr
KCkgcmV0dXJuIDAgZWFybHkgd2hpbGUgbG9ja2VkLgoKUmVzdG9yaW5nIG9wY29kZXMucmVhZF9z
cjIgaW4gYSBsYXRlX2luaXQgZml4dXAgKGxpa2UKd2luYm9uZF9ub3JfbGF0ZV9pbml0KCkpIGFu
ZCBkZWNsYXJpbmcgU1BJX05PUl9IQVNfQ01QIHdvdWxkIGF2b2lkIGJvdGgKaXNzdWVzLgoKPiAg
CX0sIHsKPiAgCQkuaWQgPSBTTk9SX0lEKDB4YzgsIDB4NDAsIDB4MTYpLAo+ICAJCS5uYW1lID0g
ImdkMjVxMzIiLAoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGlzIDB4YzgsIDB4NjAsIDB4MWMg
ZW50cnkgKGFsb25nIHdpdGggdGhlIG90aGVyIDEuOFYgZW50cmllcwphZGRlZCBpbiBjb21taXQg
Im10ZDogc3BpLW5vcjogZ2lnYWRldmljZTogQWRkIHN1cHBvcnQgZm9yIGdkMjVsYjUxMm1mIikK
YmUgcGxhY2VkIGFmdGVyIDB4YzgsIDB4NjAsIDB4MTggKGdkMjVscTEyOGQpIHJhdGhlciB0aGFu
IGJlZm9yZQoweGM4LCAweDQwLCAweDE2PwoKZ2lnYWRldmljZV9ub3JfcGFydHNbXSBoYXMgYmVl
biBrZXB0IHNvcnRlZCBieSBKRURFQyBJRCBzaW5jZSBjb21taXQKMWQ4ZTY0ZjQwYjI0ICgibXRk
OiBzcGktbm9yOiBnaWdhZGV2aWNlOiBzb3J0IGZsYXNoX2luZm8gZGF0YWJhc2UiKSwgYW5kCnRo
ZSAxLjhWIGJsb2NrIGNvbW1lbnQgYWxzbyByZWZlcnMgdG8gdGhlIDMuM1YgZW50cmllcyAiYWJv
dmUiLCB3aGljaAphY3R1YWxseSBzaXQgYmVsb3cgdGhpcyBwb3NpdGlvbi4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvNjM3N2IwMmM2OThl
NDJlOWIxZmZjYjkyZDRkNGIzNjdAZ21haWwuY29tP3BhcnQ9OAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9u
IG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LW10ZC8K
