Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD03606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 06:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P5PQJiY9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwoWk3q6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e4LAO32tCIjmBW1RZ0gwYP+5u3Weu70jc9LSQMu95QE=; b=P5PQJiY9B2ea1IUf5uWSr0jOSd
	oVFjN2sii2pWKb8g65Aanlz0wlmmKZb2D+t5HdhKo4LXKfHUX5OtJ2ibBPGEtN0sOPqEjyO+yMTFz
	dfDTyaB7tOxyuACxDe666MIY8NgZzjLXk2e4SlwbhM/uQB8MgTobcDPlvADhE5/UmyiKhLZ90aepw
	K7CgX81HczuDaHotloGSWSHf5KyaKoxHrJHx4GDOdLouI42Xydxx0VPatwgbnc+GkVk/nSh0mvCKL
	JnMWMyqIRnUqKPuKTaxu0/BEtHocu/ncM9VN6nagYPXoDIF6ar5GvFbcH/GGGzrh2svg94NdhCpB5
	umPknuiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap2h-00000008KQ4-2Gl8;
	Tue, 08 Dec 2026 06:51:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap2e-00000008KPy-2NFx
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 06:51:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8C3961259;
	Tue,  8 Dec 2026 06:51:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042ED1F0092B;
	Tue,  8 Dec 2026 06:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712671;
	bh=9+uSNYqGOKDOs/AdJQpiIH3kqx8E1gaQrnETghBYXMk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TwoWk3q6Z1V1uh0VJzKgvVEsJrHR76DMCz/hwvSSTVJhTXD7914WgqXHut5w18EDV
	 ihR57RBqpmDprMKdnQdmiiuL1seaQtBIks//U3fWabJNIooo5dhEHinnKJkb5AMoJv
	 bVB18/4XrjxcV0NcQ4u0RJjw551prlXYPgUg4S1+6RCTg4Ca4UmsCATfumBiA0EMqj
	 oBTydfAg3ZR8l1IMeHB5dRJJSFI1fVjEavnIt5hLrGJw7jiLKDvoBMD8R9miQVJh/n
	 U3Aph9Vm5BPOHNndk80OBlSkGgfOZ4U2/g48zziJ73IZ0SNpDBYljiPFE9LavE4VPL
	 qD+ofQMkIk72A==
Message-ID: <sashiko-outbox-255888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261208-b4-cs7542-nand-v12-3-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
 <20261208-b4-cs7542-nand-v12-3-b28d2a8032e0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:51:10 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiByYXduYW5kOiBj
