Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29716606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NKDo1kvW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VjeI2ocG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pTeVq83X+BHOVLGf37KvTmG2hNtdhXFf98cVBSCke+o=; b=NKDo1kvWtEqhIdqTesYqz2WWei
	FYpJIYYxfRigtVDfnbHylp/I6IfEyTHnJ7vLj28rh0XC2qHu49+fEPZF1CiXmVFspEfIwSzr1cxBH
	4B2wQGvJwrNtJ9nvtKOSblbSYwflmp73yCeDXE5Vf8P9t6jgNQ05jlsxMmSuIqO+sisC0IHdtwOMZ
	Vme3Sltr+Lg1ez08Q2xwxGzDQB5Wvyo4DllhPTNYqBf1QWSSLnMLWdAbgmUnNyh+hWnOu6KTj2fwt
	Pt4GjtG3j+ehg35mfDwu18ExYrcKCIZ6/hCAQne8NgpDJkJEOo81NTYCA/WtQo/qdXz0iCOyIGnIS
	YzuL7Z9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavZ-00000001Xvb-0Xqx;
	Fri, 04 Dec 2026 21:34:49 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaup-00000001XSk-3Rf9
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:17 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 47045C026DE;
	Fri,  4 Dec 2026 21:34:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45DE5603C4;
	Fri,  4 Dec 2026 21:34:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E03FC11EA1870;
	Fri, 04 Dec 2026 22:33:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420041; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AOldTVCTi8tmHYp5fGPy4UqIflLijCnOdmAk7lywvlk=;
	b=VjeI2ocGzwwEDrXlQkXPCuSvpslj53ZXlcs5NBZ7HfGxXOUQx8TlnuRDfmbD+WPO3kUQAQ
	+K6FGeYVo9urLlX6SSk0dtnUQuHyLJBDpkITAmo9cBTr3tSRNz3/bUQQR1uz3o09k8sjnc
	XnkTyxH0CAb7fSeED/fmH6aHgdAdMfknkFfRzWzlGLvwO8fg4kDcBbiOFWE5OsJ7Ab66k+
	xM2EqMR9E73Wj3ZNUJcOxADZOa21b/OWraK27+/7qRj7BH0xwkA8M8aWY2lFiAH/CfCvSS
	TFFseQKTVmqVah6Phx1sEDtQeVowsf3reOJiKc9CHDJb6E/lq2fMKbMA/gBK9w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Han Xu <han.xu@nxp.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Yige Jiang <yigejiang86@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Maarten Zanders <maarten@zanders.be>, imx@lists.linux.dev, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <rc-b1-20261110-vc-170-6561daaaf6bd@gmail.com>
References: <rc-b1-20261110-vc-170-6561daaaf6bd@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: gpmi: fix probe error path when
 CONFIG_PM=N
Message-Id: <179642003977.1379194.1003164695227509827.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133404_379339_35CCAB5C 
X-CRM114-Status: UNSURE (   8.81  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyNiBOb3YgMjAyNiAyMTozMjozOSArMDgwMCwgWWlnZSBKaWFuZyB3cm90ZToKPiBX
aXRoIENPTkZJR19QTSBkaXNhYmxlZCwgZ3BtaV9uYW5kX3Byb2JlKCkgZW5hYmxlcyB0aGUgY2xv
Y2tzIGJ5IGhhbmQKPiBhbmQgZ3BtaV9uYW5kX3JlbW92ZSgpIGRpc2FibGVzIHRoZW0gYWdhaW4s
IGJ1dCB0aGUgcHJvYmUgZXJyb3IgcGF0aAo+IHdhcyBub3QgdXBkYXRlZCB0byBtYXRjaDoKPiAK
PiAtIGlmIGdwbWlfaW5pdCgpIG9yIGdwbWlfbmFuZF9pbml0KCkgZmFpbHMsIGV4aXRfbmZjX2lu
aXQgcmVsZWFzZXMgdGhlCj4gICBETUEgY2hhbm5lbCBidXQgbGVhdmVzIHRoZSBjbG9ja3MgcHJl
cGFyZWQgYW5kIGVuYWJsZWQsIHNvIGV2ZXJ5Cj4gICBmYWlsZWQgcHJvYmUgYXR0ZW1wdCBhZGRz
IGFub3RoZXIgZW5hYmxlIGNvdW50Owo+IC0gaWYgZ3BtaV9lbmFibGVfY2xrKCkgZmFpbHMsIHRo
ZSBqdW1wIHRvIGV4aXRfYWNxdWlyZV9yZXNvdXJjZXMgc2tpcHMKPiAgIHJlbGVhc2VfcmVzb3Vy
Y2VzKCksIHNvIHRoZSBETUEgY2hhbm5lbCB0YWtlbiBieSBhY3F1aXJlX3Jlc291cmNlcygpCj4g
ICBpcyBuZXZlciByZWxlYXNlZC4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRo
YW5rcyEKClsxLzFdIG10ZDogcmF3bmFuZDogZ3BtaTogZml4IHByb2JlIGVycm9yIHBhdGggd2hl
biBDT05GSUdfUE09TgogICAgICBjb21taXQ6IDA0YjlhOGYxYTExMGZjNTA0M2QxOWFjMTVjZmFj
OTBmNmQzYmQ5YjIKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5n
aXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2Jv
dCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRp
c2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtbXRkLwo=
