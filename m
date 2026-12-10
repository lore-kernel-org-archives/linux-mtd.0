Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADAC606A338
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 08:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aVBTt04q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GctOG21G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zgp55zpfkEk38ebLJfv3HgDnTI9okHuXaeW0nwBPupk=; b=aVBTt04qiAzzAOwgX+QroHqWWr
	B3dKX5RFAGw4UkWQx38i+cyYAPd8r0pKXxsEZyxxAoKEInoB41h1h14FCAIVkRcfrshY/akXZEUJj
	anbRnv2i2FYijmqkojf7dnsCmDKi1nvI26Y/Rj8Nbkq7iyUjlz263pkcoHmtgPTVOd2PFtJHV3MfN
	5OTkgSrSIWX29HnpVXC1iOxzJlXGqfce/zcmrfe6VQwFxju7dJRSs0Ps9al1Jq6APhUICyvzS+YVw
	bvDsJNzhpEkHIcAS/puEmJElkhR458ZDv9PhwLUmoW6KLNLeTHw1DBA1Xoy26CO7+xPrpZfxAF59c
	dvey7TWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZS4-0000000E7yI-1vdr;
	Thu, 10 Dec 2026 08:24:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZS2-0000000E7yA-4A1r
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 08:24:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7C80460E6C;
	Thu, 10 Dec 2026 08:24:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB1611F00A04;
	Thu, 10 Dec 2026 08:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891069;
	bh=Py7IPJ0Hm7+CJ1LjW1tT5AbWZHnLdlDBP8JE+FNHYUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GctOG21GXx+RVmZzqa216SHWgnezZYzwfvQh0SHzoeKNgZlUyEMhSSHcbHzPDI3IF
	 tSG2RaXNxpUd5yyDUeJPIQlLQEco5iOCgO4NX6gWoOcs0V9Kae0mEIYpDfrcrDv7ki
	 vkZwReOu6AxjCe5rr5xpaEwW6bhNu0VlQcrAtGApR39O4VatuCLWzuKbEhYP7hQvB1
	 Zwv6lUJ3Iw8lqCgsB1InU5F1DFv5z/v2dnVJRXHcUEoNuH8cUcmEd9LUJCI5yGs8fc
	 xVuACXi8STgyewQ7V1UpnUO0MODxUm3Eaf2Ld1/3i1Er5gnw67Cy5X4D2xoaIuq6gH
	 bldTaRHbRKx8w==
Message-ID: <sashiko-outbox-260520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] mtd: spi-nor: gigadevice: Add support for
 gd55lb02gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axpbOxtVaormMt+o@gigadevice>
References: <3f90ad014d7f424e8c787bcbaf3aa825@gmail.com>
 <axpbOxtVaormMt+o@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:24:28 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogc3BpLW5vcjogZ2Q1