czc1MnhfbmFuZDogbWlzc2luZyBjb25kX3Jlc2NoZWQoKSBpbiBQSU8KICBwb2xsaW5nIGxvb3Bz
Ci0tCgpjb21taXQgNDg1YmNjNGE4MWE5MTk5ZGRhOTZmYzk3NGFjMTcyYzE2ZTBkY2FhMwpBdXRo
b3I6IEZpbCBEdW5za3kgPGZpbGlwcC5kdW5za3lAZ21haWwuY29tPgoKbXRkOiByYXduYW5kOiBB
ZGQgQ29ydGluYSBDUzc1NDIgY29udHJvbGxlciBzdXBwb3J0CgpUaGlzIGNvbW1pdCBhZGRzIGEg
cmF3IE5BTkQgY29udHJvbGxlciBkcml2ZXIgZm9yIHRoZSBDb3J0aW5hIENTNzU0MgpzdXBwb3J0
aW5nIHByb2dyYW1tZWQgSS9PLCBzb2Z0d2FyZSBFQ0MsIGFuZCAyNTYtYnl0ZSBoYXJkd2FyZSBI
YW1taW5nCkVDQy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NzNzUyeF9u
YW5kLmMgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9jczc1MnhfbmFuZC5jCj4gbmV3IGZpbGUgbW9k
ZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi5lODJlMjU0ODE4ZTlmCj4gLS0tIC9kZXYv
bnVsbAo+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L2NzNzUyeF9uYW5kLmMKClsgLi4uIF0K
Cj4gK3N0YXRpYyBpbnQgY3M3NTJ4X25hbmRfcGlvKHN0cnVjdCBjczc1MnhfbmFuZF9ob3N0ICpo
LAo+ICsJCQkgICBjb25zdCBzdHJ1Y3QgY3M3NTJ4X25hbmRfb3AgKnAsIHU4ICpidWYsCj4gKwkJ
CSAgIHVuc2lnbmVkIGludCBsZW4sIGJvb2wgd3JpdGUpCj4gK3sKClsgLi4uIF0KCj4gKwkvKiBU
aGUgUElPIHRyYW5zZmVyIGhhcyBvbmUgYnVkZ2V0LCBpbmRlcGVuZGVudCBvZiB0aGUgTkFORCBS
L0Igd2FpdC4gKi8KPiArCWRlYWRsaW5lID0ga3RpbWVfZ2V0X25zKCkgKyBDUzc1WFhfUElPX1RJ
TUVPVVRfTVMgKiAodTY0KU5TRUNfUEVSX01TRUM7Cj4gKwlmb3IgKGkgPSAwOyBpIDwgbWF4KGxl
biwgMVUpOyBpICs9IHN0ZXApIHsKPiArCQl1NjQgbm93ID0ga3RpbWVfZ2V0X25zKCk7Cj4gKwo+
ICsJCWlmIChub3cgPj0gZGVhZGxpbmUpIHsKPiArCQkJcmV0ID0gLUVUSU1FRE9VVDsKPiArCQkJ
Z290byBvdXQ7Cj4gKwkJfQo+ICsJCWlmICh3cml0ZSAmJiBsZW4pCj4gKwkJCWZsX3dyaXRlbCho
LCBGTEFTSF9ORl9EQVRBLCBnZXRfdW5hbGlnbmVkX2xlMzIoYnVmICsgaSkpOwo+ICsJCWZsX3dy
aXRlbChoLCBGTEFTSF9GTEFTSF9BQ0NFU1NfU1RBUlQsCj4gKwkJCSAgRkxBU0hfU1RBUlRfUkVH
UkVRIHwgRkxBU0hfU1RBUlRfQ01EKHdyaXRlID8gRkxBU0hfV1QgOiBGTEFTSF9SRCkpOwo+ICsJ
CS8qIFBvbGwgd2l0aG91dCBzbGVlcGluZyBhbmQgbWVhc3VyZSB0aGUgcmVtYWluaW5nIHdhbGwt
Y2xvY2sgdGltZS4gKi8KPiArCQlyZXQgPSByZWFkbF9wb2xsX3RpbWVvdXQoaC0+aW9iYXNlX2Zs
ICsgRkxBU0hfRkxBU0hfQUNDRVNTX1NUQVJULAo+ICsJCQkJCSB2YWx1ZSwgISh2YWx1ZSAmIEZM
QVNIX1NUQVJUX1JFR1JFUSksIDAsCj4gKwkJCQkJIERJVl9ST1VORF9VUF9VTEwoZGVhZGxpbmUg
LSBub3csIE5TRUNfUEVSX1VTRUMpKTsKPiArCQlpZiAocmV0KQo+ICsJCQlnb3RvIG91dDsKPiAr
CQlpZiAoIXdyaXRlICYmIGxlbikKPiArCQkJYnVmW2ldID0gZmxfcmVhZGwoaCwgRkxBU0hfTkZf
REFUQSkgPj4gKChpICUgNCkgKiA4KTsKPiArCX0KPiArCXJldCA9IHAtPndhaXRfcmVhZHkgPyBj
czc1MnhfbmFuZF93YWl0X3JlYWR5KGgsIHAtPndhaXRyZHlfdGltZW91dF9tcykgOiAwOwoKW1Nl
dmVyaXR5OiBNZWRpdW1dCkNhbiBjczc1MnhfbmFuZF9waW8oKSBhbmQgY3M3NTJ4X25hbmRfd29y
ZHMoKSBjYXVzZSBsb25nIHNjaGVkdWxpbmcKc3RhbGxzIG9uIG11bHRpLXBhZ2UgcmVhZHMgb3Ig
c3RhbGxlZCBQSU8gY3ljbGVzPwoKQm90aCBsb29wcyBwYXNzIHNsZWVwX3VzID0gMCB0byByZWFk
bF9wb2xsX3RpbWVvdXQoKSwgd2hpY2ggYnVzeS1zcGlucwp3aXRob3V0IHNsZWVwaW5nIG9yIGNh
bGxpbmcgY29uZF9yZXNjaGVkKCkuICBEdXJpbmcgYSBsYXJnZSByZWFkCihtdGRjaGFyX3JlYWQo
KSAtPiBtdGRfcmVhZCgpIC0+IG5hbmRfZG9fcmVhZF9vcHMoKSksIHRoZSBOQU5EIGNvcmUKcmVh
ZHMgcGFnZXMgYmFjay10by1iYWNrIGFjcm9zcyB1cCB0byBLTUFMTE9DX01BWF9TSVpFIGJ5dGVz
IHdpdGhvdXQKY2FsbGluZyBjb25kX3Jlc2NoZWQoKS4KClVuZGVyIENPTkZJR19QUkVFTVBUX05P
TkUsIG1pZ2h0X3Jlc2NoZWQoKSBpcyBhIG5vLW9wLCBhbmQKY2hlY2tfZmxhc2hfY3RybF9zdGF0
dXMoKSwgd2FpdF9yZWcoKSwgYW5kIHRoZSBwb3N0LXRyYW5zZmVyCmNzNzUyeF9uYW5kX3dhaXRf
cmVhZHkoKSBub3JtYWxseSBzdWNjZWVkIG9uIHRoZSBmaXJzdCBwb2xsIHdpdGhvdXQKc2xlZXBp
bmcuICBBIG11bHRpLXBhZ2UgcmVhZCBjYW4gdGh1cyBtb25vcG9saXplIHRoZSBDUFUgZm9yIHNl
Y29uZHMuCgpVbmxpa2UgY3M3NTJ4X25hbmRfd29yZHMoKSwgY3M3NTJ4X25hbmRfcGlvKCkgZG9l
cyBub3QgY2FwIGVhY2ggcG9sbCB0bwpDUzc1WFhfUElPX1dPUkRfVElNRU9VVF9VUyBhbmQgcGFz
c2VzIHRoZSByZW1haW5pbmcgMTAwIG1zIGJ1ZGdldCB0bwpyZWFkbF9wb2xsX3RpbWVvdXQoKS4g
IEEgc3RhbGxlZCBjeWNsZSB0aGVyZWZvcmUgc3BpbnMgdW5wcmVlbXB0aWJseSBmb3IKdXAgdG8g
MTAwIG1zIHVuZGVyIGJvdGggQ09ORklHX1BSRUVNUFRfTk9ORSBhbmQgQ09ORklHX1BSRUVNUFRf
Vk9MVU5UQVJZLgoKQ2FsbGluZyBjb25kX3Jlc2NoZWQoKSBiZXR3ZWVuIHN1Yi1vcGVyYXRpb25z
IG9yIHBhZ2VzIGFuZCBjYXBwaW5nIHRoZQpwZXItaXRlcmF0aW9uIHBvbGwgdGltZW91dCBpbiBj
czc1MnhfbmFuZF9waW8oKSB3b3VsZCBhdm9pZCB0aGVzZQpzdGFsbHMuCgotLSAKU2FzaGlrbyBB
SSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA4LWI0LWNz
NzU0Mi1uYW5kLXYxMi0wLWIyOGQyYTgwMzJlMEBnbWFpbC5jb20/cGFydD0zCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRp
c2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtbXRkLwo=
