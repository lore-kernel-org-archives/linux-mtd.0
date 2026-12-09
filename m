Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C94606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qkx2s5Wm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlyYKTmQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/5Ozrwaa1VsEQtlQDwyFeicV+Id4DaRyW69G/Ny9m6k=; b=qkx2s5Wm2OYWdrrQnFl5IUDKs4
	gFgZttW37b0iGoQ4Cvn1ZZhRIdbXv5SEqZWcBoSNP0611MvyjocK0vcfyKSQZMdwo2rNQJrLZCJZs
	pWZb7f/I4lHLkCqaiyV2s6dM24MCe385/XGBhlEOfRmNxpLYzl7htFzjZbYogTcGEAlyW3lEH6oJL
	MVTdT9HQjOKvdMsFB+yKMEXYDY5ryHTCCDK4yW9YpX+qaKcDyvVBCQiEtg1iUczDeC4hqQXndSyQs
	zVjok8UppTf71Ks/NKGT439oE19flPzIBNFx8c6CN0+mDTw3/VNcU0o0G+0ZkPqgUnUK/OWRXJ3EH
	avL3ZLuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyE-0000000BNc7-0HAg;
	Wed, 09 Dec 2026 09:28:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyC-0000000BNbH-0HaV
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:28:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 45CB1601B7;
	Wed,  9 Dec 2026 09:28:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDEF1F00936;
	Wed,  9 Dec 2026 09:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808495;
	bh=715rI9ZaCmXcOTmVmiqX0nYlslBzomqH32BUHmyuGhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JlyYKTmQGLBXYRJnHAsiF1DmOD2/fbGRjLsgWItqh96fbeNomeN56f4hn+6l+QdgA
	 aEigScrKyHXWUKSgGazhh/nfYCjc0WV7gD9BE/HIrtmHJDHj7l1b6R7Ln0hEMf05wf
	 I7GW4hrUfrkvXBCMydUupHUxYbUIws438GM+t4+5g7M8gY8EvbCkg36D+Fzgs6bVWZ
	 +nArklgGnBHzhFEEqA+X3c9xrCZiexHDt5JVEajlixlGfftiAqofrgtdrjHumX/7rk
	 /2617+/dniYFlwNXGAlMS+FDbozUl2w7g/efdTk4/75C7E49hK2qHCv6SMEmdntMuL
	 4OlIoerRYcGrQ==
