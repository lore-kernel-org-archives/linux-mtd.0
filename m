Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E01606A336
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nlVKTRpK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=V6GyUukm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tGRUo4as
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UPFkBJPmKROmfWFNzbvC7dCEx5FYD+D/BeJXPIvLMR8=; b=nlVKTRpKFjcVOksBAFMJ9ZxbyL
	3FV8GaXBCyMukGl/zvCMHO8m9QoOuuFY8lahcZLIGGu2PWRdG8vmrYw7AKLQgDgn2FKZbLLtQ8qaU
	klJqE16UgFpDqFNchH4UPqksfyj6nUeES9ZVdIxOI5DQl4nNtEsRd1vgD336r5ir3/QmOnDvJMkbk
	09C5RoGFy97NQSxYIjvFYB/q21l9yzrg9P4ktLIbTWMELcJHiZXcKRQGzirc4uDLMeESdmaeo7iVv
	USi5MEPxQvNdjJxqPUmuiEDU1crNpfTb9inDcN0tVyJ4JIucNoUrzvbpFp5L6vIrmwVu2Kcd0ZxZD
	HQxPCnlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavF-00000001Xor-3nJp;
	Fri, 04 Dec 2026 21:34:29 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauy-00000001XXZ-2FiE
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=LA40KJvIhNGZS7H8PPlVr16inDxCtT5GXTkQCNfK0u0=; b=V6GyUukmbl1DgujHPCblquRWDd
	ukHUplR3legcH3u6+XWs0bb32Gcg7P9L1Yb+/lSBcxjeZJLB8koYauEkSXKWvS9o8qosEiNSStDLY
	xt1kfqAApIxCqqQrQMffV8zZcnOUpm0yG8l6Xa+2vnIwfrP9P+in1Yf84HKpV593C4iavpf3mls7u
	qVbmy1bFJ1RSMKLan44meF8pCV3kqadPz6/c2jDI4+iaOomt0loYJi9XcLVA/t4GduT3jlwmPt+sq
	VfTH6vxZGd/Aez1SPNOM/e9XB/QPFRg8syh9Jm8kf7bAw5JnT3hQgDrZ9ZhtDErOiFWxjrPl/D4j6
	7QgcNt1Q==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauu-0000000Eo80-3NFY
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:10 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E8A3FC026DF;
	Fri,  4 Dec 2026 21:34:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E4D44603C4;
	Fri,  4 Dec 2026 21:34:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07A3711EA1870;
	Fri, 04 Dec 2026 22:34:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420045; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LA40KJvIhNGZS7H8PPlVr16inDxCtT5GXTkQCNfK0u0=;
	b=tGRUo4asa4/ywyNgT4B0zGckqRmjnJM6mNrM3vcbZ3TBYP42z+wQv3mfw9+bEaJcN0RNHl
	EyYdjikm8fDks+JKFMW8CGzCgIM7qz5NOKKb3nyC3hvQBbzZkFF++VqE+Hbvh+L747Zgce
	qY8gyFxcND2+twm9jSu+8AhO37P8RlcpPvorg6oPNdJdElPKbt6fO82z+GyjHbJGqhmylu
	kGAHrhm/UONqWzyuNICuSiXUabDutGfETSV7ZdkvdCyTDufBgj2paA+qORUHdNVJ/MvgH9
	0sKAF9da1K425qOFUt3Sf6mGQpGjIZykC5CjwpKDtzNvgDO6OHw/2pk0fLXdLg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Dmitry Osipenko <digetx@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261129-submit-tegra-nand-irq-teardown-v1-v2-1-3bca5788d65c@gmail.com>
References: <20261129-submit-tegra-nand-irq-teardown-v1-v2-1-3bca5788d65c@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: tegra: drain the IRQ before disabling
 the clock
Message-Id: <179642004367.1379194.3960243015518093180.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213409_228547_D0DEB276 
X-CRM114-Status: GOOD (  10.50  )
X-Spam-Score: -0.2 (/)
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

T24gU3VuLCAyOSBOb3YgMjAyNiAwMDo1NjozOCAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gT24gdW5iaW5kIG9yIGEgbGF0ZSBwcm9iZSBmYWlsdXJlLCB0aGUgTkFORCBjbG9jayBpcyBk
aXNhYmxlZCBiZWZvcmUKPiBkZXZyZXMgcmVsZWFzZXMgdGhlIElSUS4gVGhlIGhhbmRsZXIgc2ln
bmFscyBjb21tYW5kIGFuZCBETUEgY29tcGxldGlvbgo+IGJlZm9yZSBpdHMgZmluYWwgd3JpdGUg
dG8gdGhlIGludGVycnVwdC1zdGF0dXMgcmVnaXN0ZXIsIHNvIGl0IGNhbiBzdGlsbAo+IGFjY2Vz
cyB0aGUgY29udHJvbGxlciBhZnRlciB0aGUgY2xvY2sgaGFzIHN0b3BwZWQuCj4gCj4gUmVnaXN0
ZXIgdGhlIHJ1bnRpbWUgUE0gY2xlYW51cCBiZWZvcmUgcmVxdWVzdGluZyB0aGUgSVJRLiBEZXZy
ZXMgdGhlbgo+IGZyZWVzIHRoZSBleGNsdXNpdmUgSVJRIGFuZCB3YWl0cyBmb3IgYW55IHJ1bm5p
bmcgaGFuZGxlciBiZWZvcmUgZHJvcHBpbmcKPiB0aGUgUE0gcmVmZXJlbmNlLCBvbiBib3RoIHJl
bW92YWwgYW5kIHByb2JlIGZhaWx1cmUuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbmFuZC9uZXh0
LCB0aGFua3MhCgpbMS8xXSBtdGQ6IHJhd25hbmQ6IHRlZ3JhOiBkcmFpbiB0aGUgSVJRIGJlZm9y
ZSBkaXNhYmxpbmcgdGhlIGNsb2NrCiAgICAgIGNvbW1pdDogZDEyYmVmM2I5NjQ5YmZlNzNjYmQy
NTBjM2E3YTM3NjQ4MzVhYmU4ZgoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRk
L2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0
IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
