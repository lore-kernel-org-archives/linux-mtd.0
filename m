Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B8D606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 08:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fGwQ8YTP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=t0RU1c9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=INqH8PFgr6+NNRMBtumxnKCqpEQ9e86DoIYNcYF9hWk=; b=fGwQ8YTP9v+qoO5fkkYkLx4AXW
	iXpAfE0fnLj8CGF3DCG2Ja5BAk5B6ipMAzRXuAMj4eghFU4guO7Z3kab1NknVgZdKeNTkvUzUxS+D
	Knt+129nAgkNC8XxLnHa473t7k97L9Rj5QrYt7YhMXg+mEvvgszcM82yg45Abhm/SSQr1J4/HIUti
	nVYgV5HUIgR+klHaPnlb7eNbIOfYZGV/CTzrs3CL7BWX8wq8DhGwWMsVCdlRVd7xKI8TagcAGxlzJ
	iYzJNNuRgYVZjvL5guuO44P2h0t0i+/fy1nJRmphljUz64stP4kJ2LAr9yTVo6Ful2QyNpCbGq3tJ
	1//nhVHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZQG-0000000E7oq-0PcX;
	Thu, 10 Dec 2026 08:22:40 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZQD-0000000E7oP-2P2Q
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 08:22:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CAD5F1A1973;
	Thu, 10 Dec 2026 08:22:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9DF2A604ED;
	Thu, 10 Dec 2026 08:22:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7982711ED18CA;
	Thu, 10 Dec 2026 09:22:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796890953; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BnHWIp0F3+u/JyfjIw7ohPcqRcrTNtii4qgZkUWylFk=;
	b=t0RU1c9M76OBkJmHyrDXZm4Af9wFD0FEAlaSE9FkHlLXVThStx5A5ZPDAE73nvm0H1idKM
	lvcVfxIYpLpvZ4OelFKPal8Utl22pvrA+XNtiageaYRl5c481moKT070e2x+53uEmBdM3O
	m1lcAIRe0ei3BaXhnyzUHMD2S/Pj8FIPGuUHJbaEqb8tS5Th3Haosh9b740U9exuYJU4Bu
	YwSB9U3HPKVpAOI/k8FGsugjtkgwadOI0bHyihNTrCHMk7kLNo6QhbkmDAgwzKVase31bH
	3AyMMisp/CT9MuLOlR0pU9zF0BTwh0FuirmEGaVmS0YRkZyY91M22ioHYkpzhQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Cheng Ming Lin <linchengming884@gmail.com>
Cc: Michael Walle <mwalle@kernel.org>,  Nuno =?utf-8?Q?S=C3=A1?=
 <nuno.sa@analog.com>,
  Pratyush Yadav <pratyush@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Paul Cercueil
 <paul.cercueil@bootlin.com>,  Alvin Zhou <alvinzhou@mxic.com.tw>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page
 programs from 4BAIT
In-Reply-To: <20261210022131.337933-1-chengminglin@mxic.com.tw> (Cheng Ming
	Lin's message of "Thu, 10 Dec 2026 10:21:31 +0800")
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com>
	<20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com>
	<20261209014028.233661-1-chengminglin@mxic.com.tw>
	<DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org>
	<20261209090009.267177-1-chengminglin@mxic.com.tw>
	<871p7q6bb9.fsf@bootlin.com>
	<20261210022131.337933-1-chengminglin@mxic.com.tw>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 10 Dec 2026 09:22:27 +0100
Message-ID: <87v7511r5o.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_002237_766982_18D6FFA5 
X-CRM114-Status: UNSURE (   8.42  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTAvMTIvMjAyNiBhdCAxMDoyMTozMSArMDgsIENoZW5nIE1pbmcgTGluIDxsaW5jaGVuZ21p
bmc4ODRAZ21haWwuY29tPiB3cm90ZToKCj4gSGkgTWlxdcOobCwKPgo+IE9uIFdlZCBEZWMgOSwg
MjAyNiwgTWlxdWVsIFJheW5hbCB3cm90ZToKPj4gSXNuJ3QgdGhpcyBhbHJlYWR5IGNvdmVyZWQg
YnkgdGhlIHBhdGNoIGZyb20gbXkgY29sbGVhZ3VlIFBhdWw/Cj4KPiBZZXMsIGl0IGlzLCBzb3Jy
eSBJIG1pc3NlZCBpdC4gVGhlIE1YMjVVNTEyNDVHIGlzIGF0IFNGRFAgMS42LCBzbyB3aXRoCj4g
UGF1bCdzIHYyIHRoZSBvY3RhbCBwYWdlIHByb2dyYW0gYml0cyBhcmUgc2tpcHBlZCBhbmQgdGhl
IHdyaXRlCj4gcHJvdG9jb2wgZ29lcyBiYWNrIHRvIDFTLTRTLTRTLiBJIHdvbid0IHNlbmQgbXkg
cGF0Y2guCj4KPiBJIGxlZnQgYSBjb21tZW50IG9uIFBhdWwncyB2MiBhYm91dCB0aGUgcmV2aXNp
b24gY2hlY2s6IHRoZXNlIGJpdHMgYXJlCj4gYWxyZWFkeSBkZWZpbmVkIGluIEpFU0QyMTZDLCBz
byA8IEpFU0QyMTZDIHNob3VsZCBiZSBlbm91Z2guCgpWZXJ5IGdvb2QgcG9pbnQsIHRoYW5rcyEK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