Message-ID: <sashiko-outbox-258394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/9] mtd: spi-nor: gigadevice: Add support for
 gd25lb512mf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkT4isSJQnNHB7D@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkT4isSJQnNHB7D@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:28:14 +0000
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
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogc3BpLW5vcjog
Z2lnYWRldmljZTogZ2QyNWxiNTEybWYgU1dQIGxlYXZlcyBTUjEgQlA0IGJpdAogIHVubWFuYWdl
ZAotIFtNZWRpdW1dIG10ZDogc3BpLW5vcjogZ2lnYWRldmljZTogZ2QyNWxiNTEybWYgU1dQIGln
bm9yZXMgQ01QIGFuZAogIGNsb2JiZXJzIFNSMgotIFtMb3ddIG10ZDogc3BpLW5vcjogZ2lnYWRl
dmljZTogZ2QyNWxiNTEybWYgZW50cnkgbWlzcGxhY2VkIG91dCBvZgogIEpFREVDIElEIG9yZGVy
Ci0tCgpjb21taXQgYTdiZWYwZDUwMWNmYTE0ODY4ZWVhMjVjMzkxOTcxZDk1NWQ2NmMwNgpBdXRo
b3I6IFRlbmcgV3UgPGdpZ2FkZXZpY2UyMDI1QGdtYWlsLmNvbT4KCm10ZDogc3BpLW5vcjogZ2ln
YWRldmljZTogQWRkIHN1cHBvcnQgZm9yIGdkMjVsYjUxMm1mCgpUaGlzIGNvbW1pdCBhZGRzIGEg
Zmxhc2hfaW5mbyBlbnRyeSBmb3IgdGhlIEdpZ2FEZXZpY2UgR0QyNUxCNTEyTUYgU1BJCk5PUiBm
bGFzaCB0byBlbmFibGUgc29mdHdhcmUgd3JpdGUgcHJvdGVjdGlvbiB3aXRoIFNQSV9OT1JfSEFT
X0xPQ0sgYW5kClNQSV9OT1JfNEJJVF9CUCB3aGlsZSByZWx5aW5nIG9uIFNGRFAgZm9yIHRoZSBy
ZW1haW5pbmcgcGFyYW1ldGVycy4KCkxpbms6IGh0dHBzOi8vZ2l0aHViLmNvbS9XVC04ODYvREFU
QVNIRUVUCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYyBi
L2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gaW5kZXggODU2M2I3YTJjMmUzOC4u
OTYyNjk5NzcxM2QwMSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZp
Y2UuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gQEAgLTQyLDYg
KzQyLDE0IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZmxhc2hfaW5mbyBnaWdhZGV2aWNlX25vcl9w
YXJ0c1tdID0gewo+ICAJCS5zaXplID0gU1pfMk0sCj4gIAkJLmZsYWdzID0gU1BJX05PUl9IQVNf
TE9DSyB8IFNQSV9OT1JfSEFTX1RCLAo+ICAJCS5ub19zZmRwX2ZsYWdzID0gU0VDVF80SyB8IFNQ
SV9OT1JfRFVBTF9SRUFEIHwgU1BJX05PUl9RVUFEX1JFQUQsCj4gKwl9LCB7Cj4gKwkJLyoKPiAr
CQkgKiBHRDI1TEI1MTJNRiAvIEdENTVMQjAxR0YgLyBHRDU1TEIwMkdGIC8gR0Q1NUxGMDFHRiAo
MS44Vik6Cj4gKwkJICogc2FtZSBTUjEgbGF5b3V0IGFzIHRoZSAzLjNWIHBhcnRzIGFib3ZlIChC
UDAtQlA0IGF0IFMyLVM2LAo+ICsJCSAqIG5vIFRCKSwgd2l0aCB0aGUgQ01QIGJpdCBpbiBTUjIg
KFMxNCkgaW5zdGVhZCBvZiBTUjMuCj4gKwkJICovCj4gKwkJLmlkID0gU05PUl9JRCgweGM4LCAw
eDYwLCAweDFhKSwgLyogZ2QyNWxiNTEybWYgKi8KPiArCQkuZmxhZ3MgPSBTUElfTk9SX0hBU19M
T0NLIHwgU1BJX05PUl80QklUX0JQLAo+ICAJfSwgewo+ICAJCS5pZCA9IFNOT1JfSUQoMHhjOCwg
MHg0MCwgMHgxNiksCj4gIAkJLm5hbWUgPSAiZ2QyNXEzMiIsCgpbU2V2ZXJpdHk6IExvd10KU2hv
dWxkIHRoaXMgZW50cnkgZ28gYWZ0ZXIgZ2QyNWxxMTI4ZCAoMHhjOCwgMHg2MCwgMHgxOCkgdG8g
cHJlc2VydmUgdGhlCmFzY2VuZGluZyBKRURFQyBJRCBvcmRlciBpbiBnaWdhZGV2aWNlX25vcl9w
YXJ0c1tdPwoKUmlnaHQgbm93IGl0IGlzIGluc2VydGVkIGJldHdlZW4gZ2QyNXExNiAoMHhjOCwg
MHg0MCwgMHgxNSkgYW5kIGdkMjVxMzIKKDB4YzgsIDB4NDAsIDB4MTYpLCB3aGljaCBhbHNvIG1h
a2VzIHRoZSBjb21tZW50IHJlZmVycmluZyB0byAidGhlIDMuM1YKcGFydHMgYWJvdmUiIGluYWNj
dXJhdGUgc2luY2UgZ2QyNWI1MTJtZiB0aHJvdWdoIGdkNTVmMDFnZiBhcmUgbG9jYXRlZApiZWxv
dy4KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gbGVhdmluZyBTUjEgYml0IDYgKFM2L0JQNCkgdW5t
YW5hZ2VkIGJyZWFrIHNvZnR3YXJlIHdyaXRlIHByb3RlY3Rpb24Kd2hlbiBCUDQgaXMgYWxyZWFk
eSBzZXQgaW4gbm9uLXZvbGF0aWxlIFNSMT8KCldpdGggU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9O
T1JfNEJJVF9CUCBhbmQgbm8gVEIgZmxhZywKc3BpX25vcl9nZXRfc3JfYnBfbWFzaygpIHJldHVy
bnMgMHgzYyBhbmQgc3BpX25vcl9nZXRfc3JfdGJfbWFzaygpCnJldHVybnMgMCwgc28gYml0IDYg
aXMgb3V0c2lkZSBib3RoIG1hc2tzLiAgSWYgZmlybXdhcmUgb3IgYW4gZXh0ZXJuYWwKcHJvZ3Jh
bW1lciBoYXMgc2V0IEJQND0xLCBzcGlfbm9yX2dldF9sb2NrZWRfcmFuZ2Vfc3IoKSBtYXNrcyBp
dCBvZmYgYW5kCm1pc3JlcG9ydHMgdGhlIHByb3RlY3RlZCByYW5nZS4KCldoZW4gQlA0PTEgYW5k
IEJQMy4uMCBhcmUgemVybywgc3BpX25vcl9pc191bmxvY2tlZF9zcigpIHJlcG9ydHMgdGhlCmNo
aXAgdW5sb2NrZWQgYW5kIHNwaV9ub3Jfc3JfdW5sb2NrKCkgcmV0dXJucyAwIHdpdGhvdXQgd3Jp
dGluZyBTUjEsIHNvCnNwaV9ub3JfdHJ5X3VubG9ja19hbGwoKSBhbmQgZmxhc2hfbG9jayAtdSBm
YWlsIHRvIHVubG9jayB0aGUgZGV2aWNlLgoKRXZlbiB3aGVuIEJQMy4uMCBhcmUgbm9uLXplcm8s
IHNwaV9ub3JfYnVpbGRfc3IoKSBwcmVzZXJ2ZXMgYml0IDYgdmlhCm9sZF9zclswXSAmIH5icF9t
YXNrICYgfnRiX21hc2ssIGxlYXZpbmcgQlA0PTEgc2V0IGFjcm9zcyB1bmxvY2tzIGFuZApjYXVz
aW5nIGxhdGVyIHNwaV9ub3Jfc3JfbG9jaygpIGNhbGxzIHRvIHByb3RlY3QgdGhlIHdyb25nIHJl
Z2lvbi4KCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGVuYWJsaW5nIGxvY2tpbmcgd2l0aG91dCBy
ZXN0b3JpbmcgcGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyIG9yCnNldHRpbmcgU1BJX05PUl9IQVNf
Q01QIGNhdXNlIFNXUCB0byBpZ25vcmUgQ01QIChTMTQpIGFuZCBjbG9iYmVyIFNSMiBvbgpXUlNS
IHdyaXRlcz8KClRoaXMgcGFydCdzIFNGRFAgYWR2ZXJ0aXNlcyBRRVIgMDAxYiwgc28gc3BpX25v
cl9wYXJzZV9iZnB0KCkgY2xlYXJzCnJlYWRfc3IyIGFuZCB3cml0ZV9zcjEgd2hpbGUga2VlcGlu
ZyAxNi1iaXQgd3JpdGVfc3IxX2FuZF9zcjIgKDB4MDEpLgpXaXRob3V0IGEgZml4dXAgcmVzdG9y
aW5nIHJlYWRfc3IyLCBzcGlfbm9yX3JlYWRfc3IyX2NhcmVmdWwoKSBuZXZlcgpyZWFkcyBTUjIg
YW5kIHN5bnRoZXNpemVzIHNyWzFdIGFzIDB4MDIgKHF1YWQpIG9yIDB4MDAgKDEtYml0LzItYml0
KS4KCkluIDEtYml0LzItYml0IG1vZGVzLCBhIHByZS1leGlzdGluZyBDTVA9MSB3aXRoIEJQPTAg
KGZ1bGwgY2hpcApwcm90ZWN0ZWQpIGlzIGlnbm9yZWQsIHNvIHNwaV9ub3Jfc3JfdW5sb2NrKCkg
cmV0dXJucyAwIHdpdGhvdXQKdW5sb2NraW5nIHRoZSBmbGFzaC4KCldoZW5ldmVyIGEgbG9jayBv
ciB1bmxvY2sgZG9lcyBpc3N1ZSAxNi1iaXQgV1JTUiB2aWEKc3BpX25vcl93cml0ZV9zcjFfYW5k
X3NyMigpLCBpdCBibGluZGx5IG92ZXJ3cml0ZXMgbm9uLVFFIHdyaXRhYmxlIFNSMgpiaXRzIChD
TVAsIFNSUDEsIGFuZCBRRSBpbiBub24tcXVhZCBtb2RlKSB3aXRoIHRoYXQgc3ludGhlc2l6ZWQg
Ynl0ZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0
Y2hzZXQvNjM3N2IwMmM2OThlNDJlOWIxZmZjYjkyZDRkNGIzNjdAZ21haWwuY29tP3BhcnQ9NgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
