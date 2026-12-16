Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A21606A33B
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 13:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2oF7JLTd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qFv/n8ir
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o3REyTW/O9rCgjz0+tl3bbtYmaQauMn/73/ybdqZ08o=; b=2oF7JLTdUMze9UEM7+x57yzb0i
	IGXBgf2HJncrMN8aGMFmW8F7+WQAxsAWeRSnkmD6lFU9BbioFHnqR5C5pp7vKQ8juXmLJwDedINbI
	/vCFgYJ+CSyVey7cYu/ZC2iWWA4NizhTanojLOH3SaLY98WxBmM5X2918M2hHWgnRnAkyNRjsG4QG
	7n/HzBHhvkkWXHLCVyKXVae2M5vYD9QNHZ6Bw0cAsBCxBcBqcV+0Asq5f/zl4WM4jily5yJSsg3+a
	pcyomfnr/hm0TAMKxVnsf3i5yyKChszyu4PrjmbSHpqA5rKbG6mrvSdL5lcBi7Rv0kIkqu1Jc/hst
	XvLvIlEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoj9-0000000DoJS-1TlK;
	Wed, 16 Dec 2026 13:07:27 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoj6-0000000DoIz-42wK
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 13:07:26 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 09B771A1ADD;
	Wed, 16 Dec 2026 13:07:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D2A1D60887;
	Wed, 16 Dec 2026 13:07:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9E288103C1D13;
	Wed, 16 Dec 2026 14:07:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797426437; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PVmS8m5PmsDNw9dhrt/QHSYWj9Qpu90DXBErZOozLsg=;
	b=qFv/n8irzAL7LeUuudfsH9+f6Ewn96wDCLF4vPtDE8Pn9nGqmCNPDpDPbY/JdKrRvJNmaJ
	lubgmDTxhfw81f+SWDwb8dPFZwnXtrODdv8z66UDKPiccNBWQmLF7yFafJTVh1DPEM9e5p
	WwziSwzoNblRU3sxr45wuqtRoA3tZ3Ro1I1bkPi3cSua64RfHPrSwB6l0rCPvmyAAbMrHj
	tHwB6CO2FGYMtGK+eO9YYE6y6yvapPCSuIJ21ngjUhntdUQWnEGiLwwWzIp7EneCjn0TUJ
	kI80BxT3QrkEtV7rtyldy1FBOgxKP4f06GmJv+Jzd6R4e3kFaqBSbEx5CBeiOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: rawnand: diskonchip: fix parts[] under-sizing
In-Reply-To: <20261214131746.53932-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Mon, 14 Dec 2026 21:17:44 +0800")
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 14:07:11 +0100
Message-ID: <87h5gdcr28.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_050725_141899_6123B801 
X-CRM114-Status: UNSURE (   7.84  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTQvMTIvMjAyNiBhdCAyMToxNzo0NCArMDgsIEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3Bl
bmcuY29tPiB3cm90ZToKCj4gQm90aCBwYXRjaGVzIGdyb3cgYSBzdHJ1Y3QgbXRkX3BhcnRpdGlv
bltdIHN0YWNrIGFycmF5IGluIHRoZQo+IERpc2tPbkNoaXAgRzMgZHJpdmVyIHRvIG1hdGNoIHRo
ZSBudW1iZXIgb2YgZW50cmllcyBpdHMgcGFydHNjYW4KPiBoZWxwZXIgY2FuIHByb2R1Y2Ugd2hl
biBzaG93X2Zpcm13YXJlX3BhcnRpdGlvbiBpcyBzZXQuICBXaXRoIHRoZQo+IHBhcmFtZXRlciBl
bmFibGVkIHRoZSBsYXN0IGVudHJ5IHNjcmliYmxlcyBwYXN0IHRoZSBjYWxsZXIncyBhcnJheTsK
PiB0aGUgZGVmYXVsdCBwYXRoIGlzIHVuYWZmZWN0ZWQuCj4KPiBUaGUgdHdvIGZpeGVzIGFyZSBp
bmRlcGVuZGVudCBvbmUtbGluZSBzaXplIGJ1bXBzIGFuZCBzaGFyZSB0aGUKPiBzYW1lIEZpeGVz
OiB0YWcgKDFhNzhmZjZiNDExNCBhZGRlZCBzaG93X2Zpcm13YXJlX3BhcnRpdGlvbiB3aXRob3V0
Cj4gd2lkZW5pbmcgdGhlIGNhbGxlciBhcnJheXMpLgoKUGxlYXNlIGZpeCB0aGUgRml4ZXMgdHJh
aWxlcnMgYXMgcmVwb3J0ZWQgYnkgU2FzaGlrby4KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBk
aXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LW10ZC8K
