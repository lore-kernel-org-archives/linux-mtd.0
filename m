Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA533606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TROd8271;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mn/8VT15
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/SBYVzjgU/3NiP0deNNILnx7THAcbOr2ctXlN8d6+/I=; b=TROd8271M0npvRcbpgzwnKWwiw
	4SRFG1J1MeemwWVk6rUJEuVHsgdBKOmKpT7sm1oLugpkvBklQcUdQP9vC1LmDOf82Sz/m5kigU89E
	imnjs7A0YpMbu4uGYUtjI/t8Q+KrZ18GsmcG6cL5D9Byu41oO/b7C2Wsd33gDwv1b63h9dfxy6m37
	GZUf/TSR8iI0zG2y5wp37f8OPd03ZXiz5tAmeOX6DSPjzX4fGak44JhGfUWss+vGp24xISI7/Ecym
	sHCGj/D/fmRI5RKR6lplPgo0CwNryOkbiD6LceZP9Kfx78G7XAm4dZpNTyDAnL3TEexNqealouHMB
	m5scnikg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXr-0000000BJUY-2GrV;
	Wed, 09 Dec 2026 09:01:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXX-0000000BJO8-16n1
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFD844019D;
	Wed,  9 Dec 2026 09:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 588B81F00936;
	Wed,  9 Dec 2026 09:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806842;
	bh=d+XPguq21A0jt1C3cCtiPtQvJcp4P3HOKWAK4z8Sjis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mn/8VT155TMjMNyjY1B5Shuh4L4gYisCTDgAVgMityJErojrSJf9Heh/91FUX8u7w
	 lh+tu+OZ8vSt4rETY+kCfTDV0APZ1zcgsa2lorTljnNjJEBIIKSwVBCMu9BW2XsdYr
	 NlOab/gT+kOTXV1fNOIsxOGTwWfBxmSQ8sArLys4brUtW4yN4a3khCI60O0hkQyGt7
	 vrw8q3mADLDAD2NgavbhzJz7cxLZMAc1EcnaC8N3U6oUrTKCq9Vw+XrhZjo0rpwYA6
	 aa5hBET30MGiX0IcfyizFH1cFF06FX1Th9FQlKxE9fXYNsv5aGT1Y0t3JKlnSxXUcI
	 mFPxVT0IwDVTw==
Message-ID: <sashiko-outbox-258317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] mtd: spi-nor: gigadevice: Add support for
 gd25b512mf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkTwiX20p7JJq4C@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkTwiX20p7JJq4C@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:00:41 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogc3BpLW5vcjogdW5t
