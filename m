Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACD1606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 11:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mbI5eMZD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F99ViC8Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fPq0XHzLPwiMuijl5keRtGLCGDag8BzkdsX5qqVkpNk=; b=mbI5eMZDt6RcaVImEFEQRO1zYO
	W3fu1+VIcPA/usNZqe7S5UFlZ57tC0uhQBZb+NtjQvMjbQYgzPiing3SULx4swhAPImV+KgZLbZn8
	OGYfsDHSrFZJTHqOy90IYxHCHSJ36EqjtmbU8R2y7n9ZOi4dhG7cOnsuvb1k/2ocTO6uDpbz14glt
	KtKMmcUSKjDqFV9gmMSJBRcnRhJBbdglpOXhvYs9uS2LBgf+wDOuFDTEdWGwENprHuXaYer9oOHGY
	gourFsk/0mxOa2EmvlbgSymr+544Cf/XXdz7k61cdR2bsd8omOBz4LgF6HZVQ9xxoekflCChHdJ7E
	qJgZ5pbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4gM-0000000ELeS-1kJD;
	Thu, 03 Dec 2026 11:08:58 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4gF-0000000ELd6-3PUb
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 11:08:53 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C78B64E41840;
	Thu,  3 Dec 2026 11:08:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 92422604ED;
	Thu,  3 Dec 2026 11:08:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 14F5711EA04A6;
	Thu, 03 Dec 2026 12:08:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796296122; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xIYj5hDTO6rVAfnNqdW0qJebuzbgu3lVI1+bzpAd5ig=;
	b=F99ViC8YrYdQM1O0v1s+d1GHJ1MsUxbMDT+ZuPf0mJY4+2wvFy2e7bN1zzBSQV5gJlE+Pu
	IGIY1ASau5/cETT6iaUtpmUsGXFRJDsmLrb1M6PJ5zLAyOGLXlDAn0b40Fbo4WvJk64vfY
	PMy2aLvIHWAAnkBqw2UFzogXK4uWIgH3ET01yutosWkPbo7pyI/tiuPP/CijFA1ff1ngbg
	k9Otlur37GS4InmACtCRv1Sb7MQqtTlNPF97XkXU1AVmKiMX9aCV1UU3eNy0vf0R6pROya
	qFnLwY+ejjY1bu7mbICWwplSsi9VdlnTo2IKCbo1T0f9wrZnVWYgILWdXWC6Ow==
Message-ID: <0edc0757085b59cf917ea589d302521f1cc40649.camel@bootlin.com>
Subject: Re: [PATCH] mtd: spi-nor: winbond: Drop octal PP support for
 W25Q256JW
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
  Takahiro Kuwano <takahiro.kuwano@infineon.com>, Miquel Raynal
 <miquel.raynal@bootlin.com>, Richard Weinberger	 <richard@nod.at>, Vignesh
 Raghavendra <vigneshr@ti.com>
Cc: Nuno =?ISO-8859-1?Q?S=E1?= <nuno.sa@analog.com>, 
	linux-mtd@lists.infradead.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Date: Thu, 03 Dec 2026 12:08:33 +0100
