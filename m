Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3988E606A338
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 14:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=guLXuTz5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qvu9tF1G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2g5N7BtTt0hPC/1Fg26ho4qDKIjAoXSGBhRfXzfRNYg=; b=guLXuTz585PfpXrbeHBxyrS0eU
	07yEUhc9klc0UemIfmH8LKDIC9TXsv0ElliM5MSDx41Y8Db1UGLpavL1ijiCTdJOfx+m1jmgfMOQS
	3ohcQEASYyZOYFCdUPN4kvhe4rZks7MzCGnwUMzqTlV3r4sjRftFtWpVPRJ0Uct2pnL5K6PbUdoey
	+D5mqwZk+NQKiPR07CdtQGFNyvvj2SYZOL6nDi1Hf1aWEyBLfAZNYW5YyZOcktCdVvielSPnsIOdq
	P9WzBI6b4QqGiFUQz8utdOUH6LAPbt2Db3T6kcA9wPfrBiOsR4nCIgw62JCVppwyC5YvAe4kS1Dii
	yMv2tedA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbISb-0000000CEBy-2sox;
	Wed, 09 Dec 2026 14:15:57 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbISZ-0000000CEAo-1Cjb
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 14:15:56 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5A6221A19E5
	for <linux-mtd@lists.infradead.org>; Wed,  9 Dec 2026 14:15:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 297B7601DE;
	Wed,  9 Dec 2026 14:15:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA2C111ED18E0;
	Wed, 09 Dec 2026 15:15:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796825752; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6NU8dupbF7Ese8O9csbXNug+q5cgqNl6+U5ZDf0jQqo=;
	b=Qvu9tF1G+9PPIdbI0RCGTaRJELTwNHC6js25+x4n2rFLeKx58E04QwgN3CnjAMjQaQNZI1
	rHOofk88HUygTCah3EOmYfzlNJBZv5VXjPXJEZoNunbIi2jsjQm18pu/U3aubg4dVx/RXM
	cfYmueprz+/e5jYYdEXigouuiL9xJ6/QjzEvr6zz3TQ9A/prHe+YWE7bXnzeEng7V1rW+l
	T78w31F34drP/tt6tHcFOJ8QcXE6wJb88h+Tq4CEWDEjHgp6twEhdv7Rbr9zJM1SQCuzKx
	KqeBRd6DRElU0Bk28bdu9CvnPAM9XFrHCMwWEQM4LYU4dZiAPk35caPycwGYlg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Steam Lin <STLin2@winbond.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/17] mtd: spi-nor: winbond: Add support for the
 W35TxxNW family
In-Reply-To: <20261013-winbond-master-spi-nor-w35t-v3-0-6dde1d513df8@bootlin.com>
	(Miquel Raynal's message of "Tue, 13 Oct 2026 18:33:50 +0200")
References: <20261013-winbond-master-spi-nor-w35t-v3-0-6dde1d513df8@bootlin.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 15:15:49 +0100
Message-ID: <877bhi35gq.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_061555_467559_54D50749 
X-CRM114-Status: GOOD (  11.95  )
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

SGkgTWljaGFlbCwKCk9uIDEzLzEwLzIwMjYgYXQgMTg6MzM6NTAgKzAyLCBNaXF1ZWwgUmF5bmFs
IDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4uY29tPiB3cm90ZToKCj4gRmlyc3QgcGF0Y2hlcyBhcmUg
bWlzYyBmaXhlcy4KPgo+IFRoZW4gdGhlcmUgYXJlIGNvcmUgZW5oYW5jZW1lbnRzIHRvIHN1cHBv
cnQgT0RUUiBjaGlwcy4KPgo+IExhc3Qgc2V0IG9mIHBhdGNoZXMgaXMgV2luYm9uZCBzcGVjaWZp
Yywgd2hlcmUgSSBhZGQgdGhlIGJ1bGsgb2YgdGhlCj4gY2hhbmdlcyBmb3Igc3VwcG9ydGluZyB0
aGUgbmV3IFdpbmJvbmQgT2N0YWwtRFRSIFNQSSBOT1IgY2hpcHMgaW4gdGhlCj4gd2luYm9uZCBt
YW51ZmFjdHVyZXIgZHJpdmVyLCBhbmQgdGhlbiBzcGFya2xlIHRoZSBJRCB0YWJsZSB3aXRoIHRo
ZSBuZXcKPiBJRHMgYW5kIHRoZWlyIHJlc3BlY3RpdmUgdGVzdGluZyBsb2dzLgoKRG8geW91IHRo
aW5rIHRoaXMgY2FuIGdldCBpbiBmb3IgdGhlIG5leHQgTVI/IEkgc3RpbCBkbyBub3QgcGxhbiBh
bm90aGVyCnJldmlzaW9uLCBob3BlZnVsbHkgeW91IGFyZSBub3Qgd2FpdGluZyBmb3Igb25lLiBJ
IGNhbiBvZiBjb3Vyc2UgbWFrZQpjaGFuZ2VzIGlmIHlvdXIgYW5zd2VyIHRvIG15IG9wZW5pbmdz
IHJlcXVpcmUgYW55LgoKQW55aG93LCBiZWZvcmUgdGhlIFdpbmJvbmQgYWRkaXRpb25zLCB0aGVy
ZSBhcmUgcXVpdGUgYSBmZXcgZml4ZXMgd2hpY2gKSSB3b3VsZCBwcmVmZXIgdG8gc2VlIG1lcmdl
ZC4KClRoYW5rcywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