YW5hZ2VkIFNSMSBCUDQgYW5kIFNSMyBDTVAgaW4gZ2QyNWI1MTJtZgogIGxvY2tpbmcKLS0KCmNv
bW1pdCA3ZmQ4NjhmZjM4ZGNhMTRiZGQzZjc4MzI4ZTg5OWMxNzc5M2UyMTgzCkF1dGhvcjogVGVu
ZyBXdSA8Z2lnYWRldmljZTIwMjVAZ21haWwuY29tPgoKbXRkOiBzcGktbm9yOiBnaWdhZGV2aWNl
OiBBZGQgc3VwcG9ydCBmb3IgZ2QyNWI1MTJtZgoKVGhpcyBjb21taXQgYWRkcyBhIGZsYXNoX2lu
Zm8gZW50cnkgZm9yIHRoZSBHaWdhRGV2aWNlIEdEMjVCNTEyTUYgU1BJIE5PUgpmbGFzaCB3aXRo
IFNQSV9OT1JfSEFTX0xPQ0sgYW5kIFNQSV9OT1JfNEJJVF9CUCBlbmFibGVkLCByZWx5aW5nIG9u
IFNGRFAKZm9yIHRoZSByZW1haW5pbmcgcGFyYW1ldGVycy4KCkxpbms6IGh0dHBzOi8vZ2l0aHVi
LmNvbS9XVC04ODYvREFUQVNIRUVUCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9y
L2dpZ2FkZXZpY2UuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gaW5kZXgg
NmEyZTZlYmRhMTQ4My4uZjdjYWRjZjQzYmFiMCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9z
cGktbm9yL2dpZ2FkZXZpY2UuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmlj
ZS5jCj4gQEAgLTY0LDYgKzY0LDE2IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZmxhc2hfaW5mbyBn
aWdhZGV2aWNlX25vcl9wYXJ0c1tdID0gewo+ICAJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg0MCwg
MHgxOSksCj4gIAkJLm5hbWUgPSAiZ2QyNXEyNTYiLAo+ICAJCS5mbGFncyA9IFNQSV9OT1JfSEFT
X0xPQ0sgfCBTUElfTk9SX0hBU19UQiB8IFNQSV9OT1JfVEJfU1JfQklUNiwKPiArCX0sIHsKPiAr
CQkvKgo+ICsJCSAqIEdEMjVCNTEyTUYgLyBHRDU1QjAxR0YgLyBHRDU1QjAyR0YgLyBHRDU1RjAx
R0YgKDMuM1YpOgo+ICsJCSAqIFNSMSBoYXMgNSBibG9jayBwcm90ZWN0IGJpdHMgKEJQMC1CUDQg
YXQgUzItUzYpIGFuZCBubwo+ICsJCSAqIFRCIGJpdDsgVG9wL0JvdHRvbSBzZWxlY3Rpb24gaXMg
aGFuZGxlZCB2aWEgdGhlIENNUCBiaXQKPiArCQkgKiBpbiBTUjMgKFMxOSkgYW5kIHRoZSBCUCBl
bmNvZGluZyB0YWJsZS4gU1BJX05PUl80QklUX0JQCj4gKwkJICogY292ZXJzIEJQMC1CUDMgKFMy
LVM1KSB3aGlsZSBsZWF2aW5nIFM2L0JQNCB1bnRvdWNoZWQuCj4gKwkJICovCj4gKwkJLmlkID0g
U05PUl9JRCgweGM4LCAweDQwLCAweDFhKSwgLyogZ2QyNWI1MTJtZiAqLwo+ICsJCS5mbGFncyA9
IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SXzRCSVRfQlAsCgpbU2V2ZXJpdHk6IEhpZ2hdCkNh
biBsZWF2aW5nIFNSMSBiaXQgNiAoQlA0KSBhbmQgU1IzIENNUCB1bm1hbmFnZWQgYnJlYWsgc29m
dHdhcmUgd3JpdGUKcHJvdGVjdGlvbiB3aGVuIGVpdGhlciBub24tdm9sYXRpbGUgYml0IGlzIGFs
cmVhZHkgc2V0LCBzdWNoIGFzIGJ5IGEKYm9vdGxvYWRlciBvciBmYWN0b3J5IHByb3Zpc2lvbmlu
Zz8KCldpdGggU1BJX05PUl80QklUX0JQIGFuZCB0aGUgZGVmYXVsdCBzd3AuYyBvcHMsIHNwaV9u
b3JfZ2V0X2xvY2tlZF9yYW5nZV9zcigpCm1hc2tzIHNyWzBdIHRvIEJQMC1CUDMgYW5kIHNwaV9u
b3JfYnVpbGRfc3IoKSBwcmVzZXJ2ZXMgYml0IDYgdmVyYmF0aW0uICBJZgpCUDQgaXMgc2V0IHdp
dGggQlAwLUJQMyBjbGVhciwgc3BpX25vcl9zcl91bmxvY2soKSByZXR1cm5zIDAgZWFybHkgd2l0
aG91dAp3cml0aW5nIFNSMSwgbGVhdmluZyBoYXJkd2FyZSBwcm90ZWN0aW9uIGFjdGl2ZSBldmVu
IGFmdGVyIHVubG9jay1hbGwuCgpBbnkgbG9jayB3aGlsZSBCUDQgaXMgc2V0IGFsc28gcHJlc2Vy
dmVzIEJQND0xIGFuZCBwcm9ncmFtcyBhIDUtYml0IEJQIGNvZGUKdGhhdCBwcm90ZWN0cyBhIGRp
ZmZlcmVudCByZWdpb24gdGhhbiByZXF1ZXN0ZWQgd2hpbGUgcmVwb3J0aW5nIHRoZQpyZXF1ZXN0
ZWQgcmFuZ2UgYXMgbG9ja2VkLgoKU2VwYXJhdGVseSwgc3dwLmMgbmV2ZXIgcmVhZHMgb3IgY2xl
YXJzIFNSMyBDTVAgKFMxOSksIHNvIHdoZW4gQ01QIGlzIHNldCwKaGFyZHdhcmUgcHJvdGVjdGlv
biBwb2xhcml0eSBpcyBpbnZlcnRlZCByZWxhdGl2ZSB0byB0aGUgZHJpdmVyOiB1bmxvY2tpbmcK
d2l0aCBCUD0wIGxvY2tzIHRoZSB3aG9sZSBjaGlwLCB3aGlsZSBsb2NraW5nIGFsbCBzZWN0b3Jz
IGxlYXZlcyBpdAp1bnByb3RlY3RlZC4KClNob3VsZCB0aGlzIHBhcnQgdXNlIGN1c3RvbSBsb2Nr
aW5nX29wcyAob3Igc3dwLmMgc3VwcG9ydCkgZm9yIDUtYml0IEJQIGFuZApTUjMgQ01QLCBvciBv
bWl0IFNQSV9OT1JfSEFTX0xPQ0sgdW50aWwgdGhhdCBzdXBwb3J0IGlzIGFkZGVkPwoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC82Mzc3YjAy
YzY5OGU0MmU5YjFmZmNiOTJkNGQ0YjM2N0BnbWFpbC5jb20/cGFydD0yCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1
c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtbXRkLwo=
