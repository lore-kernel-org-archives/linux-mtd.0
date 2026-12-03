Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77549606A32D
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 10:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u18tHBRT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z+eSNLKd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/T0tSzEtt62Oxu9O3+m8jejySaRs0W9CuxXSHmkWXpM=; b=u18tHBRTFt8JJ3xSiwz8Gg+iym
	eU7GrG2J4s0/lY8CZGzv19ckDiCAI7uhxh6ZZfEXFL8irN8AU530R+VTwweQ7OB0V03BZhv1j45Ua
	oCRsB5jFSbWl2rYqJybglqNBdKIIWu+uYUz/WtevvHOef5eqiPfM7R92Mdc0UiWDqhbLtuD7DHKcg
	YClgIhbznVWue6MjQEUOBFXhmi9IYCXjlwVqJdLf7j5ydbMKZtdfhA765WKqW9OiIR+b6JLEn3Htw
	8mtC/ARNRgh8HCaaA0vHUkr78GrXt7hHIUSzkDEpfJTSNJNcSDBe3LtlVX1pUvmUB9k6FGvTiQxc6
	bVtw6Cug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Sq-0000000EJmg-3DMs;
	Thu, 03 Dec 2026 10:55:00 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4So-0000000EJmB-04tz
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 10:54:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 445221A18FE;
	Thu,  3 Dec 2026 10:54:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E2E4604ED;
	Thu,  3 Dec 2026 10:54:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DAB2211EA14F7;
	Thu, 03 Dec 2026 11:54:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796295294; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=lZ5jzW7rvrIRE1dWpdnMdcfZG5wrOBlzrPSMrhaIQMc=;
	b=Z+eSNLKdkmwk255TmwEWGJCPPy2zSbmY0It8vm9CO/536yPMxLUHkput6IgI4IqZklrcwR
	oBgX3ppy7jKelwOQqO9EY+rplzCkBBeVb/bEEmjO/cDahBlVpJgRj4hMam1wjO+YA+iqqY
	kzRW/kX6uplRXIAsXARca/tGx1d/SzldpDfVMRv90RUrPhQrZowN+6syyXL05l9XIxXpYB
	kZNMblmsZioaWcy4KLuZQ46H04LMDTvC9SboL122XgvtuFnnLX9Xw3Eym/CxNy6A/DtvoA
	1r1+hsA6h328ajhJbX1oVsX+DOGvGKJlf+QNevVYFONyKgS3tLtBHm2FkZCosw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Usyskin, Alexander" <alexander.usyskin@intel.com>
Cc: Richard Weinberger <richard@sigma-star.at>,  "Richard Weinberger (sigma
 star gmbh)" <rw@kernel.org>,  "linux-mtd@lists.infradead.org"
 <linux-mtd@lists.infradead.org>,  "NG, TZE YEE (Altera Corp)"
 <tze.yee.ng@altera.com>,  "horms@kernel.org" <horms@kernel.org>,
  "pabeni@redhat.com" <pabeni@redhat.com>,  "kuba@kernel.org"
 <kuba@kernel.org>,  "edumazet@google.com" <edumazet@google.com>,
  "davem@davemloft.net" <davem@davemloft.net>,  "miklos@szeredi.hu"
 <miklos@szeredi.hu>,  "vigneshr@ti.com" <vigneshr@ti.com>,
  "david.oberhollenzer@sigma-star.at" <david.oberhollenzer@sigma-star.at>,
  "upstream+linux@sigma-star.at" <upstream+linux@sigma-star.at>,  Richard
 Weinberger <richard@nod.at>,  "sashiko-reviews@lists.linux.dev"
 <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH 09/10] mtd: Implement MUSE - MTD in userspace
