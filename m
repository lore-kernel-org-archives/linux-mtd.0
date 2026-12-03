Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B530B606A683
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GExvi3px;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjYiHQYr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RgcnuFG/CFu1SiZPnEza3I5GeiW0wcQvAgXzdRbHItw=; b=GExvi3pxmTJGppHzbTvvvu4rNY
	+N6OV/7MItDDyi5LtZLKsk3d/PQaW6KAvqM5d79mmZMWxlkBG2cPXyf5/6n1EDdcVaXEhXBDpzeoU
	zrAdqDP2/4ut/VlCJ8skqCq6UxMpWb/v+OI4rcjY4OnSV6hI+hfclK8RsE2929Cg9/HxqWj3IbMlt
	ZzaVjrwsWOZRl4dwORdny6wrSnm9dgwyIqfoxiejDWZZHYN61B7ivYbvDBR8djQ/LZhfOnbiGBWen
	mxJFDWXpy9P8SGf94jn/XPohJVdlnQC+VhVPIqbveuYfjs4KlgE6kYHFIjckyupkWz2LAVWGhpCt5
	788psbzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5D2-0000000EQ7K-2EF6;
	Thu, 03 Dec 2026 11:42:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5D1-0000000EQ6c-0JOQ
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 11:42:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C74FC440AA;
	Thu,  3 Dec 2026 11:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499881F0089F;
	Thu,  3 Dec 2026 11:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298159;
	bh=9BKVyLP1Vmn+b41+m1Sn0TyIj6BC3Qw/nKD6WVhCJ3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HjYiHQYrslVdL7HtAxeiBQplW/7VKjsr1VW0M5Fwlf5wepiKjfKYIxlckBMXpaIZL
	 V7uC2pkCcf9e481n0fJ7FmGnCEzVf2ALx+jDwwnhURU0vCPi1bx5yfmp/gE9y/cS+Q
	 7LXZ9tbs0nB5Pj2ml4FReHNI1Zsgdn00Fywi4zbWn40Tb4ZVRXEo2FQQeGia+2Fu/Z
	 2+uUuTko+prgNW8+lVPfH6IbLYR5btJ3yAwTURmEzZ2c21wfJ3uXWz5TvRDXAljDAz
	 gvKKCnX+Fo7sd7dsxhCp5dpThbXtvXEA6e52th17IVsNx8wPw3Jj25Eaclx5N7PXm3
	 Um4uxL7gVZFGw==
