Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F108D606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 11:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ix2RWMIi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/NO7GjPqmmiel77eJWiVkpZYKbtGqRt9utvqe0V7Aso=; b=ix2RWMIidqNnh7jIjoG/kZlVcU
	wbiCHz0lnPtf6rTyUFmy/eAghHqt4wqDOhPPNXXOLD7PNcNFlhxFoZNwA5jQAiYcbWrYFNYPQ/1+G
	+mxWOSElNH2lhzbXmSUxBx/5099Q56QPTgVk5DVVG8a/OK0e8M+gI7Th7r2RBtlKqshjdfkbXX5aU
	gBpp8QroNFZfHTbqSO97WUB6GN9qOUZUHhM/VjKxKKO0oQVkyBvfMN1UO75jhjg2SccIWBYGELI2w
	Z08ydTjFfx7HMGHQ1aZvctImC2qnxKkD18OyXn1k3fUGa3io3aprBfjcKK9B93cFrpv6T+X62GEtg
	btIkg0kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatUC-00000008rv4-0E1O;
	Tue, 08 Dec 2026 11:35:56 +0000
Received: from aposti.net ([185.119.170.32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatU6-00000008ruR-0NJu
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 11:35:54 +0000
Message-ID: <b83e68eb65e18e29afa80fc69d964ecbd3dcdd35.camel@crapouillou.net>
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
From: Paul Cercueil <paul@crapouillou.net>
To: Lee Jones <lee@kernel.org>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger
 <richard@nod.at>, Vignesh Raghavendra	 <vigneshr@ti.com>,
 linux-mtd@lists.infradead.org, linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 08 Dec 2026 12:35:37 +0100
In-Reply-To: <20261207133948.3527519-2-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
	 <20261207133948.3527519-2-lee@kernel.org>
Autocrypt: addr=paul@crapouillou.net; prefer-encrypt=mutual;
 keydata=mQENBF0KhcEBCADkfmrzdTOp/gFOMQX0QwKE2WgeCJiHPWkpEuPH81/HB2dpjPZNW03ZM
 LQfECbbaEkdbN4YnPfXgcc1uBe5mwOAPV1MBlaZcEt4M67iYQwSNrP7maPS3IaQJ18ES8JJ5Uf5Uz
 FZaUawgH+oipYGW+v31cX6L3k+dGsPRM0Pyo0sQt52fsopNPZ9iag0iY7dGNuKenaEqkYNjwEgTtN
 z8dt6s3hMpHIKZFL3OhAGi88wF/21isv0zkF4J0wlf9gYUTEEY3Eulx80PTVqGIcHZzfavlWIdzhe
 +rxHTDGVwseR2Y1WjgFGQ2F+vXetAB8NEeygXee+i9nY5qt9c07m8mzjABEBAAG0JFBhdWwgQ2VyY
 3VlaWwgPHBhdWxAY3JhcG91aWxsb3UubmV0PokBTgQTAQoAOBYhBNdHYd8OeCBwpMuVxnPua9InSr
 1BBQJdCoXBAhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAAAoJEHPua9InSr1BgvIH/0kLyrI3V0f
 33a6D3BJwc1grbygPVYGuC5l5eMnAI+rDmLR19E2yvibRpgUc87NmPEQPpbbtAZt8On/2WZoE5OIP
 dlId/AHNpdgAtGXo0ZX4LGeVPjxjdkbrKVHxbcdcnY+zzaFglpbVSvp76pxqgVg8PgxkAAeeJV+ET
 4t0823Gz2HzCL/6JZhvKAEtHVulOWoBh368SYdolp1TSfORWmHzvQiCCCA+j0cMkYVGzIQzEQhX7U
 rf9N/nhU5/SGLFEi9DcBfXoGzhyQyLXflhJtKm3XGB1K/pPulbKaPcKAl6rIDWPuFpHkSbmZ9r4KF
 lBwgAhlGy6nqP7O3u7q23hRU=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_033550_302370_E2B8A072 
X-CRM114-Status: GOOD (  13.97  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTGVlLAoKTGUgbHVuZGkgMDcgZMOpY2VtYnJlIDIwMjYgw6AgMTM6MzggKzAwMDAsIExlZSBK
b25lcyBhIMOpY3JpdMKgOgo+IEVhY2ggMzItYml0IEJDSF9CSEVSUm4gcmVnaXN0ZXIgaG9sZHMg
dHdvIDEzLWJpdCBiaXRmbGlwIGluZGljZXMsIHNvCj4gdGhlIGV2ZW4taXRlcmF0aW9uIGJyYW5j
aCBpbiBqejQ3MjViX2NvcnJlY3QoKSByZWFkcyBvbmUgcmVnaXN0ZXIgcGVyCj4gdHdvIGVycm9y
cy7CoCBVc2luZyBCQ0hfQkhFUlIwICsgKGkgKiA0KSBhZHZhbmNlcyBieSA4IGJ5dGVzIHBlcgo+
IHJlZ2lzdGVyCj4gaW5zdGVhZCBvZiA0LCByZWFkaW5nIHRoZSB3cm9uZyBCQ0hfQkhFUlJuIGFu
ZCBhZGphY2VudCBpbnRlcnJ1cHQKPiByZWdpc3RlcnMgZm9yIGkgPj0gMiBhbmQgY29ycnVwdGlu
ZyBOQU5EIGRhdGEuCj4gCj4gSW5kZXggdGhlIGVycm9yIHJlZ2lzdGVyIGF0IEJDSF9CSEVSUjAg
KyAoaSAvIDIpICogNC4KPiAKPiBGaXhlczogM2U2YWMyYWQ5MGIzICgibXRkOiByYXduYW5kOiBp
bmdlbmljOiBBZGQgc3VwcG9ydCBmb3IgdGhlCj4gSlo0NzI1QiIpCj4gQ2xvc2VzOgo+IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9idWcvbGludXgtYjI2YjdjYTAtMmU5MC00ZTJjLThhMWQtOTA2NDJk
MWZmYjg1Cj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBMZWUg
Sm9uZXMgPGxlZUBrZXJuZWwub3JnPgoKSSBqdXN0IGNoZWNrZWQgd2l0aCB0aGUgbWFudWFsIGFu
ZCB0aGF0J3MgYSB2YWxpZCBmaXguCgpSZXZpZXdlZC1ieTogUGF1bCBDZXJjdWVpbCA8cGF1bEBj
cmFwb3VpbGxvdS5uZXQ+CgpDaGVlcnMsCi1QYXVsCgo+IC0tLQo+IMKgZHJpdmVycy9tdGQvbmFu
ZC9yYXcvaW5nZW5pYy9qejQ3MjViX2JjaC5jIHwgMiArLQo+IMKgMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRk
L25hbmQvcmF3L2luZ2VuaWMvano0NzI1Yl9iY2guYwo+IGIvZHJpdmVycy9tdGQvbmFuZC9yYXcv
aW5nZW5pYy9qejQ3MjViX2JjaC5jCj4gaW5kZXggZjJlMDQ4ZWZlOTFjLi43ZTBlNGM5YzQzYjAg
MTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvaW5nZW5pYy9qejQ3MjViX2JjaC5j
Cj4gKysrIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvaW5nZW5pYy9qejQ3MjViX2JjaC5jCj4gQEAg
LTI1NSw3ICsyNTUsNyBAQCBzdGF0aWMgaW50IGp6NDcyNWJfY29ycmVjdChzdHJ1Y3QgaW5nZW5p
Y19lY2MKPiAqYmNoLAo+IMKgCQlpZiAoaSAmIDEpIHsKPiDCoAkJCWJpdCA9IChyZWcgJiBCQ0hf
QkhFUlJfSU5ERVgxX01BU0spID4+Cj4gQkNIX0JIRVJSX0lOREVYMV9TSElGVDsKPiDCoAkJfSBl
bHNlIHsKPiAtCQkJcmVnID0gcmVhZGwoYmNoLT5iYXNlICsgQkNIX0JIRVJSMCArIChpICoKPiA0
KSk7Cj4gKwkJCXJlZyA9IHJlYWRsKGJjaC0+YmFzZSArIEJDSF9CSEVSUjAgKyAoaSAvIDIpCj4g
KiA0KTsKPiDCoAkJCWJpdCA9IChyZWcgJiBCQ0hfQkhFUlJfSU5ERVgwX01BU0spID4+Cj4gQkNI
X0JIRVJSX0lOREVYMF9TSElGVDsKPiDCoAkJfQo+IMKgCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFp
bGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtbXRkLwo=
