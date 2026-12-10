Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22542606A68B
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ueo+FJgO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oe2li1bD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QwpkQyrEtNYKiWlQvKheiICwnkmZ9xvbOZSpas8fTWw=; b=ueo+FJgOAb/FvZYiirwMLFYXND
	VsIHNlnSDBau05Mpw7o87qYtwXh+Hz2awwuUZNurM9h1emM9j7WQox4XL5Gop4ieSO969T+qlAzC9
	V7AIdqKlh8bXe1D7UekLQxYzHDa1xbDAYKBTGvX42tDS9nTjbQslgWcbvOMLGa0UPBlc6CoGyy0K9
	qPGU02vjSpaU/Ync8fvOMZ4CpVsQFcNuc9CBbqR+9cqHu3jpmd1SfAQKjSxi2/ys6/PWhypR+tPP0
	V4Arw1vFn6fnld1OmaMtD/gJPWTQoIHhy6jtXFzatFb8Jvg8ENhgQYcRfNsIIeUs/MGw2UlRi8r/Y
	7ztlofQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbWg-0000000EaRe-1Wco;
	Thu, 10 Dec 2026 10:37:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbWf-0000000EaRO-0Adr
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:37:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F2F37612A2;
	Thu, 10 Dec 2026 10:37:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151C51F0092B;
	Thu, 10 Dec 2026 10:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899043;
	bh=ikd5XHuGqhnNeBcUpXAK/80MnYiNGQiT8ByjYIOsDP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oe2li1bDU841NKkoShIP78dhVjdNjGlKv5G6UMR/nC4h09BpQ8RDPx8DU66u22dSU
	 Gz24jXI0bm5H+TGI/9dan2l4wocEnMeqZ4IzLxNewdCIQWkBwyCUMg8wHL2AqjUY6p
	 iKi0iPMUGrPSAQ6Qc36aY96Kt6JGsa6yQEiUvV5W3AdbYYwrTCutrEkyCx3JtPeCFX
	 7PhYb0rv4/VWaD5/41tAJj0NQjCyqPuR3OCwlxsZGl//92cWQBsHrsln9JEWVFeW4z
	 1gvIYVfP3LGrTvuMm/7o93aCP59cWcPgiabz61uD1pri8i5aYq/Eu9FzoLhqZ4Kcuh
	 b/g0OpvTvge5g==
