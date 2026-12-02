Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74915606A31A
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 16:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b9blpC1o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OwbjErkI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TzUXLVsMDa6dL9MBaeQT7EQP8QAgg5FnPgCeqabAg/s=; b=b9blpC1ojgk+he2/BFPJ18aGm/
	m2frsWzlEMkTnh286nVvmRKYmY79zpmfKseTSfoQVK4mUIV0nZMyRidQdv0FE1pGQO9anC7GVV7kL
	8dlyh7xc6Xgf0Iac7P3Bv/iCoTfxz8JBvupbmzOBVDL7+X2yDkkBXsI68nY9lD2P716uBiByn1OZ9
	ykgne+GDjJwiSWRCQP6Aiu9GWusnCr+XGXGj1DjC4wqY93kuinMb8Jp7t2hjuLtgCd7NU5LhRhukg
	musVCowXYf4KKh9PJ9owCTkYlUovjzrQukUkd7JKWjhcBcFH99acoeIw4sznHgKjrhVYR50GAhC5y
	gjk/unuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqB-0000000C57K-3JYe;
	Wed, 02 Dec 2026 16:05:55 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmq8-0000000C55R-2SZG
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 16:05:53 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E811DC01332
	for <linux-mtd@lists.infradead.org>; Wed,  2 Dec 2026 16:06:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E140C6075F;
	Wed,  2 Dec 2026 16:05:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2035211EA19A9;
	Wed, 02 Dec 2026 17:05:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796227545; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Kf1PKL5pStzZRORcFOW8wW2BoEeOxNS6jm/FOwP9hsw=;
	b=OwbjErkIiyAoE+O/4KrtYYS/2sdW/k4aLPp0vv5uas3vowBPOEb4WcYttfdcRl698kn7+j
	d1RQYYW4MYp+3d9rnRlHEjAE6UaqdVQkgdalYxCbyCYq4YcSDBXPOYSQ9FsgZv/+BdhJRk
	7rZ3EKRSYZHSBbVUDtGi9ptiu61kCkG4CEtPLCdD0RWgRjx3mz4qFHKJX7n0l3Et5BhHm+
	IJdQkztt8k/9AZBSkfrMxQeqJfDFsYeF1JxtpUIS98THx2H1I/cuWmfpjHfxoPboHvW0yM
	yQspI/T0+5eFvswvmAwTn8xjfbEKmykBZUH/hbLbN+i3+uizFI5dM1tXLgWRBw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Takahiro Kuwano <takahiro.kuwano@infineon.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
  linux-mtd@lists.infradead.org,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH] mtd: spi-nor: winbond: Drop octal PP support for W25Q256JW
