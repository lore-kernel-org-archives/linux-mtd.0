Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1A5606A320
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fyj/zWLX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GtBk0XGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c4dNkLSVDKNQO7PAaLP/0yKiN0JqqTzo3+gaHTeyNNo=; b=Fyj/zWLX8S+BO+/4i5m7/qCcxs
	XN1VrrAf0fRDDIF3doZ8QAOvQF84HDVnx5lw6NREFegTLhLpAZxoyBGzJqebgHRALSoMhbwGx8o0R
	Eu0JST40PzlGyAroRqfw3jv8u1H2HyzNCV1Ar4QhOMp8cw5kYIf+OBafCtw0zNwAjbtpZKSVW/1gf
	51sxGU83a8tYmOcMDoYFYk/uL00mhxA+FDfIHFUbgKlhAZxqvXWkkZ1oFZCrrv1DxG9FavZRRPrVy
	rTPYO2YraEzzqidjcqKBgZy66g2Rm04vn056hXI+lcH48OFbLdIr3Qzy7AfdVXEvz96w8FCHDKDDQ
	aYTBc14g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmHC-0000000DOAe-3Xxa;
	Wed, 16 Dec 2026 10:30:26 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmH9-0000000DO93-0uD4
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:30:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EDFF4C07290
	for <linux-mtd@lists.infradead.org>; Wed, 16 Dec 2026 10:30:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE7F660887;
	Wed, 16 Dec 2026 10:30:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 30141103C16ED;
	Wed, 16 Dec 2026 11:30:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417020; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=k8M+/k/YuhwuwlGVIH/27B6ucz1jREXFbWDNmfX/EsI=;
	b=GtBk0XGgGJblY9iiAgOHLCjVKP5zT6WYxUZYakXch1Us93MdUF8CSucsl6BCLdFBFID93B
	UcD0DIAhVRWWLBOR1Awq2NAQzfb3qz5tKFNWFeBJOtTQXERSlawLRMlN9/kGUzPyPAG96r
	Bldzv/Tv10KNMoRlPsythzT1yReb68QMmrPwJMeIt75r1DYkPeFwy3RRmMaqx0K5Su4BkU
	HqbFHXTpXW8Kkb913VH/zPJIqgTNulWcE/L8UrwFSNs9ruE320Wzh3Oexrri3b6IADdKvD
	sxiTHkEkxmqoHj60wD6VmRagu47AdYkLISTwCw2jTz18TQ50MQYQu/C9GuzDsQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: "Pratyush Yadav" <pratyush@kernel.org>,  "Michael Walle"
 <mwalle@kernel.org>,  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,
  "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  sashiko-reviews@lists.linux.dev,  "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>,  "Steam Lin" <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH 05/13] mtd: spi-nor: winbond: Add support for W25H12RV-M
In-Reply-To: <sashiko-outbox-263354@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 11 Dec 2026 12:14:24 +0000")
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
	<20261211-winbond-upstreaming-spi-nor-w25h-v1-5-73aedf953359@bootlin.com>
	<sashiko-outbox-263354@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 11:30:15 +0100
Message-ID: <87ik0tecw8.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_023023_597548_09E3E395 
X-CRM114-Status: GOOD (  12.72  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTEvMTIvMjAyNiBhdCAxMjoxNDoyNCBHTVQsIHNhc2hpa28tYm90QGtlcm5lbC5vcmcgd3Jv
dGU6Cgo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3
IGZvdW5kIDEgcG90ZW50aWFsCj4gaXNzdWUgdG8gY29uc2lkZXI6Cj4gLSBbTWVkaXVtXSBtdGQ6
IHNwaS1ub3I6IHdpbmJvbmQ6IG1pc3NpbmcgdzI1cTEyOF9maXh1cHMgZm9yIHVudGVzdGVkCj4g
ICBXMjVIMTJSVi1NCj4gLS0KPgo+IGNvbW1pdCAyZTM2NzE0NmRlOTRmNzg1NTI5YmUzOTFlMDg0
NjQ1ZjgwMzA0OGFjCj4gQXV0aG9yOiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3Rs
aW4uY29tPgo+Cj4gbXRkOiBzcGktbm9yOiB3aW5ib25kOiBBZGQgc3VwcG9ydCBmb3IgVzI1SDEy
UlYtTQo+Cj4gVGhpcyBjb21taXQgYWRkcyBhIGZsYXNoX2luZm8gZW50cnkgZm9yIHRoZSBXaW5i
b25kIFcyNUgxMlJWLU0gKEpFREVDIElECj4gMHhlZiAweDkwIDB4MTgpIHRvIHdpbmJvbmRfbm9y
X3BhcnRzW10sIHJlbHlpbmcgb24gU0ZEUCBmb3IgaXRzIGdlb21ldHJ5Lgo+Cj4+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Iv
d2luYm9uZC5jCj4+IGluZGV4IDMyNGExZjlhYTIzOGUuLjZjMjE3NjUzYTgwNjQgMTAwNjQ0Cj4+
IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4+ICsrKyBiL2RyaXZlcnMvbXRk
L3NwaS1ub3Ivd2luYm9uZC5jCj4+IEBAIC01NTIsNiArNTUyLDEwIEBAIHN0YXRpYyBjb25zdCBz
dHJ1Y3QgZmxhc2hfaW5mbyB3aW5ib25kX25vcl9wYXJ0c1tdID0gewo+PiAgCQkvKiBXMjVINjRS
Vi1NICovCj4+ICAJCS5pZCA9IFNOT1JfSUQoMHhlZiwgMHg5MCwgMHgxNyksCj4+ICAJCS5mbGFn
cyA9IFNQSV9OT1JfUVVBRF9QUCB8IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SX0hBU19UQiB8
IFNQSV9OT1JfSEFTX0NNUCwKPj4gKwl9LCB7Cj4+ICsJCS8qIFcyNUgxMlJWLU0gKi8KPj4gKwkJ
LmlkID0gU05PUl9JRCgweGVmLCAweDkwLCAweDE4KSwKPj4gKwkJLmZsYWdzID0gU1BJX05PUl9R
VUFEX1BQIHwgU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfSEFTX1RCIHwgU1BJX05PUl9IQVNf
Q01QLAo+PiAgCX0sIHsKPj4gIAkJLyoKPj4gIAkJICogQ2F0Y2ggYWxsIGVudHJ5IHRvIG1ha2Ug
c3VyZSBhbGwgY2hpcHMgc29sZWx5IHJlbHlpbmcKPgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IERv
ZXMgVzI1SDEyUlYtTSBhbHNvIG5lZWQgdzI1cTEyOF9maXh1cHMgaW4gd2luYm9uZF9maXh1cHNb
XT8KCk5vcm1hbGx5IG5vLiBXMjVIIGlzIGEgc2xpZ2h0bHkgZGlmZmVyZW50IGZhbWlseSB0aGFu
IFcyNVEgYW5kIHNob3VsZApoYXZlIGEgY29ycmVjdCBTRkRQIHRhYmxlLiBHYXRoZXJlZCBpbmZv
cm1hdGlvbiBhcm91bmQgdGhlc2UgY2hpcHMgdGVsbAptZSB0aGF0IFcyNUh4eFJWLU0gY2hpcHMg
YXJlIGNsb3NlciB0byB0aGUgVzI1SHh4UlYtUSBmYW1pbHkgKHdoaWNoCmV4cG9zZXMgY29ycmVj
dCBTRkRQIGluZm9ybWF0aW9uKSB0aGFuIHRoZSBXMjVReHhSViBmYW1pbHkuCgpUaGFua3MsCk1p
cXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
