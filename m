Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828B2606A6A4
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nOHE/7Cx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NIIOxUDX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RMXhcjWvkYSdN4Hbqx9pkOHNAxEDj2Ioo6Vg5J6XK8A=; b=nOHE/7Cx3A17jFIAjXPOMFn6UE
	rS6dM+QkK8OnTGy7dGX8jZouCitDuBmup1OcOnSfOhGvNLChXboHR8NIdBlkA8cR8K1TTJvCLNwna
	ZFVbJWOIKknbEPDydkp73gZEdtQvR1iBW/yy+C/INtRz7f2dep/aZ+cgI2TWbo4jL0xpFSUtX0w7I
	PBm4TTV3PL+1DSmsSROSlNxJPFl/o4+D1toeV0GlAjLjFpdsmeS7tOu2hDoA+/p6aBQad1WkchKGN
	lyXj3s1vgiRSMlU4Tue6/ZuRik2qKw+oX129JimvhQ0j4hNFH3wBuni3N6288R2bRuc4zKcnxaW7b
	kWWouF2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzt-0000000DWdE-1XZl;
	Wed, 16 Dec 2026 11:16:37 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzo-0000000DWZT-2uyv
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:36 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 535D51A1ADD;
	Wed, 16 Dec 2026 11:16:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1691D60887;
	Wed, 16 Dec 2026 11:16:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7A534103C1F16;
	Wed, 16 Dec 2026 12:16:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797419785; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b/m+AAGtUdKJK01b1Jb0L+l9l7InoJUUpDOYftt/mAs=;
	b=NIIOxUDXY7j6/pPwZ+EnXBSKkJEDwLkm0WSbQjE1eJbWGJOuxcPs38eW30iWV/sAv+0dQP
	EMFdMg7aGALV6r1kqArUQja0iN2ToNmiIxUkwKvCZ7WMOgTUtLBk2Cqu9bpyRYMN0nNuoh
	YxCdPxwEw9hQe/oS+/cL6Ok1qBn4+JFYsut00G5/+PrSRzan2z8PQNdhV5/1Q5TaKi47tb
	0yQWaWP3Nz4TsKZe4/TfEcIgTzZDORd8alHApCur+vMGFMW5PqPrjAbqAQq+EHNOXRahXN
	S1/FfIxgjBZkT+r0lPwHHFxx7kU+lz0/BgUNB66f0NYynC/m5YJIfb5cWx0NdQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski
 <krzk+dt@kernel.org>,  Conor Dooley <conor+dt@kernel.org>,  Philipp Zabel
 <p.zabel@pengutronix.de>,  filipp.dunsky@gmail.com,
  linux-mtd@lists.infradead.org,  Markus Elfring <Markus.Elfring@web.de>,
  devicetree@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v15 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
In-Reply-To: <20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com> (Fil
	Dunsky via's message of "Sat, 12 Dec 2026 09:34:34 +0300")
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
	<20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 12:16:20 +0100
Message-ID: <87y09pcw6z.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031632_889302_12D6BEC8 
X-CRM114-Status: UNSURE (   8.46  )
X-CRM114-Notice: Please train this message.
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgo+IFNlbGVjdCBwYXJhbGxlbCB4OCBOQU5EIGJlZm9yZSBpZGVudGlmaWNhdGlvbiBhbmQg
c2V0IHRoZSBwYWdlIG1vZGUKPiBvbmNlIHRoZSBOQU5EIGNvcmUgc3VwcGxpZXMgdGhlIGdlb21l
dHJ5LiBSZXN0b3JlIHRoZSBvcmlnaW5hbCBtb2RlCj4gd2hlbiB0aGUgY29udHJvbGxlciBpcyBy
ZWxlYXNlZC4gQ2hlY2sgYm90aCB0aGUgZGF0YSBhbmQgRUNDIGJ5dGVzCj4gZm9yIGFuIGVyYXNl
ZCBzdGVwIHdoZW4gdGhlIGhhcmR3YXJlIHJlcG9ydHMgYW4gdW5jb3JyZWN0YWJsZSBlcnJvci4K
Pgo+IENvZGV4IGFzc2lzdGVkIHdpdGggdGhlIFBJTywgc2VsZWN0b3IgYW5kIEVDQyBjaGFuZ2Vz
IGFuZCB0aGVpciB0ZXN0cy4KPgo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9z
YXNoaWtvLW91dGJveC0yNTY2MzJAa2VybmVsLm9yZy8KPiBMaW5rOiBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9hbGwvc2FzaGlrby1vdXRib3gtMjU4NTU2QGtlcm5lbC5vcmcvCj4KPiBTaWduZWQt
b2ZmLWJ5OiBGaWwgRHVuc2t5IDxmaWxpcHAuZHVuc2t5QGdtYWlsLmNvbT4KClRoaXMgZHJpdmVy
IGxvb2tzIG11Y2ggYmV0dGVyIG5vdy4gVGhlcmUgaXMgc3RpbGwgYSBwZW5kaW5nIGNvbW1lbnQg
ZnJvbQpTYXNoaWtvIG9uIHRoZSBiaW5kaW5nIGFuZCBvbiB0aGUgZHJpdmVyLCBhbmQgdGhlbiBJ
J2xsIGRvIG9uZSBtb3JlCnJldmlldywgYnV0IGxvb2tzIGdvb2Qgb3ZlcmFsbC4KClRoYW5rcywK
TWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