In-Reply-To: <20261202145124.483873-1-paul.cercueil@bootlin.com> (Paul
	Cercueil's message of "Wed, 2 Dec 2026 15:51:24 +0100")
References: <20261202145124.483873-1-paul.cercueil@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 17:05:41 +0100
Message-ID: <87v75bllbe.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_080552_777765_3BA374C4 
X-CRM114-Status: GOOD (  19.36  )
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

T24gMDIvMTIvMjAyNiBhdCAxNTo1MToyNCArMDEsIFBhdWwgQ2VyY3VlaWwgPHBhdWwuY2VyY3Vl
aWxAYm9vdGxpbi5jb20+IHdyb3RlOgoKPiBUaGUgVzI1UTI1NkpXIHJlcG9ydHMgc3VwcG9ydCBm
b3Igb2N0YWwgcGFnZSBwcm9ncmFtIGluIGl0cyBTRkRQIGJ1dAo+IGRvZXMgbm90IGFjdHVhbGx5
IHN1cHBvcnQgaXQsIGFjY29yZGluZyB0byBteSBvd24gdGVzdHMgYXMgd2VsbCBhcyB0aGUKPiBk
YXRhc2hlZXQuCj4KPiBGaXhlczogNjhkNzExNWQ3N2E4ICgibXRkOiBzcGktbm9yOiBzZmRwOiBn
ZXQgdGhlIDEtMS04IGFuZCAxLTgtOCBwYWdlIHByb2dyYW1zIGZyb20gNEJBSVQiKQo+IFNpZ25l
ZC1vZmYtYnk6IFBhdWwgQ2VyY3VlaWwgPHBhdWwuY2VyY3VlaWxAYm9vdGxpbi5jb20+Cj4gLS0t
Cj4gIGRyaXZlcnMvbXRkL3NwaS1ub3Ivd2luYm9uZC5jIHwgMTUgKysrKysrKysrKysrKysrCj4g
IDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9tdGQvc3BpLW5vci93aW5ib25kLmMgYi9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYwo+
IGluZGV4IDUxZjZiY2QzZjhlNS4uNWNhODg3NDllYWFhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMv
bXRkL3NwaS1ub3Ivd2luYm9uZC5jCj4gKysrIGIvZHJpdmVycy9tdGQvc3BpLW5vci93aW5ib25k
LmMKPiBAQCAtMTQ3LDYgKzE0NywyMCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHNwaV9ub3JfZml4
dXBzIHcyNXEyNTZfZml4dXBzID0gewo+ICAJLnBvc3RfYmZwdCA9IHcyNXEyNTZfcG9zdF9iZnB0
X2ZpeHVwcywKPiAgfTsKPiAgCj4gK3N0YXRpYyBpbnQgdzI1cTI1Nmp3X3Bvc3Rfc2ZkcF9maXh1
cHMoc3RydWN0IHNwaV9ub3IgKm5vcikKPiArewo+ICsJc3RydWN0IHNwaV9ub3JfZmxhc2hfcGFy
YW1ldGVyICpwID0gbm9yLT5wYXJhbXM7Cj4gKwo+ICsJLyogVzI1UTI1NkpXIGFkdmVydGlzZXMg
b2N0YWwgcGFnZSBwcm9ncmFtIGJ1dCBkb2Vzbid0IGFjdHVhbGx5IHN1cHBvcnQgaXQgKi8KPiAr
CXAtPmh3Y2Fwcy5tYXNrICY9IH5TTk9SX0hXQ0FQU19QUF9PQ1RBTDsKPiArCj4gKwlyZXR1cm4g
MDsKPiArfQo+ICsKPiArc3RhdGljIGNvbnN0IHN0cnVjdCBzcGlfbm9yX2ZpeHVwcyB3MjVxMjU2
andfZml4dXBzID0gewo+ICsJLnBvc3Rfc2ZkcCA9IHcyNXEyNTZqd19wb3N0X3NmZHBfZml4dXBz
LAo+ICt9Owo+ICsKPiAgLyoqCj4gICAqIHdpbmJvbmRfbm9yX3NlbGVjdF9kaWUoKSAtIFNldCBh
Y3RpdmUgZGllLgo+ICAgKiBAbm9yOglwb2ludGVyIHRvICdzdHJ1Y3Qgc3BpX25vcicuCj4gQEAg
LTY2Nyw2ICs2ODEsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHNwaV9ub3JfZml4dXAgd2luYm9u
ZF9maXh1cHNbXSA9IHsKPiAgCXsgLmZpeHVwcyA9ICZ3aW5ib25kX25vcl9maXh1cHMgfSwKPiAg
CXsgLmlkID0gU05PUl9JRCgweGVmLCAweDQwLCAweDE4KSwgLmZpeHVwcyA9ICZ3MjVxMTI4X2Zp
eHVwcyB9LAo+ICAJeyAuaWQgPSBTTk9SX0lEKDB4ZWYsIDB4NDAsIDB4MTkpLCAuZml4dXBzID0g
JncyNXEyNTZfZml4dXBzIH0sCj4gKwl7IC5pZCA9IFNOT1JfSUQoMHhlZiwgMHg2MCwgMHgxOSks
IC5maXh1cHMgPSAmdzI1cTI1Nmp3X2ZpeHVwcwo+IH0sCgpTaW5jZSB0aGUgSURzIGhhdmUgYmVl
biByZXVzZWQsIHRoaXMgSUQgYnkgaXRzZWxmIGRvZXMgbm90IG9ubHkgY292ZXIKVzI1UTI1NkpX
LiBCdXQgc2luY2UgYWxsIHRoZSBjb25jZXJuZWQgY2hpcHMgYXJlIHF1YWQgY2FwYWJsZSwgZHJv
cHBpbmcKYW4gb2N0YWwgY2FwYWJpbGl0eSBmb3IgdGhlbSBzaG91bGRuJ3QgYmUgdG9vIHByb2Js
ZW1hdGljIGFueXdheS4gU2luY2UKeW91IG1lbnRpb24gdGhlIGNoaXAgZXhwbGljaXRlbHkgaW4g
dGhlIGZpeHVwIGhvb2ssIEkgZ3Vlc3MgaXQncyBmaW5lCmxpa2UgdGhhdC4KClJldmlld2VkLWJ5
OiBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4uY29tPgoKVGhhbmtzLApNaXF1
w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