NWxiMDJnZiBvbWl0cyByZWFkX3NyMiBmaXh1cCBhbmQKICBTUElfTk9SX0hBU19DTVAKLS0KCmNv
bW1pdCBlNTM5NmFmZTM0ZTg2ZjkxNDUyMjQ0Njk3NzRlMGIyYzBkYzMwZGFkCkF1dGhvcjogVGVu
ZyBXdSA8Z2lnYWRldmljZTIwMjVAZ21haWwuY29tPgoKbXRkOiBzcGktbm9yOiBnaWdhZGV2aWNl
OiBBZGQgc3VwcG9ydCBmb3IgZ2Q1NWxiMDJnZgoKVGhpcyBjb21taXQgYWRkcyBhIGZsYXNoX2lu
Zm8gZW50cnkgZm9yIEdpZ2FEZXZpY2UgR0Q1NUxCMDJHRiB0byBlbmFibGUKc29mdHdhcmUgd3Jp
dGUgcHJvdGVjdGlvbiB3aGlsZSByZWx5aW5nIG9uIFNGRFAgZm9yIHRoZSByZW1haW5pbmcKcGFy
YW1ldGVycy4KCkxpbms6IGh0dHBzOi8vZ2l0aHViLmNvbS9XVC04ODYvREFUQVNIRUVUCgo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYyBiL2RyaXZlcnMvbXRk
L3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gaW5kZXggZmQxY2M3OTkzYzYxYy4uN2E3NzViYjJmMzVh
ZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYwo+ICsrKyBi
L2RyaXZlcnMvbXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gQEAgLTExNyw2ICsxMTcsMTAgQEAg
c3RhdGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZvIGdpZ2FkZXZpY2Vfbm9yX3BhcnRzW10gPSB7
Cj4gIAkJLmlkID0gU05PUl9JRCgweGM4LCAweDYwLCAweDFiKSwgLyogZ2Q1NWxiMDFnZiAqLwo+
ICAJCS5mbGFncyA9IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SXzRCSVRfQlAgfAo+ICAJCQkg
U1BJX05PUl9IQVNfVEIgfCBTUElfTk9SX1RCX1NSX0JJVDYsCj4gKwl9LCB7Cj4gKwkJLmlkID0g
U05PUl9JRCgweGM4LCAweDYwLCAweDFjKSwgLyogZ2Q1NWxiMDJnZiAqLwo+ICsJCS5mbGFncyA9
IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SXzRCSVRfQlAgfAo+ICsJCQkgU1BJX05PUl9IQVNf
VEIgfCBTUElfTk9SX1RCX1NSX0JJVDYsCj4gIAl9LAo+ICB9OwoKW1NldmVyaXR5OiBIaWdoXQpD
YW4gZW5hYmxpbmcgU1BJX05PUl9IQVNfTE9DSyB3aXRob3V0IHJlc3RvcmluZyBwYXJhbXMtPm9w
Y29kZXMucmVhZF9zcjIKYW5kIHNldHRpbmcgU1BJX05PUl9IQVNfQ01QIGNsb2JiZXIgbm9uLXZv
bGF0aWxlIFNSMiBiaXRzIGFuZCBtaXNoYW5kbGUKQ01QPTEgcHJvdGVjdGlvbj8KCkdENTVMQjAy
R0YncyBCRlBUIERXT1JEIDE1IGVuY29kZXMgQkZQVF9EV09SRDE1X1FFUl9TUjJfQklUMV9OT18x
Ql9XUiwgc28Kc3BpX25vcl9wYXJzZV9iZnB0KCkgY2xlYXJzIHBhcmFtcy0+b3Bjb2Rlcy5yZWFk
X3NyMiBhbmQgd3JpdGVfc3IxIHdoaWxlCmtlZXBpbmcgMi1ieXRlIHdyaXRlX3NyMV9hbmRfc3Iy
ICgweDAxKS4gIE9uIGxvY2sgb3IgdW5sb2NrLApzcGlfbm9yX3JlYWRfc3IyX2NhcmVmdWwoKSBz
eW50aGVzaXplcyBTUjIgKDB4MDIgb24gcXVhZCwgMHgwMCBvdGhlcndpc2UpLgoKc3BpX25vcl93
cml0ZV9zcjFfYW5kX3NyMigpIHdyaXRlcyB0aGF0IHN5bnRoZXNpemVkIGJ5dGUgaW50byBub24t
dm9sYXRpbGUKU1IyIGFuZCBzcGlfbm9yX3dyaXRlX3NyMV9hbmRfc3IyX2FuZF9jaGVjaygpIHNr
aXBzIFNSMiByZWFkYmFjayB3aGVuCnJlYWRfc3IyIGlzIDAsIHNpbGVudGx5IGNsb2JiZXJpbmcg
Q01QLCBTUlAxLCBhbmQgUUUgb24gbm9uLXF1YWQgaG9zdHMuCgpCZWNhdXNlIHJlYWRfc3IyIGlz
IDAgYW5kIFNQSV9OT1JfSEFTX0NNUCBpcyB1bnNldCwKc3BpX25vcl9nZXRfc3JfY21wX21hc2so
KSByZXR1cm5zIDAgYW5kIGlnbm9yZXMgaGFyZHdhcmUgQ01QPTEuICBXaGVuCkNNUD0xIGFuZCBC
UDM6MD0wLCBzcGlfbm9yX3NyX3VubG9jaygpIHJldHVybnMgMCBlYXJseSB3aXRob3V0IHVubG9j
a2luZwp0aGUgY2hpcDsgd2hlbiBCUDM6MCE9MCwgbG9jayBzdGF0dXMgaXMgaW52ZXJ0ZWQgYW5k
IFdSU1IgY2xlYXJzIENNUC4KClNob3VsZCB0aGlzIHNldCBTUElfTk9SX0hBU19DTVAgYW5kIGFk
ZCBhIGxhdGVfaW5pdCBmaXh1cCByZXN0b3JpbmcKcGFyYW1zLT5vcGNvZGVzLnJlYWRfc3IyID0g
U1BJTk9SX09QX1JEQ1IsIHNpbWlsYXIgdG8Kd2luYm9uZF9ub3JfbGF0ZV9pbml0KCk/CgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzNmOTBh
ZDAxNGQ3ZjQyNGU4Yzc4N2JjYmFmM2FhODI1QGdtYWlsLmNvbT9wYXJ0PTgKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlz
Y3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1tdGQvCg==