Message-ID: <sashiko-outbox-260820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
To: "Paul Cercueil" <paul.cercueil@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>
Cc: =?utf-8?b?TnVubyBTw6E=?= <nuno.sa@analog.com>, linux-mtd@lists.infradead.org, "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>, gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, "Cheng
 Ming Lin" <linchengming884@gmail.com>
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com>
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:37:22 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiBz
cGlfbm9yX3BhcnNlXzRiYWl0KCkgZGlzYWJsZXMgb2N0YWwgUFAgb24KICBKRVNEMjE2Qy9EIGZs
YXNoZXMKLS0KCmNvbW1pdCA4MzcwZWM2YjM0YWZjY2RmZjkxZGMyMjcyMGYwYTE5ODFlNDE5Y2Y4
CkF1dGhvcjogUGF1bCBDZXJjdWVpbCA8cGF1bC5jZXJjdWVpbEBib290bGluLmNvbT4KCm10ZDog
c3BpLW5vcjogSWdub3JlIG9jdGFsIFBQIGJpdHMgb24gPCBKRVNEMjE2QwoKVGhpcyBjb21taXQg
YWRkcyBTRkRQX0pFU0QyMTZDX01JTk9SIGFuZCBza2lwcyB0aGUgMS0xLTggYW5kIDEtOC04IG9j
dGFsIHBhZ2UKcHJvZ3JhbSBiaXRzIGluIHNwaV9ub3JfcGFyc2VfNGJhaXQoKSB3aGVuIHRoZSB0
b3AtbGV2ZWwgU0ZEUCBoZWFkZXIgbWlub3IKcmV2aXNpb24gaXMgbGVzcyB0aGFuIFNGRFBfSkVT
RDIxNkNfTUlOT1IuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuYyBi
L2RyaXZlcnMvbXRkL3NwaS1ub3Ivc2ZkcC5jCj4gaW5kZXggZTA4NTRiOGYxZDU1MS4uYzI2YjIw
NDA1YTUwZCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuYwo+ICsrKyBi
L2RyaXZlcnMvbXRkL3NwaS1ub3Ivc2ZkcC5jCj4gQEAgLTExMDMsNiArMTEwMyw3IEBAIHN0YXRp
YyBpbnQgc3BpX25vcl9wYXJzZV80YmFpdChzdHJ1Y3Qgc3BpX25vciAqbm9yLAo+ICAJc3RydWN0
IHNwaV9ub3JfcHBfY29tbWFuZCAqcGFyYW1zX3BwID0gcGFyYW1zLT5wYWdlX3Byb2dyYW1zOwo+
ICAJc3RydWN0IHNwaV9ub3JfZXJhc2VfbWFwICptYXAgPSAmcGFyYW1zLT5lcmFzZV9tYXA7Cj4g
IAlzdHJ1Y3Qgc3BpX25vcl9lcmFzZV90eXBlICplcmFzZV90eXBlID0gbWFwLT5lcmFzZV90eXBl
Owo+ICsJc3RydWN0IHNmZHBfaGVhZGVyICpzZmRwX2hlYWRlciA9IHNwaV9ub3Jfc2ZkcF9nZXRf
aGVhZGVyKG5vcik7Cj4gIAl1MzIgKmR3b3JkczsKPiAgCXNpemVfdCBsZW47Cj4gIAl1MzIgYWRk
ciwgZGlzY2FyZF9od2NhcHMsIHJlYWRfaHdjYXBzLCBwcF9od2NhcHMsIGVyYXNlX21hc2s7Cj4g
QEAgLTExNTYsNyArMTE1NywxNCBAQCBzdGF0aWMgaW50IHNwaV9ub3JfcGFyc2VfNGJhaXQoc3Ry
dWN0IHNwaV9ub3IgKm5vciwKPiAgCQkgKiBTRkRQIHRhYmxlIHRoYXQgaW5kaWNhdGVzIHN1cHBv
cnQgZm9yIFBhZ2UgUHJvZ3JhbSBDb21tYW5kcy4KPiAgCQkgKiBCeXBhc3MgdGhlIHBhcmFtcy0+
aHdjYXBzLm1hc2sgYW5kIGNvbnNpZGVyIDRCQUlUIHRoZSBiaWdnZXN0Cj4gIAkJICogYXV0aG9y
aXR5IGZvciBzcGVjaWZ5aW5nIFBhZ2UgUHJvZ3JhbSBzdXBwb3J0Lgo+ICsJCSAqCj4gKwkJICog
VGhlIG9jdGFsIHBhZ2UgcHJvZ3JhbSBiaXRzIGFyZSByZXNlcnZlZCBiZWZvcmUgSkVTRDIxNkMs
Cj4gKwkJICogc28gc2tpcCB0aGVtIGVudGlyZWx5Lgo+ICAJCSAqLwo+ICsJCWlmICgocHJvZ3Jh
bS0+aHdjYXBzICYgKFNOT1JfSFdDQVBTX1BQXzFfMV84IHwgU05PUl9IV0NBUFNfUFBfMV84Xzgp
KSAmJgo+ICsJCSAgICBzZmRwX2hlYWRlci0+bWlub3IgPCBTRkRQX0pFU0QyMTZDX01JTk9SKQo+
ICsJCQljb250aW51ZTsKPiArCj4gIAkJZGlzY2FyZF9od2NhcHMgfD0gcHJvZ3JhbS0+aHdjYXBz
Owo+ICAJCWlmIChkd29yZHNbU0ZEUF9EV09SRCgxKV0gJiBwcm9ncmFtLT5zdXBwb3J0ZWRfYml0
KQo+ICAJCQlwcF9od2NhcHMgfD0gcHJvZ3JhbS0+aHdjYXBzOwoKW1NldmVyaXR5OiBNZWRpdW1d
CkRvZXMgY2hlY2tpbmcgc2ZkcF9oZWFkZXItPm1pbm9yIDwgU0ZEUF9KRVNEMjE2Q19NSU5PUiBz
aWxlbnRseSBkcm9wIG9jdGFsCnBhZ2UgcHJvZ3JhbSBzdXBwb3J0IG9uIEpFU0QyMTZDIGFuZCBK
RVNEMjE2RCBmbGFzaGVzPwoKVW5kZXIgSkVTRDIxNiwgdGhlIHRvcC1sZXZlbCBTRkRQIGhlYWRl
ciBtaW5vciByZXZpc2lvbiBzdGF5ZWQgYXQgMHgwNgp0aHJvdWdoIEpFU0QyMTZDIGFuZCBKRVNE
MjE2RCBiZWNhdXNlIHRoZSB0b3AtbGV2ZWwgaGVhZGVyIGZvcm1hdCBkaWQgbm90CmNoYW5nZS4g
IE9ubHkgdGhlIEJGUFQgcGFyYW1ldGVyIGhlYWRlciBtaW5vciByZXZpc2lvbiB3YXMgYnVtcGVk
IHRvIDB4MDcKKHdpdGggaXRzIGxlbmd0aCBleHRlbmRlZCBmcm9tIDE2IHRvIDIwIERXT1JEcyku
CgpTcGVjLWNvbXBsaWFudCBKRVNEMjE2Qy9EIG9jdGFsIGZsYXNoZXMgc3VjaCBhcyB0aGUgSVNT
SSBJUzI1V1gwMUcgcmVwb3J0CnNmZHBfaGVhZGVyLT5taW5vciA9PSAweDA2LCBzbyA2IDwgNyBl
dmFsdWF0ZXMgdHJ1ZSBhbmQgc2tpcHMgdGhlIDEtMS04IGFuZAoxLTgtOCBwYWdlIHByb2dyYW0g
Yml0cywgcmVncmVzc2luZyBjb21taXQgNjhkNzExNWQ3N2E4ICgibXRkOiBzcGktbm9yOiBzZmRw
OgpnZXQgdGhlIDEtMS04IGFuZCAxLTgtOCBwYWdlIHByb2dyYW1zIGZyb20gNEJBSVQiKS4KCkdh
dGluZyBvbiB0aGUgc2VsZWN0ZWQgYmZwdF9oZWFkZXIgZnJvbSBzcGlfbm9yX3BhcnNlX3NmZHAo
KSBpbnN0ZWFkICh2aWEKYmZwdF9oZWFkZXItPm1pbm9yIDwgU0ZEUF9KRVNEMjE2Q19NSU5PUiBv
ciBiZnB0X2hlYWRlci0+bGVuZ3RoIDw9CkJGUFRfRFdPUkRfTUFYX0pFU0QyMTZCLCBhcyBzcGlf
bm9yX3BhcnNlX2JmcHQoKSBkb2VzKSB3b3VsZCBoYW5kbGUKSkVTRDIxNkMvRCBkZXZpY2VzLgoK
LS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8y
MDI2MTIxMDEwMjI1MC41MzUxMC0xLXBhdWwuY2VyY3VlaWxAYm9vdGxpbi5jb20/cGFydD0xCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