In-Reply-To: <DM3PPF2B3CC4BE4E890F30D7A4FFF26467FED4B2@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
	(Alexander Usyskin's message of "Thu, 3 Dec 2026 07:57:20 +0000")
References: <20261130082634.2750846-1-rw@kernel.org>
	<20261130082634.2750846-10-rw@kernel.org>
	<sashiko-outbox-240772@kernel.org>
	<JYKaXV3rQCOjCwABKp40ow@sigma-star.at>
	<DM3PPF2B3CC4BE4E890F30D7A4FFF26467FED4B2@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 11:54:49 +0100
Message-ID: <87wlpqiqh2.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_025458_205064_E0B35AC2 
X-CRM114-Status: GOOD (  15.33  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDMvMTIvMjAyNiBhdCAwNzo1NzoyMCBHTVQsICJVc3lza2luLCBBbGV4YW5kZXIiIDxhbGV4
YW5kZXIudXN5c2tpbkBpbnRlbC5jb20+IHdyb3RlOgoKPj4gU3ViamVjdDogUmU6IFtQQVRDSCAw
OS8xMF0gbXRkOiBJbXBsZW1lbnQgTVVTRSAtIE1URCBpbiB1c2Vyc3BhY2UKPj4gCj4+IFtBZGRp
bmcgTWlxdWVsIGFuZCBBbGV4YW5kZXJdCj4+IAo+PiBPbiBNb250YWcsIDMwLiBOb3ZlbWJlciAy
MDI2IDEwOjE0IHNhc2hpa28tYm90IHZpYSB1cHN0cmVhbSB3cm90ZToKPj4gPiBbU2V2ZXJpdHk6
IE1lZGl1bV0KPj4gPiBDYW4gbW9kdWxlIHVubG9hZCByYWNlIHdpdGggbXVzZV9tdGRfcHV0X2Rl
dmljZSgpIHdoZW4gdGhlIGxhc3QgTVRECj4+IHVzZXIKPj4gPiBleGl0cyBhZnRlciAvZGV2L211
c2UgaGFzIGFscmVhZHkgYmVlbiBjbG9zZWQ/Cj4+ID4KPj4gPiBXaGVuIC9kZXYvbXVzZSBpcyBj
bG9zZWQgd2hpbGUgbWMtPm10ZF91c2VycyA+IDAsIG11c2VfY3RybF9yZWxlYXNlKCkKPj4gc2V0
cwo+PiA+IG1jLT53YW50X2V4aXQgPSB0cnVlIHdpdGhvdXQgcXVldWluZyBtdGRfZXhpdF93b3Jr
LCBhbmQgX19mcHV0KCkgZHJvcHMKPj4gdGhlCj4+ID4gZmlsZSdzIHJlZmVyZW5jZSBvbiBUSElT
X01PRFVMRS4gIFdoZW4gdGhlIGxhc3QgTVREIHVzZXIgbGF0ZXIgY2xvc2VzIHRoZQo+PiA+IE1U
RCBkZXZpY2UsIF9fcHV0X210ZF9kZXZpY2UoKSBkcm9wcyB0aGUgZmluYWwgbW9kdWxlIHJlZmVy
ZW5jZSBiZWZvcmUKPj4gPiBjYWxsaW5nIG1hc3Rlci0+X3B1dF9kZXZpY2UoKToKPj4gPgo+PiA+
IGRyaXZlcnMvbXRkL210ZGNvcmUuYzpfX3B1dF9tdGRfZGV2aWNlKCkgewo+PiA+ICAgICAuLi4K
Pj4gPiAJbW9kdWxlX3B1dChtYXN0ZXItPm93bmVyKTsKPj4gPgo+PiA+IAkvKiBtdXN0IGJlIHRo
ZSBsYXN0IGFzIG1hc3RlciBjYW4gYmUgZnJlZWQgaW4gdGhlIF9wdXRfZGV2aWNlICovCj4+ID4g
CWlmIChtYXN0ZXItPl9wdXRfZGV2aWNlKQo+PiA+IAkJbWFzdGVyLT5fcHV0X2RldmljZShtYXN0
ZXIpOwo+PiA+IH0KPj4gPgo+PiA+IFRoYXQgYWxsb3dzIGEgY29uY3VycmVudCBtb2R1bGUgdW5s
b2FkIHRvIGRlc3Ryb3kgbXVzZV93cSBhbmQgdW5tYXAKPj4gdGhlCj4+ID4gbW9kdWxlIGJlZm9y
ZSBtdXNlX210ZF9wdXRfZGV2aWNlKCkgcXVldWVzIG10ZF9leGl0X3dvcms6Cj4+ID4KPj4gPiBD
UFUwICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQ1BVMQo+PiA+IF9fcHV0X210ZF9kZXZp
Y2UoKQo+PiA+ICAgbW9kdWxlX3B1dChtYXN0ZXItPm93bmVyKQo+PiA+ICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBkZWxldGVfbW9kdWxlKCkKPj4gPiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBtdXNlX2V4aXQoKQo+PiA+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgZGVzdHJveV93b3JrcXVldWUobXVzZV93cSkKPj4gPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJjdV9iYXJyaWVyKCkKPj4gPiAgIG11c2Vf
bXRkX3B1dF9kZXZpY2UoKQo+PiA+ICAgICBtdXNlX3JlbW92ZV9tdGRfYXN5bmMobWMpCj4+ID4g
ICAgICAgcXVldWVfd29yayhtdXNlX3dxLCAuLi4pICA8LS0gdXNlLWFmdGVyLWZyZWUKPj4gCj4+
IEkgd29uZGVyZWQgd2h5IHRoaXMgY2FuIGhhcHBlbiwgdGhlbiBJIGZvdW5kIHRoYXQgbXRkY29y
ZSBjYWxscwo+PiBtb2R1bGVfcHV0KCkKPj4gYmVmb3JlIC0+X3B1dF9kZXZpY2UoKS4KPj4gVGhp
cyB3YXMgaW50cm9kdWNlZCBieSBjb21taXQgNzljNGE1NjI1MDIxICgibXRkOiBjYWxsIGV4dGVy
bmFsIF9nZXQgYW5kCj4+IF9wdXQgaW4gcmlnaHQgb3JkZXIiKS4KPj4gCj4+IEhvdyBjYW4gdGhp
cyBiZSBjb3JyZWN0Pwo+PiAKPgo+IEkgc3VwcG9zZSB0aGF0IHdhcyBvdmVyc2lnaHQgaW4gbXkg
cGF0Y2ggLSBJJ3ZlIG1pc3NlZCB0aGF0Cj4gbW9kdWxlX3B1dCgpLgoKU2FtZS4KCj4gVGhlcmUg
aXMgYSBwYXRjaCBmcm9tIFR6ZSBZZWUgTmcgdGhhdCBmaXhlcyB0aGlzOgo+ICJbUEFUQ0ggdjMg
MS8yXSBtdGQ6IGNvcmU6IGRyb3AgdGhlIG1vZHVsZSByZWZlcmVuY2UgYWZ0ZXIgLT5fcHV0X2Rl
dmljZSgpIgo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTAyMjAzNTM1Mi41MjEy
OS0yLXR6ZS55ZWUubmdAYWx0ZXJhLmNvbS8KCkkgd2lsbCB0YWtlIGl0IHRocm91Z2ggbXRkL25l
eHQgKG5vdCBmaXhlcywgSSBoYXZlbid0IHNlbnQgdGhlIFBSIHlldCwKYmVjYXVzZSBJJ20gbGF0
ZSwgYW5kIGludHJvZHVjaW5nIHRoaXMga2luZCBvZiBjaGFuZ2UgYXQgdGhlIGxhc3QgbWludXRl
CmlzIHRvbyByaXNreSkuCgpDaGVlcnMsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWls
aW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1tdGQvCg==
