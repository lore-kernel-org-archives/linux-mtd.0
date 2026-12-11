Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06870606A325
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GAxe09r9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjJjvRoP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8iKKJ8jEkv0Y891M0bESNPtnwQ5dpOxR2fyc1K/SMN0=; b=GAxe09r90KzCMj8PDRQTbsfk3U
	x3ByhLuNFoYOYErOgMrHrvSwncaGppaaj+DozzeG+ULUm9dLGLektgFJ5hN/MS1VNoTBIqixYsh6L
	QCH49DNQQFWjZ+tDaN0MWqK1fv2AyQAWf5iTFkAqcbK19kDskprvS/J+kdEWMbkdwvYadtdblXqzw
	XzLT56DQELDCPiSetR/y0ShehVTRLixuCmHoRBQ9ftYiYHIddmSDOhKqQlp2hoZgXJ8ce1B+V+1KJ
	p2ROQlWy0hOXTMEVB4TVgsO6tHjvEN36sCm6C25pnROyUbCrkKUmFWxPHB7JZSSncQLreHGJDRjXz
	aQTgJ+XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzW7-00000000eo5-1ymZ;
	Fri, 11 Dec 2026 12:14:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzW5-00000000eny-2xpo
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:14:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C54B45966;
	Fri, 11 Dec 2026 12:14:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7541F0092B;
	Fri, 11 Dec 2026 12:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991264;
	bh=LCReePmirj8eYW/Der6KLqynG9byabJy9uk39RHkvsM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CjJjvRoPnz4CdpEqcNK7tZt4GwMLXYPwGQlz1EVPQyXSvayZxlYTORFisd7gBEeqp
	 qoreNLQC5q7NBlrEpdu07i6aPkdQDSCRlwayk06Lq2cGSoEPGd1pwK6LfEjVIzK2uZ
	 r6uGW3hmoP3hnmBPbhMO3CSghzh6Lqxlh6pNQqlDr1gAt8uu/hEZG5nGRynFeMv5CG
	 kERN8/fYkaT0gK0KV8u6x6dOzx9IBNZrtDS4wUSo4AGnkP1aTuOWV0aGUk4cwZXlS5
	 Z2qpi1ISFqF1Z22BKmLwVCwJWbNcxZ50D8WGhlWou7sjs3u35GFGSh/Z1X6A9BBZaY
	 GxES7rCCfcIEw==
Message-ID: <sashiko-outbox-263354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Steam Lin" <STLin2@winbond.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261211-winbond-upstreaming-spi-nor-w25h-v1-5-73aedf953359@bootlin.com>
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
 <20261211-winbond-upstreaming-spi-nor-w25h-v1-5-73aedf953359@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:14:24 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBzcGktbm9yOiB3
