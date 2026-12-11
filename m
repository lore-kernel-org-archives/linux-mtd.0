Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB56E606A687
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uq3CVZtM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRVVDROm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9zSmxMAB2shX8JSRshS8W42X/CfMJvq93U1+wrxfVRw=; b=Uq3CVZtMk0+n1Ubgcc5lHQxkgA
	DtrxNQrJLxg74703qvrCHzWojZki8xbskwHS/I9IamF3OkvUm1VevFXI6qZma3gWUtuWrUmewbGtS
	T3AGK457sRYrNfO5gVB0onFwv/5lefscLF/AeXN4n45YRuaoN4waoaF0+CBkfn5kS4FYeFUGMCGHp
	o1j7CSTyk/7WzsFSikWx45rb6mEF9dGVQ1DlQGQ9CndadvYbXyGgRv7Izz3XgMGc5a/8lnFTVddXF
	9s+caKqMoZzORHcqo+snqZvqborxvikUubpchw04qmMiupA6eI/BPX1hV6cZMxApYwcJ5N4ypHGMD
	zO+4iF6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzSa-00000000eey-0Ewi;
	Fri, 11 Dec 2026 12:10:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzSY-00000000eeo-3pfl
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:10:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0D1A61F90;
	Fri, 11 Dec 2026 12:10:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2C01F0092B;
	Fri, 11 Dec 2026 12:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991045;
	bh=1UiC5YPYwivM+wUK50PH4QB3ay5iXiyADBMuh+CSvBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FRVVDROmZa0XAL4cP2AmD1EQQzJ0wbWjH0SSXiYRAIOJ4tltvYb09IUQpppy5iPZW
	 fWMZeV+WtBa8bK5mnuExo98JWlfXDXeC/KKBvAw2eSI4WgYQzxg8PP99uTMuATmAAp
	 DJEbSV89m9Vu6yijtmcGLghluUFm0fkWRXOOEaI9Pb8lyQN1CzAiGzAelSE6aYRUx3
	 eJ6hK3lzusHS/OcDnVuyZF2BE6zUolwXvG6GoUlbqiZZ9bBLEmSUb1G2ea8meATcWR
	 9+FTKpCJ0vxpByq05ywP890RdIUag7RoSs2oAZ3Aag44fMDySpRCGBO6P0FCiA3EtL
	 xRlyzKuaAxlOA==
Message-ID: <sashiko-outbox-263347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/13] mtd: spi-nor: winbond: Add support for W25H25RV-M
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Steam Lin" <STLin2@winbond.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261211-winbond-upstreaming-spi-nor-w25h-v1-7-73aedf953359@bootlin.com>
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
 <20261211-winbond-upstreaming-spi-nor-w25h-v1-7-73aedf953359@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:10:44 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGktbm9yOiB3aW5i
b25kOiByZWR1bmRhbnQgU1BJX05PUl9RVUFEX1BQIGZsYWcgb24KICBXMjVIMjVSVi1NCi0tCgpj
b21taXQgOGZmNzBmYWY2YTFkZWQ1MDY5MzdjYzRkN2EyZjIwZTlhMGE5ZThlNwpBdXRob3I6IE1p
cXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+CgptdGQ6IHNwaS1ub3I6IHdp
bmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVIMjVSVi1NCgpUaGlzIGNvbW1pdCBhZGRzIGEgZmxh
c2hfaW5mbyBlbnRyeSBmb3IgdGhlIFdpbmJvbmQgVzI1SDI1UlYtTSBTUEktTk9SIGZsYXNoCmlu
IHdpbmJvbmRfbm9yX3BhcnRzW10uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9y
L3dpbmJvbmQuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4gaW5kZXggNjRhMmEy
ZjgxYzE1NS4uOTQ2OTVmMTMxZjM2MCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9y
L3dpbmJvbmQuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4gQEAgLTU1
Niw2ICs1NTYsMTEgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZvIHdpbmJvbmRfbm9y
X3BhcnRzW10gPSB7Cj4gIAkJLyogVzI1SDEyUlYtTSAqLwo+ICAJCS5pZCA9IFNOT1JfSUQoMHhl
ZiwgMHg5MCwgMHgxOCksCj4gIAkJLmZsYWdzID0gU1BJX05PUl9RVUFEX1BQIHwgU1BJX05PUl9I
QVNfTE9DSyB8IFNQSV9OT1JfSEFTX1RCIHwgU1BJX05PUl9IQVNfQ01QLAo+ICsJfSwgewo+ICsJ
CS8qIFcyNUgyNVJWLU0gKi8KPiArCQkuaWQgPSBTTk9SX0lEKDB4ZWYsIDB4OTAsIDB4MTkpLAo+
ICsJCS5mbGFncyA9IFNQSV9OT1JfUVVBRF9QUCB8IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9S
X0hBU19UQiB8Cj4gKwkJCSBTUElfTk9SX1RCX1NSX0JJVDYgfCBTUElfTk9SXzRCSVRfQlAgfCBT
UElfTk9SX0hBU19DTVAsCgpbU2V2ZXJpdHk6IExvd10KSXMgU1BJX05PUl9RVUFEX1BQIG5lZWRl
ZCBmb3IgVzI1SDI1UlYtTT8KClNpbmNlIC5zaXplIGlzIHVuc2V0LCBpbml0aWFsaXphdGlvbiBy
ZWxpZXMgb24gU0ZEUCwgYW5kIFcyNUgyNVJWLU0gYWR2ZXJ0aXNlcwoxUy0xUy00UyBRdWFkIFBh
Z2UgUHJvZ3JhbSBpbiBpdHMgNEJBSVQgdGFibGUuICBzcGlfbm9yX3BhcnNlXzRiYWl0KCkKdW5j
b25kaXRpb25hbGx5IGNsZWFycyBTTk9SX0hXQ0FQU19QUF8xXzFfNCBhbmQgcmVwb3B1bGF0ZXMg
dGhlIHBhZ2UgcHJvZ3JhbQpjYXBhYmlsaXRpZXMgYW5kIDQtYnl0ZSBvcGNvZGUgZnJvbSA0QkFJ
VCwgc28gU1BJX05PUl9RVUFEX1BQIGhhcyBubyBlZmZlY3QuCgpQZXIgc3RydWN0IGZsYXNoX2lu
Zm8sIC5mbGFncyBpcyBtZWFudCBmb3IgY2FwYWJpbGl0aWVzIG5vdCBkZWZpbmVkIGluIFNGRFAK
dGFibGVzLCBhbmQgb3RoZXIgNEJBSVQtY2FwYWJsZSBXaW5ib25kIGVudHJpZXMgKHN1Y2ggYXMg
VzI1UTI1NkpXLU0gYW5kClcyNVE1MTJKVi1NKSBvbWl0IFNQSV9OT1JfUVVBRF9QUC4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTEtd2luYm9uZC11cHN0cmVhbWluZy1zcGktbm9yLXcyNWgtdjEtMC03M2FlZGY5NTMzNTlAYm9v
dGxpbi5jb20/cGFydD03CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