Message-ID: <sashiko-outbox-247679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: spi-nor: Ignore octal PP bits on < JESD216F
To: "Paul Cercueil" <paul.cercueil@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
Cc: =?utf-8?b?TnVubyBTw6E=?= <nuno.sa@analog.com>, linux-mtd@lists.infradead.org, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261203111545.55678-1-paul.cercueil@bootlin.com>
References: <20261203111545.55678-1-paul.cercueil@bootlin.com>
Date: Thu, 03 Dec 2026 11:42:38 +0000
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtdGQ6IHNwaS1ub3I6IHNw
aV9ub3JfcGFyc2VfNGJhaXQoKSBjbGVhcnMgUFBfOF84XzhfRFRSIG9uCiAgcHJlLUpFU0QyMTZG
Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBzcGlfbm9yX3BhcnNlXzRiYWl0KCkgY2hlY2tzIGJm
cHRfaGVhZGVyLT5taW5vcgogIGZvciBKRVNEMjE2RgotIFtMb3ddIG10ZDogc3BpLW5vcjogbWlz
c2luZyBGaXhlcyB0cmFpbGVyIGZvciA0QkFJVCBvY3RhbCBQUCBwYXJzaW5nCiAgY29tbWl0Ci0t
Cgpjb21taXQgNzRlNjkyZDEyMzg0ZWNhNzc2NjY3OWFmNmM3Zjc1OTJkNWU2MjMxNwpBdXRob3I6
IFBhdWwgQ2VyY3VlaWwgPHBhdWwuY2VyY3VlaWxAYm9vdGxpbi5jb20+Cgo+IG10ZDogc3BpLW5v
cjogSWdub3JlIG9jdGFsIFBQIGJpdHMgb24gPCBKRVNEMjE2Rgo+Cj4gT2N0YWwgcGFnZSBwcm9n
cmFtIHN1cHBvcnQgd2FzIGFkZGVkIGluIEpFU0QyMTZGLiBCZWZvcmUgdGhhdCwgdGhlIGJpdHMK
PiB3ZXJlIG1hcmtlZCBhcyByZXNlcnZlZC4gU29tZSBjaGlwcyBsaWtlIHRoZSBXaW5ib25kIFcy
NVEyNTZKVyBoYXZlIHNvbWUKPiBvZiB0aGVzZSBiaXRzIHNldCwgd2hpY2ggY2F1c2VkIG9jdGFs
IFBQIHN1cHBvcnQgdG8gYmUgaW5jb3JyZWN0bHkKPiBkZXRlY3RlZC4KPgo+IFNpZ25lZC1vZmYt
Ynk6IFBhdWwgQ2VyY3VlaWwgPHBhdWwuY2VyY3VlaWxAYm9vdGxpbi5jb20+CgpbU2V2ZXJpdHk6
IExvd10KVGhpcyBmaXhlcyBhIHJlZ3Jlc3Npb24gaW50cm9kdWNlZCB3aGVuIDRCQUlUIHN0YXJ0
ZWQgcGFyc2luZyB0aGUgMS0xLTgKYW5kIDEtOC04IHBhZ2UgcHJvZ3JhbSBiaXRzLiAgU2hvdWxk
IHRoaXMgaW5jbHVkZToKCiAgRml4ZXM6IDY4ZDcxMTVkNzdhOCAoIm10ZDogc3BpLW5vcjogc2Zk
cDogZ2V0IHRoZSAxLTEtOCBhbmQgMS04LTggcGFnZSBwcm9ncmFtcyBmcm9tIDRCQUlUIikKCj4g
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3Ivc2ZkcC5jIGIvZHJpdmVycy9tdGQvc3Bp
LW5vci9zZmRwLmMKPiBpbmRleCBlMDg1NGI4ZjFkNTUxLi5jM2U2YWY2Njg3M2E2IDEwMDY0NAo+
IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3Ivc2ZkcC5jCj4gKysrIGIvZHJpdmVycy9tdGQvc3Bp
LW5vci9zZmRwLmMKClsgLi4uIF0KCj4gQEAgLTExNjIsNiArMTE2NSwxMiBAQCBzdGF0aWMgaW50
IHNwaV9ub3JfcGFyc2VfNGJhaXQoc3RydWN0IHNwaV9ub3IgKm5vciwKPiAgCQkJcHBfaHdjYXBz
IHw9IHByb2dyYW0tPmh3Y2FwczsKPiAgCX0KPiAgCj4gKwkvKiBUaGUgb2N0YWwgcGFnZSBwcm9n
cmFtIGJpdHMgYXJlIHJlc2VydmVkIGJlZm9yZSBKRVNEMjE2Ri4gKi8KPiArCWlmIChiZnB0X2hl
YWRlci0+bWlub3IgPCBTRkRQX0pFU0QyMTZGX01JTk9SKSB7CgpbU2V2ZXJpdHk6IE1lZGl1bV0K
U2hvdWxkIHRoaXMgY2hlY2sgc3BpX25vcl9zZmRwX2dldF9oZWFkZXIobm9yKS0+bWlub3IgaW5z
dGVhZCBvZgpiZnB0X2hlYWRlci0+bWlub3I/Cgo0QkFJVCBpcyBhbiBpbmRlcGVuZGVudCBvcHRp
b25hbCBwYXJhbWV0ZXIgdGFibGUuICBPbiBhIEpFU0QyMTZGIGZsYXNoCnRoYXQgcmVwb3J0cyBh
IEpFU0QyMTZGIHRvcC1sZXZlbCBTRkRQIGhlYWRlciB3aGlsZSBrZWVwaW5nIGFuIGVhcmxpZXIK
QkZQVCByZXZpc2lvbiwgY2hlY2tpbmcgYmZwdF9oZWFkZXItPm1pbm9yIHdpbGwgZGlzY2FyZCB2
YWxpZCA0LWJ5dGUKMS0xLTggYW5kIDEtOC04IHBhZ2UgcHJvZ3JhbSBzdXBwb3J0LgoKbm9yLT5z
ZmRwIGlzIGFscmVhZHkgcG9wdWxhdGVkIGJlZm9yZSBvcHRpb25hbCB0YWJsZXMgYXJlIHBhcnNl
ZCwgc28Kc3BpX25vcl9wYXJzZV80YmFpdCgpIGNhbiBjaGVjayBzcGlfbm9yX3NmZHBfZ2V0X2hl
YWRlcihub3IpLT5taW5vciBsaWtlCmlzX3cyNXF4eHJ2KCkgYW5kIGlzX3cyNXF4eHB3KCkgaW4g
d2luYm9uZC5jIHdpdGhvdXQgdGFraW5nIGJmcHRfaGVhZGVyLgoKPiArCQlkaXNjYXJkX2h3Y2Fw
cyB8PSBTTk9SX0hXQ0FQU19QUF9PQ1RBTDsKPiArCQlwcF9od2NhcHMgJj0gflNOT1JfSFdDQVBT
X1BQX09DVEFMOwo+ICsJfQoKW1NldmVyaXR5OiBIaWdoXQpEb2VzIGFkZGluZyBTTk9SX0hXQ0FQ
U19QUF9PQ1RBTCB0byBkaXNjYXJkX2h3Y2FwcyBzdHJpcApTTk9SX0hXQ0FQU19QUF84XzhfOF9E
VFIgb24gcHJlLUpFU0QyMTZGIE9jdGFsIERUUiBmbGFzaGVzPwoKU05PUl9IV0NBUFNfUFBfT0NU
QUwgaW5jbHVkZXMgUFBfOF84XzggYW5kIFBQXzhfOF84X0RUUiBpbiBhZGRpdGlvbiB0bwpQUF8x
XzFfOCBhbmQgUFBfMV84XzgsIHdoZXJlYXMgNEJBSVQgb25seSBoYW5kbGVzIFBQXzFfMV84IGFu
ZCBQUF8xXzhfOAooYWxyZWFkeSBhZGRlZCB0byBkaXNjYXJkX2h3Y2FwcyBieSB0aGUgcHJvZ3Jh
bXNbXSBsb29wKS4KCklmIHhTUEkgUHJvZmlsZSAxLjAgcHJlY2VkZXMgNEJBSVQgaW4gU0ZEUCwg
c3BpX25vcl9wYXJzZV9wcm9maWxlMSgpCnNldHMgUkVBRF84XzhfOF9EVFIgYW5kIFBQXzhfOF84
X0RUUiwgYW5kIDRCQUlUIHRoZW4gY2xlYXJzIG9ubHkKUFBfOF84XzhfRFRSLiAgc3BpX25vcl9z
ZXRfb2N0YWxfZHRyKCkgdGhlbiBzZWVzIGEgcmVhZC93cml0ZSBwcm90b2NvbAptaXNtYXRjaCBh
bmQgc2tpcHMgZW50ZXJpbmcgOEQtOEQtOEQgbW9kZSB3aGlsZSByZWFkcyBzdGlsbCB1c2UgOEQt
OEQtOEQuCgpEcm9wcGluZyB0aGUgZGlzY2FyZF9od2NhcHMgYXNzaWdubWVudCBhbmQgY2xlYXJp
bmcgb25seQpTTk9SX0hXQ0FQU19QUF8xXzFfOCB8IFNOT1JfSFdDQVBTX1BQXzFfOF84IGZyb20g
cHBfaHdjYXBzIGF2b2lkcwpjbGVhcmluZyBQUF84XzhfOCBhbmQgUFBfOF84XzhfRFRSLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIwMzExMTU0NS41NTY3OC0xLXBhdWwuY2VyY3VlaWxAYm9vdGxpbi5jb20/cGFydD0xCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgg
TVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
