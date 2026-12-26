Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2257A606A321
	for <linux-mtd@archiver.kernel.org>; Sat, 26 Dec 2026 15:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L6CCzE5H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtlMJVmr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9eVbM9dk6d1iXL2aZ/84JGgRfdzlGBb9zNX8WLwYNGs=; b=L6CCzE5HjOsLXciIcRyQ05Hq52
	bzerBSBjboJlPBTyRP/dBWy/AZvJ3q4RYYrVjjbhUagmur6jxVM3w/k8ZUA0KEtU6JWQYYkd1iSOl
	NCtYGHBFhDOXheqoc7XiAfib/9gbhh+ZBptDrXcA2FGNeKzbSDVGV9cgT0Wxl4hX9Cc4FkW6LMA0p
	PtL6YYe7qZVIex02wNfAfF/9uTAmDCttu/IDtNlkxBpLCEuiLcHBMOWUmfadZchRoW5yLhMeOap1n
	Sx3HSFc7mHlzkDRRVX81EoQeHuuyEhjLpJOGp/P3Tmd94e8W50zjfQnDIRTJGJWJNYE2sZ9CU9aKf
	6VUNDsfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTjg-0000000HY3I-34am;
	Sat, 26 Dec 2026 15:31:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTjf-0000000HY3C-0Lhm
	for linux-mtd@lists.infradead.org;
	Sat, 26 Dec 2026 15:31:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 06D7D6014D;
	Sat, 26 Dec 2026 15:31:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7D01F000D9;
	Sat, 26 Dec 2026 15:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299065;
	bh=XdLniKmkF7onX9lpgOWxx91L+Geowumz/JH4o9CzAJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZtlMJVmrvhRgAOdPeBUFh6led4jTlRurkvkFgIlNZNkuCqeI0HF6NS1i9bIrYUrYC
	 6pw24xK7rz1Sw2hmWa2Va1MYwvzwshADAbtUsxhuB85qd4DX0oWPREcklvlI0uXvGP
	 h+tPqvVBGW4nVw3uAtO34Osnxv0i7VJqu4RYAN//2bfxNCsE6/YUDOkBhAK/pYXP5z
	 Ug1raJJeha7H+yEFwVC7Hj2xNIt0KEW5ongpP92Qhy9+p7hLik1QblieaoFqjm1AZ1
	 NFlSBxPyEgsRubgpx1zVIKfR2qnABspprg/7LfDhTwjHZwOz5y5B4B4RBZOKoSJfiq
	 /+jkRiMYDeQoA==
Message-ID: <sashiko-outbox-289064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mtd: rawnand: micron: Enable scrambling for
 MT29F64G08CBABA
To: conleylee@foxmail.com, linux-mtd@lists.infradead.org, miquel.raynal@bootlin.com, vigneshr@ti.com
Cc: richard@nod.at, linux-sunxi@lists.linux.dev
In-Reply-To: <tencent_8C44BE37164C95F26EA935E915E0B1217A0A@qq.com>
References: <20261226144549.74490-1-conleylee@foxmail.com>
 <tencent_8C44BE37164C95F26EA935E915E0B1217A0A@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 15:31:05 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogcmF3bmFuZDogdW5j
