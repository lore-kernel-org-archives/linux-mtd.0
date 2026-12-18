Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EE2606A690
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C0IRtfGU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXehaOfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OU7QSeCG2zqFJftMwVYWVpiuXr9pGiTpd7Uw0jV7w8Q=; b=C0IRtfGU0jKGfHHeBz/ONjagmn
	82rW1leQwRQVkhXExSWHY5P6Wn/uDH5EWOZ8USbLEZ1m52gO3SoqmAHyxTEdpVhcSgDbAyMnaLSsb
	hMncwTIIojEUkw7h9wqVtQgkr4OFzL7El1BfBx0irOOjdhSZEW58yXoFvMQAyrSiUg0N+MpS6xZD+
	G1+NQxcopEjDxmeVA0I0dGXlMkEJHby7Z5qjaLS12Pq6b8uRjlueH1uboHWKAJVs0tlyY5bu8CeiA
	LI+y1Nu98/Pvv/n6f1Tvcuj5Eq1snY6Uzn8sPw60UPDFXnxUmgqjLTAHbdnlWjDObFASzRS7PQ0uW
	ilwavz5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV7c-000000021fZ-1guU;
	Fri, 18 Dec 2026 10:23:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV7b-000000021ez-1ER0
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:23:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF7EA43DF5;
	Fri, 18 Dec 2026 10:23:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74761F000DA;
	Fri, 18 Dec 2026 10:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589410;
	bh=uV8sVTFzUJqcN/ZDYRgkF5ENWUntYIM6hhbEC9dKRT8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SXehaOfbD7vZ5fZ6H6L70mRc0sLW5LQCnM7KhUgHa5ncOnzF8cZ4CoDizg7UGL5f0
	 1tsEvPYRtZCO+K/svFoO1X/cnHGZz4+R3ltb/eOKtiU1WI6s9TVlZTEpPQ9qT1H0+u
	 9tLwg8rFyhuDTKAA3vU0GKtSmXg/xwpy8oC8kHmbPdGSMoV690nyHZdF8cDeK5qBaX
	 EXtt2ubcsDZ3c1Uym/BAtyyWTsX0zbMU6OSrOyzXg/76E8BsYRIHHNQOkGS4ZmS7eF
	 +JTsr12+1yjHbps+mXoS1l6h9VLUEYSixds7fD2R59LzhExHt8MPshoRigVcDQdyuO
	 I4JRoRkGAQWPA==
Message-ID: <sashiko-outbox-277298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] mtd: spi-nor: erase by die only when the dice
 split the flash evenly
To: "Eric Yun Lin Chiang" <ericyunlinchiang@gmail.com>, pratyush@kernel.org, mwalle@kernel.org
Cc: richard@nod.at, linux-mtd@lists.infradead.org, miquel.raynal@bootlin.com, vigneshr@ti.com, tudor.ambarus@linaro.org, Takahiro.Kuwano@infineon.com
In-Reply-To: <20261218-b4-spinor-dice-v3-v3-2-4d2893a62235@gmail.com>
References: <20261218-b4-spinor-dice-v3-v3-0-4d2893a62235@gmail.com>
 <20261218-b4-spinor-dice-v3-v3-2-4d2893a62235@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:23:28 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGktbm9yOiBkZWJ1
Z2ZzIHByaW50cyBkaXNhYmxlZCBkaWVfZXJhc2Ugb3Bjb2RlCi0tCgpjb21taXQgYTY0ZTYyNTU5
YWEzOWJhNDIzNDJlNjYzZmNkM2YzMWY0MDhlZTQ1ZQpBdXRob3I6IEVyaWMgWXVuIExpbiBDaGlh
bmcgPGVyaWN5dW5saW5jaGlhbmdAZ21haWwuY29tPgoKbXRkOiBzcGktbm9yOiBlcmFzZSBieSBk
aWUgb25seSB3aGVuIHRoZSBkaWNlIHNwbGl0IHRoZSBmbGFzaCBldmVubHkKClRoaXMgY29tbWl0
IGNoZWNrcyBpbiBzcGlfbm9yX2xhdGVfaW5pdF9wYXJhbXMoKSB0aGF0IG5fZGljZSBkaXZpZGVz
IHRoZQpmbGFzaCBzaXplIGludG8gZXF1YWwgcG93ZXItb2YtdHdvIGRpY2UsIGFuZCBzZXRzIFNO
T1JfRl9OT19ESUVfRVJBU0UgdG8KZGlzYWJsZSBkaWUgYW5kIGNoaXAgZXJhc2VzIGluIHNwaV9u
b3JfZXJhc2UoKSB3aGVuIGl0IGRvZXMgbm90LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQv
c3BpLW5vci9kZWJ1Z2ZzLmMgYi9kcml2ZXJzL210ZC9zcGktbm9yL2RlYnVnZnMuYwo+IGluZGV4
IGY5ZWM1Njk3YWFiMDcuLjI1YmQxNTg4MWIyM2EgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQv
c3BpLW5vci9kZWJ1Z2ZzLmMKPiArKysgYi9kcml2ZXJzL210ZC9zcGktbm9yL2RlYnVnZnMuYwo+
IEBAIC0xNCw2ICsxNCw3IEBACj4gICNkZWZpbmUgU05PUl9GX05BTUUobmFtZSkgW2lsb2cyKFNO
T1JfRl8jI25hbWUpXSA9ICNuYW1lCj4gIHN0YXRpYyBjb25zdCBjaGFyICpjb25zdCBzbm9yX2Zf
bmFtZXNbXSA9IHsKPiAgCVNOT1JfRl9OQU1FKEhBU19TUl9UQiksCj4gKwlTTk9SX0ZfTkFNRShO
T19ESUVfRVJBU0UpLAo+ICAJU05PUl9GX05BTUUoQlJPS0VOX1JFU0VUKSwKPiAgCVNOT1JfRl9O
QU1FKDRCX09QQ09ERVMpLAo+ICAJU05PUl9GX05BTUUoSEFTXzRCQUlUKSwKCltTZXZlcml0eTog
TG93XQpTaG91bGQgc3BpX25vcl9wYXJhbXNfc2hvdygpIHNraXAgcHJpbnRpbmcgcGFyYW1zLT5v
cGNvZGVzLmRpZV9lcmFzZSB3aGVuClNOT1JfRl9OT19ESUVfRVJBU0UgaXMgc2V0PwoKc3BpX25v
cl9sYXRlX2luaXRfcGFyYW1zKCkgc3RpbGwgcG9wdWxhdGVzIHBhcmFtcy0+b3Bjb2Rlcy5kaWVf
ZXJhc2UgYmVmb3JlCnNldHRpbmcgU05PUl9GX05PX0RJRV9FUkFTRSwgYW5kIHNwaV9ub3JfcGFy
YW1zX3Nob3coKSBwcmludHMgaXQKdW5jb25kaXRpb25hbGx5IHVuZGVyIGVyYXNlIGNvbW1hbmRz
LiAgVGhhdCBsZWF2ZXMgZGVidWdmcyBsaXN0aW5nCk5PX0RJRV9FUkFTRSBpbiBmbGFncyB3aGls
ZSBzdGlsbCByZXBvcnRpbmcgdGhlIGRpc2FibGVkIG9wY29kZS4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtYjQtc3Bpbm9y
LWRpY2UtdjMtdjMtMC00ZDI4OTNhNjIyMzVAZ21haWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNj
dXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LW10ZC8K
