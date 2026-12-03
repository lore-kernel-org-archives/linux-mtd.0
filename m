Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3535B606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U/T2z9uL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oyrG8SUJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iLAQ1zfJiEL2455q309K24fFh7hgWkbSOKSjaNg9+UM=; b=U/T2z9uLX1xWGe+BQOG4+Rp+F5
	oe4+s0AYdy0jFTdv9lzgRTXT5e9nWpn0kivKcFnbaBW5ZrHEiWrneVgzzwP137DJogD72mOXACqaM
	wghOjWV50EheI9uGpo7Xo9tCtBTdymKcgnagdEY3G2Dc9Gi/TSYdCuRYFREGez4LsWfVw0CN0Y/Qj
	FdtRlZ3inKeGbOM4Oiux4ePvBPawwkmLMUE5TObRiBMXnGg6le2Pt1e80LX2mYD4Q3W1NiBIdKL8g
	JUWR3KpR1A/pZ19DtrSVcU3ZrDIqr/sjKVdYIJ2KUnnX9CBOuOE8HPkG6k2NWIXdPgfmier+5WMiJ
	Jj+xDBvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5DW-0000000EQH1-3lhk;
	Thu, 03 Dec 2026 11:43:14 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5DS-0000000EQFE-3kV4
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 11:43:12 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1F1FDC0133E;
	Thu,  3 Dec 2026 11:43:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 85890604ED;
	Thu,  3 Dec 2026 11:43:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0D41911EA0096;
	Thu, 03 Dec 2026 12:43:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796298186; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LNkqMYW0iB6IskT78E+U2dFwp05vLE/xTbtNvDdw3Vs=;
	b=oyrG8SUJayCTvuALQkPkc/XuZA7MwQiu9xWot/G9z6xnBiSDjLVleUXa1lXdsKfSbi1+11
	ZvKieEqwLq4yvzp3iu/dgQcT1skCf7xnw0FzaL7KO7N1QcvSxdQgj6pPG569pzDUI945OK
	cHapsw5bPHYnZGSArEqvYQWWuCmaj/Vd+k+jhDBRb3MNaDbeIaMyWQYrjYxk2KAbuhr4c9
	Q6/uiFpDk1FyflwK/s/p033nlv9J7dzCP1eLFF50rXUU+GRAydlQ3+QTYujiq0NDm2Dv9B
	fthXvae9LsmozdXOtERZ3h+mNEMMsn1E229IIc9pO9OsHlX1/rEi7eVqtTEGJQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Takahiro Kuwano <takahiro.kuwano@infineon.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
  linux-mtd@lists.infradead.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH] mtd: spi-nor: Ignore octal PP bits on < JESD216F
In-Reply-To: <20261203111545.55678-1-paul.cercueil@bootlin.com> (Paul
	Cercueil's message of "Thu, 3 Dec 2026 12:15:45 +0100")
References: <20261203111545.55678-1-paul.cercueil@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 12:43:03 +0100
Message-ID: <874icuio8o.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_034311_307656_8244E29F 
X-CRM114-Status: GOOD (  10.52  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDMvMTIvMjAyNiBhdCAxMjoxNTo0NSArMDEsIFBhdWwgQ2VyY3VlaWwgPHBhdWwuY2VyY3Vl
aWxAYm9vdGxpbi5jb20+IHdyb3RlOgoKPiBPY3RhbCBwYWdlIHByb2dyYW0gc3VwcG9ydCB3YXMg
YWRkZWQgaW4gSkVTRDIxNkYuIEJlZm9yZSB0aGF0LCB0aGUgYml0cwo+IHdlcmUgbWFya2VkIGFz
IHJlc2VydmVkLiBTb21lIGNoaXBzIGxpa2UgdGhlIFdpbmJvbmQgVzI1UTI1NkpXIGhhdmUgc29t
ZQo+IG9mIHRoZXNlIGJpdHMgc2V0LCB3aGljaCBjYXVzZWQgb2N0YWwgUFAgc3VwcG9ydCB0byBi
ZSBpbmNvcnJlY3RseQo+IGRldGVjdGVkLgo+Cj4gU2lnbmVkLW9mZi1ieTogUGF1bCBDZXJjdWVp
bCA8cGF1bC5jZXJjdWVpbEBib290bGluLmNvbT4KPiAtLS0KCldoaWxlIEkgYWdyZWUgdGhpcyBp
cyBhIG11Y2ggYmV0dGVyIHBhdGNoIHRoYW4gdGhlIHByZXZpb3VzIG9uZSwgY291bGQKd2UganVz
dCBza2lwIG9jdGFsIFBQIHNldHRpbmcgaWYgU0ZEUCB2ZXJzaW9uIGlzIGluY29ycmVjdCwgcmF0
aGVyIHRoYW4KZ29pbmcgdGhyb3VnaCB0aGUgcGFyc2luZyBhbmQgdGhlbiBkcm9wcGluZyB0aGUg
Yml0cz8KCklmIHdlIGF2ZXIgYWRkIG1vcmUgcGFyc2luZywgaXQgd291bGQgYWxzbyBuZWVkIHRv
IGJlIGNhbmNlbGxlZCB3aXRoCnRoaXMgYXBwcm9hY2gsIHdoaWNoIGlzIGVycm9yIHByb25lLgoK
SSBkb24ndCBrbm93IGhvdyBlYXN5IHRoYXQgd291bGQgYmUgdG8gZG8sIGJ1dCBJIGJlbGlldmUg
aXQgd291bGQgYmUKcHJlZmVyYWJsZSB0byBqdXN0IHNraXAgdGhlIHBhcnNpbmcuCgpNaXF1w6hs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