b25kaXRpb25hbCBzY3JhbWJsaW5nIGluIG1pY3Jvbl9uYW5kX2luaXQoKQogIGJyZWFrcyBmbGFz
aCBBQkkKLS0KCmNvbW1pdCA0ZmI4YWY3M2ZhOTQ2ODY1YjBiY2Y3MWM2OWFlOTA2NzNiMWMwM2Zh
CkF1dGhvcjogQ29ubGV5IExlZSA8Y29ubGV5bGVlQGZveG1haWwuY29tPgoKbXRkOiByYXduYW5k
OiBtaWNyb246IEVuYWJsZSBzY3JhbWJsaW5nIGZvciBNVDI5RjY0RzA4Q0JBQkEKClRoaXMgY29t
bWl0IHNldHMgTkFORF9ORUVEX1NDUkFNQkxJTkcgaW4gbWljcm9uX25hbmRfaW5pdCgpIHdoZW4g
dGhlIE9ORkkKbW9kZWwgc3RyaW5nIG1hdGNoZXMgIk1UMjlGNjRHMDhDQkFCQSIuCgo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9uYW5kX21pY3Jvbi5jIGIvZHJpdmVycy9tdGQv
bmFuZC9yYXcvbmFuZF9taWNyb24uYwo+IGluZGV4IDg4MDdiOGFhZGU0MWMuLjQ3NmZjYzBhNWM2
YTUgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvbmFuZF9taWNyb24uYwo+ICsr
KyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L25hbmRfbWljcm9uLmMKPiBAQCAtNDk5LDYgKzQ5OSwx
MSBAQCBzdGF0aWMgaW50IG1pY3Jvbl9uYW5kX2luaXQoc3RydWN0IG5hbmRfY2hpcCAqY2hpcCkK
PiAgCWlmIChtdGQtPndyaXRlc2l6ZSA9PSAyMDQ4KQo+ICAJCWNoaXAtPm9wdGlvbnMgfD0gTkFO
RF9CQk1fU0VDT05EUEFHRTsKPiAgCj4gKwlpZiAoY2hpcC0+cGFyYW1ldGVycy5tb2RlbCAmJgo+
ICsJICAgICFzdHJuY21wKGNoaXAtPnBhcmFtZXRlcnMubW9kZWwsICJNVDI5RjY0RzA4Q0JBQkEi
LAo+ICsJCSAgICAgc2l6ZW9mKCJNVDI5RjY0RzA4Q0JBQkEiKSAtIDEpKQo+ICsJCWNoaXAtPm9w
dGlvbnMgfD0gTkFORF9ORUVEX1NDUkFNQkxJTkc7Cj4gKwo+ICAJb25kaWUgPSBtaWNyb25fc3Vw
cG9ydHNfb25fZGllX2VjYyhjaGlwKTsKPiAgCj4gIAlpZiAob25kaWUgPT0gTUlDUk9OX09OX0RJ
RV9NQU5EQVRPUlkgJiYKCltTZXZlcml0eTogSGlnaF0KQ2FuIHVuY29uZGl0aW9uYWxseSBzZXR0
aW5nIE5BTkRfTkVFRF9TQ1JBTUJMSU5HIGluIG1pY3Jvbl9uYW5kX2luaXQoKQpicmVhayBvbi1m
bGFzaCBiYWNrd2FyZHMgY29tcGF0aWJpbGl0eSBmb3IgZXhpc3RpbmcgYm9hcmRzIHVzaW5nCk1U
MjlGNjRHMDhDQkFCQT8KCk1UMjlGNjRHMDhDQkFCQSBpcyBhbHJlYWR5IHByb2JlZCB2aWEgT05G
SSB3aXRob3V0IHNjcmFtYmxpbmcuICBFbmFibGluZwpOQU5EX05FRURfU0NSQU1CTElORyBpbiBz
dW54aV9uYW5kIHR1cm5zIG9uIGhhcmR3YXJlIExGU1Igc2NyYW1ibGluZyBpbgpzdW54aV9uZmNf
cmFuZG9taXplcl9lbmFibGUoKSBhbmQgYmFkLWJsb2NrIG1hcmtlciBkZS1zY3JhbWJsaW5nIGlu
CnN1bnhpX25mY19od19lY2NfZ2V0X3Byb3Rfb29iX2J5dGVzKCkuCgpBbnkgZXhpc3RpbmcgYm9h
cmQgd2l0aCB1bnNjcmFtYmxlZCBmbGFzaCBjb250ZW50cywgYW4gb24tZmxhc2ggQkJULCBvciBh
CmJvb3Rsb2FkZXItc2hhcmVkIHBhcnRpdGlvbiB3aWxsIHRoZW4gaGl0IHVuY29ycmVjdGFibGUg
RUNDIGVycm9ycyBhbmQKY29ycnVwdGVkIGJhZC1ibG9jayBtYXJrZXIgcmVhZHMuCgpCZWNhdXNl
IG1pY3Jvbl9uYW5kX2luaXQoKSBpcyBjb250cm9sbGVyLWFnbm9zdGljLCB0aGlzIGFsc28gYWZm
ZWN0cwpub24tc3VueGkgZHJpdmVycyB0aGF0IGhvbm9yIE5BTkRfTkVFRF9TQ1JBTUJMSU5HLCBz
dWNoIGFzIG1lc29uX25hbmQgaW4KbWVzb25fbmZjX2NtZF9hY2Nlc3MoKSBhbmQgbWVzb25fbmZj
X3JlYWRfcGFnZV9od2VjYygpLgoKU2luY2Ugc2NyYW1ibGluZyBpcyBub3QgcmVxdWlyZWQgYnkg
dGhlIE1pY3JvbiBkYXRhc2hlZXQgb3IgT05GSQpwYXJhbWV0ZXIgcGFnZSwgc2hvdWxkIHRoaXMg
YmUgZW5hYmxlZCBwZXIgYm9hcmQgdmlhIHRoZSBuYW5kLXJhbmRvbWl6ZXIKZGV2aWNldHJlZSBw
cm9wZXJ0eSBpbiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbXRkL25hbmQtY2hp
cC55YW1sCmluc3RlYWQ/CgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtv
LmRldi8jL3BhdGNoc2V0L3RlbmNlbnRfOEM0NEJFMzcxNjRDOTVGMjZFQTkzNUU5MTVFMEIxMjE3
QTBBQHFxLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