aW5ib25kOiBtaXNzaW5nIHcyNXExMjhfZml4dXBzIGZvciB1bnRlc3RlZAogIFcyNUgxMlJWLU0K
LS0KCmNvbW1pdCAyZTM2NzE0NmRlOTRmNzg1NTI5YmUzOTFlMDg0NjQ1ZjgwMzA0OGFjCkF1dGhv
cjogTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4KCm10ZDogc3BpLW5v
cjogd2luYm9uZDogQWRkIHN1cHBvcnQgZm9yIFcyNUgxMlJWLU0KClRoaXMgY29tbWl0IGFkZHMg
YSBmbGFzaF9pbmZvIGVudHJ5IGZvciB0aGUgV2luYm9uZCBXMjVIMTJSVi1NIChKRURFQyBJRAow
eGVmIDB4OTAgMHgxOCkgdG8gd2luYm9uZF9ub3JfcGFydHNbXSwgcmVseWluZyBvbiBTRkRQIGZv
ciBpdHMgZ2VvbWV0cnkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJv
bmQuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4gaW5kZXggMzI0YTFmOWFhMjM4
ZS4uNmMyMTc2NTNhODA2NCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJv
bmQuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4gQEAgLTU1Miw2ICs1
NTIsMTAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZvIHdpbmJvbmRfbm9yX3BhcnRz
W10gPSB7Cj4gIAkJLyogVzI1SDY0UlYtTSAqLwo+ICAJCS5pZCA9IFNOT1JfSUQoMHhlZiwgMHg5
MCwgMHgxNyksCj4gIAkJLmZsYWdzID0gU1BJX05PUl9RVUFEX1BQIHwgU1BJX05PUl9IQVNfTE9D
SyB8IFNQSV9OT1JfSEFTX1RCIHwgU1BJX05PUl9IQVNfQ01QLAo+ICsJfSwgewo+ICsJCS8qIFcy
NUgxMlJWLU0gKi8KPiArCQkuaWQgPSBTTk9SX0lEKDB4ZWYsIDB4OTAsIDB4MTgpLAo+ICsJCS5m
bGFncyA9IFNQSV9OT1JfUVVBRF9QUCB8IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SX0hBU19U
QiB8IFNQSV9OT1JfSEFTX0NNUCwKPiAgCX0sIHsKPiAgCQkvKgo+ICAJCSAqIENhdGNoIGFsbCBl
bnRyeSB0byBtYWtlIHN1cmUgYWxsIGNoaXBzIHNvbGVseSByZWx5aW5nCgpbU2V2ZXJpdHk6IE1l
ZGl1bV0KRG9lcyBXMjVIMTJSVi1NIGFsc28gbmVlZCB3MjVxMTI4X2ZpeHVwcyBpbiB3aW5ib25k
X2ZpeHVwc1tdPwoKVzI1UTEyUlYtUS9OIGluIGY4NDM5N2E3NjljOSAoIm10ZDogc3BpLW5vcjog
d2luYm9uZDogQWRkIHN1cHBvcnQgZm9yClcyNVExMlJWLVEvTiIpIGFuZCBXMjVRMTJSVi1NIGlu
IDExNDg0ZWI1NDU4ZiAoIm10ZDogc3BpLW5vcjogd2luYm9uZDoKQWRkIHN1cHBvcnQgZm9yIFcy
NVExMlJWLU0iKSBib3RoIG1pc3JlcG9ydCB0aGVpciBkZW5zaXR5IGluIEJGUFQgYW5kCnJlbHkg
b24gdzI1cTEyOF9maXh1cHMgdG8gZm9yY2UgdGhlIHNpemUgYW5kIGVyYXNlIHJlZ2lvbiB0byBT
Wl8xNk0uCgpXMjVIMTJSVi1RIGZyb20gY29tbWl0ICJtdGQ6IHNwaS1ub3I6IHdpbmJvbmQ6IEFk
ZCBzdXBwb3J0IGZvcgpXMjVIMTJSVi1RIiBzaGFyZXMgSUQgMHhlZiAweDQwIDB4MTggYW5kIHJ1
bnMgdzI1cTEyOF9wb3N0X2JmcHRfZml4dXBzKCkKYXV0b21hdGljYWxseSB2aWEgd2luYm9uZF9y
dl9tYXRjaCgpLiAgVzI1SDEyUlYtTSB1c2VzIElEIDB4ZWYgMHg5MCAweDE4CmFuZCBvbWl0cyAu
c2l6ZSwgc28gaXQgb25seSBtYXRjaGVzIHRoZSBTTk9SX0lEKDB4ZWYsIDB4OTApIEVDQyBmaXh1
cC4KCkJlY2F1c2Ugbm8gcGFydCB3YXMgYXZhaWxhYmxlIHRvIHZlcmlmeSBTRkRQLCBwcm9iaW5n
IFcyNUgxMlJWLU0gd2lsbApyZXBvcnQgdGhlIHdyb25nIGNhcGFjaXR5IGFuZCBlcmFzZSByZWdp
b24gc2l6ZSBpZiBpdCBzaGFyZXMgdGhlIDEyOCBNYml0ClJWIEJGUFQgYnVnLiAgV2lyaW5nIFNO
T1JfSUQoMHhlZiwgMHg5MCwgMHgxOCkgdG8gdzI1cTEyOF9maXh1cHMgd291bGQKZ3VhcmQgYWdh
aW5zdCB0aGF0IHdoaWxlIHN0YXlpbmcgYSBuby1vcCBpZiBCRlBUIGFscmVhZHkgZW5jb2RlcyAx
NiBNaUIuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjExLXdpbmJvbmQtdXBzdHJlYW1pbmctc3BpLW5vci13MjVoLXYxLTAtNzNh
ZWRmOTUzMzU5QGJvb3RsaW4uY29tP3BhcnQ9NQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
