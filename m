Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86617606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 14:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vm9jU3Qq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yot4BUwJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bK+RFjrbqwI24JaWiZy0xLkxvVRjGoOsnvrWfz2fml8=; b=vm9jU3Qq6xXp82Gb4TwtY23W44
	BRYhmfVuAfOwjPtidApBSVGF3tYz8KfOmpvxPJTnbGiI01gOO5bTIzODf3oJ+IPYUvu9dwKmYCwDX
	szDN+B3nI/tpkC10iuQjCrXfcVcg8HrMcfAeZNUTO3DcMjrBvAbNdbs2K0IGyGX53tbznLRv+5l5H
	K5eZCDHxS7BkNFTJsCTmZJsJyi2ws88JwBdYKByI8dN+UXj2HIVKaf/ixr3+9T2TAFz9Si1adtKEi
	+N4KhGsnVhZ7jC7P6vp++JRirrB+RbPROYwhXzlaO1R5ZzqjOFAKS7z2QHcri7e4S8tYT0gteZn9F
	gpp1m8Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeMl-00000008Hoy-1R6m;
	Mon, 21 Dec 2026 14:27:55 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfeMi-00000008HnP-340j
	for linux-mtd@lists.infradead.org;
	Mon, 21 Dec 2026 14:27:54 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 300D54E41A75;
	Mon, 21 Dec 2026 14:27:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F2B8660360;
	Mon, 21 Dec 2026 14:27:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 29B8A103C103C;
	Mon, 21 Dec 2026 15:27:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797863264; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VXbsN5Tz820e2LLDj7raI69FN/BeuqTFl/cXsccfSFo=;
	b=yot4BUwJlBxnodswQfdgCZkaJ89Tc2ECod1NEMMygrUdlYh98ykUfBAks0hIEJ3YePeOyw
	GRvdmzGwB/Q5aEdjqG9op52Im/IbvscRFnBvzE+0Sw0bW+BS/9DAMxY/HjQX2kU5ZRz4hK
	cQJZoRTqsGoMRh90X1RaSAzq3MlTXXvl7v6Y/h4iuuPw70aKaH/r+VlEWtIQ2sMZs8u70W
	Wii+gKOj+Sx1qAY59LphOTF+uXfEE07dgW59G1xHidhY2Aw8Fy33ZuU/nQ+7LLvtutcZC8
	+y4gxGhxaapTyAmW+Ievvop3cI9npl0R+aA7NTC5xwrwySzyZDNvKm2JpkxsoQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH] MAINTAINERS: remove myself from SPI NOR maintainers
In-Reply-To: <20261221120030.1046262-1-pratyush@kernel.org> (Pratyush Yadav's
	message of "Mon, 21 Dec 2026 12:00:26 +0000")
References: <20261221120030.1046262-1-pratyush@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 15:27:41 +0100
Message-ID: <87jyl2aeua.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_062752_902709_DE080E79 
X-CRM114-Status: UNSURE (   6.78  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUHJhdHl1c2gsCgpPbiAyMS8xMi8yMDI2IGF0IDEyOjAwOjI2IEdNVCwgUHJhdHl1c2ggWWFk
YXYgPHByYXR5dXNoQGtlcm5lbC5vcmc+IHdyb3RlOgoKPiBJIGhhdmUgbm90IGJlZW4gYWJsZSB0
byBkZWRpY2F0ZSBwcmV0dHkgbXVjaCBhbnkgdGltZSB0byBTUEkgTk9SIG92ZXIKPiB0aGUgcGFz
dCB5ZWFyIGR1ZSB0byBteSBmb2N1cyBvbiBvdGhlciBzdWJzeXN0ZW1zLiBSZW1vdmUgbXlzZWxm
IGZyb20KPiB0aGUgbWFpbnRhaW5lciBsaXN0IGFuZCBhZGQgYSBDUkVESVRTIGVudHJ5LgoKVGhh
bmtzIGZvciBhbGwgdGhlIGdvb2Qgd29yayB5b3UndmUgZG9uZSBpbiBoZWxwaW5nIG1haW50YWlu
aW5nIHRoaXMKc3Vic3lzdGVtISBJJ20gaGFwcHkgdG8gc2VlIFNQSSBOT1IgaXMgc3RpbGwgYWN0
aXZlLCB0aGFua3MgdG8gTWljaGFlbAphbmQgVGFrYWhpcm8gZWZmb3J0cy4KClNlZSB5b3Ugb24g
YW5vdGhlciBtYWlsaW5nLWxpc3QgOi0pCgpNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFp
bGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtbXRkLwo=