In-Reply-To: <20261202145124.483873-1-paul.cercueil@bootlin.com>
References: <20261202145124.483873-1-paul.cercueil@bootlin.com>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_030851_995954_0B3176F8 
X-CRM114-Status: GOOD (  17.76  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpOdW5vIGFuZCBNaXF1w6hsIEFDSydkIHRoaXMgcGF0Y2ggYnV0IEkgd2lsbCBoYXZlIHRv
IHJldGlyZSBpdC4KClBsZWFzZSBkbyBub3QgbWVyZ2UgaXQuCgpJdCBhZGRyZXNzZXMgYSBzeW1w
dG9tIGFuZCBub3QgdGhlIHJvb3Qgb2YgdGhlIGlzc3VlLiBJIHdpbGwgc2VuZCBhIG5ldyBwYXRj
aApzb29uIHRoYXQgd2lsbCBhZGRyZXNzIHRoZSBjb3JlIHByb2JsZW0uCgpDaGVlcnMsCi1QYXVs
CgpMZSBtZXJjcmVkaSAwMiBkw6ljZW1icmUgMjAyNiDDoCAxNTo1MSArMDEwMCwgUGF1bCBDZXJj
dWVpbCBhIMOpY3JpdMKgOgo+IFRoZSBXMjVRMjU2SlcgcmVwb3J0cyBzdXBwb3J0IGZvciBvY3Rh
bCBwYWdlIHByb2dyYW0gaW4gaXRzIFNGRFAgYnV0Cj4gZG9lcyBub3QgYWN0dWFsbHkgc3VwcG9y
dCBpdCwgYWNjb3JkaW5nIHRvIG15IG93biB0ZXN0cyBhcyB3ZWxsIGFzIHRoZQo+IGRhdGFzaGVl
dC4KPiAKPiBGaXhlczogNjhkNzExNWQ3N2E4ICgibXRkOiBzcGktbm9yOiBzZmRwOiBnZXQgdGhl
IDEtMS04IGFuZCAxLTgtOCBwYWdlCj4gcHJvZ3JhbXMgZnJvbSA0QkFJVCIpCj4gU2lnbmVkLW9m
Zi1ieTogUGF1bCBDZXJjdWVpbCA8cGF1bC5jZXJjdWVpbEBib290bGluLmNvbT4KPiAtLS0KPiDC
oGRyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jIHwgMTUgKysrKysrKysrKysrKysrCj4gwqAx
IGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9kcml2ZXJz
L210ZC9zcGktbm9yL3dpbmJvbmQuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4g
aW5kZXggNTFmNmJjZDNmOGU1Li41Y2E4ODc0OWVhYWEgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9t
dGQvc3BpLW5vci93aW5ib25kLmMKPiArKysgYi9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQu
Ywo+IEBAIC0xNDcsNiArMTQ3LDIwIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgc3BpX25vcl9maXh1
cHMgdzI1cTI1Nl9maXh1cHMgPSB7Cj4gwqAJLnBvc3RfYmZwdCA9IHcyNXEyNTZfcG9zdF9iZnB0
X2ZpeHVwcywKPiDCoH07Cj4gwqAKPiArc3RhdGljIGludCB3MjVxMjU2andfcG9zdF9zZmRwX2Zp
eHVwcyhzdHJ1Y3Qgc3BpX25vciAqbm9yKQo+ICt7Cj4gKwlzdHJ1Y3Qgc3BpX25vcl9mbGFzaF9w
YXJhbWV0ZXIgKnAgPSBub3ItPnBhcmFtczsKPiArCj4gKwkvKiBXMjVRMjU2SlcgYWR2ZXJ0aXNl
cyBvY3RhbCBwYWdlIHByb2dyYW0gYnV0IGRvZXNuJ3QgYWN0dWFsbHkKPiBzdXBwb3J0IGl0ICov
Cj4gKwlwLT5od2NhcHMubWFzayAmPSB+U05PUl9IV0NBUFNfUFBfT0NUQUw7Cj4gKwo+ICsJcmV0
dXJuIDA7Cj4gK30KPiArCj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3Qgc3BpX25vcl9maXh1cHMgdzI1
cTI1Nmp3X2ZpeHVwcyA9IHsKPiArCS5wb3N0X3NmZHAgPSB3MjVxMjU2andfcG9zdF9zZmRwX2Zp
eHVwcywKPiArfTsKPiArCj4gwqAvKioKPiDCoCAqIHdpbmJvbmRfbm9yX3NlbGVjdF9kaWUoKSAt
IFNldCBhY3RpdmUgZGllLgo+IMKgICogQG5vcjoJcG9pbnRlciB0byAnc3RydWN0IHNwaV9ub3In
Lgo+IEBAIC02NjcsNiArNjgxLDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBzcGlfbm9yX2ZpeHVw
IHdpbmJvbmRfZml4dXBzW10gPSB7Cj4gwqAJeyAuZml4dXBzID0gJndpbmJvbmRfbm9yX2ZpeHVw
cyB9LAo+IMKgCXsgLmlkID0gU05PUl9JRCgweGVmLCAweDQwLCAweDE4KSwgLmZpeHVwcyA9ICZ3
MjVxMTI4X2ZpeHVwcyB9LAo+IMKgCXsgLmlkID0gU05PUl9JRCgweGVmLCAweDQwLCAweDE5KSwg
LmZpeHVwcyA9ICZ3MjVxMjU2X2ZpeHVwcyB9LAo+ICsJeyAuaWQgPSBTTk9SX0lEKDB4ZWYsIDB4
NjAsIDB4MTkpLCAuZml4dXBzID0gJncyNXEyNTZqd19maXh1cHMgfSwKPiDCoAl7IC5pZCA9IFNO
T1JfSUQoMHhlZiwgMHg0MCksIC5tYXRjaCA9IHdpbmJvbmRfcnZfbWF0Y2gsCj4gwqAJwqAgLmZp
eHVwcyA9ICZ3aW5ib25kX25vcl9wYXJ0bmFtZV9maXh1cHMgfSwKPiDCoAl7IC5pZCA9IFNOT1Jf
SUQoMHhlZiwgMHg0MCwgMHgyMSksIC5tYXRjaCA9IHdpbmJvbmRfanZfbWF0Y2gsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVRE
IGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtbXRkLwo=
