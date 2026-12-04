Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C5B606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sBTnm6zy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KdpuDxJm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bPfl33/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hgmz0PxtIGuAFbJ/TChy6nDCp+RYp56ELDfVWnrh0+U=; b=sBTnm6zytGcOoT6/7CnUvHuc0O
	CRRIF8wBgd9SfsG4OAevoYCMCU6IdY8+y131dGHfCxr8KSwF2fE148fjxL7jvW5EbLMMwsuq8SJWW
	T66bo0lcPdRqMXG6/kaP49Or6v1yk99gJobW7dHW7j/EHVscbbOceJJVn/5wM5OTqqk+qsrAx+o7L
	tJLCuVRQVcqs3ltc4Johz8M/yOUPfXVVjzeI9S6zrYOEuuD9YM5lMeVbLgt/f4edLyc8f3Nsls89x
	DJvN8JChYI16my7UvhCXjVwglxbl8kCjX8kAscLbiv+ZB16pfFKXUiRXrBhVE53GLGTqM0hsgWIEN
	O9U+mSyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZawI-00000001YTY-1t3u;
	Fri, 04 Dec 2026 21:35:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav9-00000001Xiv-1BPq
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Xplkcj6G4FwDWuZKQSeacfr8HJr9uPY1njmxgCjJbZU=; b=KdpuDxJmWBGZQTg2w8Ui2aUyLD
	c/euo0OQvl7qV9fDhAoGMP9/6lN4zVnqMpgbUh8l0qFm+CggQNTpoWpJGvkeX4MUxa7j01FXz3Zw5
	8zOR6IaD+GjS1XQ4Qhlk0NzPg1cBt3LbvoQzCsdHIdZRsFtoN5/5UVwi+aA9L0oAWQVfs7PU94v7q
	pnlJpMO3iZu3++iOC8DHTGs5aTyfGv+woXkB8tpGQAxiJGKxTe9MoZ0RL3QBCTIq3DWlnXy4eoJpM
	aYcvm7YrRTueCrAQo9cfXOn7vwxj8oxWBRCDnWTgm4kylugjVmbHSCmlNx1kdae2Ebh4/zhgXQm9o
	KIQcXnqQ==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav2-0000000EoAq-0nto
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 397F4C026DF;
	Fri,  4 Dec 2026 21:34:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 39231603C4;
	Fri,  4 Dec 2026 21:34:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E1B3B11EA18B6;
	Fri, 04 Dec 2026 22:34:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420054; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Xplkcj6G4FwDWuZKQSeacfr8HJr9uPY1njmxgCjJbZU=;
	b=bPfl33/jOlNGoofzWu74i0mY1Pyc5wQh6cuxgcBhKrSyJw1f/aZKIMz4LFgv/LHzZ56A5p
	GipiNtBLVGaEz9sxpayZyJGshjbF6/USc+hqR1D9n9rrIeWt+BNp+lOP5+AK0gLLbJbhF+
	DXJW7uoKcRvowTcZ3jyeKkjo2UgO3RRrDwbB8VZDxium3FcdN+M3F8JcuwpFxQP4zO9aPg
	bJmIqPeyO9lGfSRi/CmP5SP6ICtqG617DHYIO57YgV4vOsucQDNJSpK/xh1NgpYtLUubyI
	kkGuoRtliNbD/UpzGELQ0xdCdUiZ5w/Cg23+r+880mHZSRHdOYm+DfUWKJ33tg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Andrew Davis <afd@ti.com>
In-Reply-To: <20261203033133.56889-1-hppiscas@163.com>
References: <20261203033133.56889-1-hppiscas@163.com>
Subject: Re: [PATCH v2] mtd: nand: realtek: select REGMAP_MMIO
Message-Id: <179642005162.1379194.3819350089413452946.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213416_446644_1C547C5F 
X-CRM114-Status: UNSURE (   8.07  )
X-CRM114-Notice: Please train this message.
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

T24gVGh1LCAwMyBEZWMgMjAyNiAxMTozMTozMyArMDgwMCwgUGVuZ3BlbmcgSG91IHdyb3RlOgo+
IFRoZSBSZWFsdGVrIEVDQyBlbmdpbmUgdXNlcyBkZXZtX3JlZ21hcF9pbml0X21taW8oKSBidXQg
ZG9lcyBub3Qgc2VsZWN0Cj4gUkVHTUFQX01NSU8uIFNlbGVjdCB0aGUgYmFja2VuZCBzbyB0aGUg
ZHJpdmVyIGNhbiBsaW5rIHdpdGhvdXQgZGVwZW5kaW5nCj4gb24gYW5vdGhlciBkcml2ZXIgdG8g
ZW5hYmxlIGl0Lgo+IAo+IFRoZSBpc3N1ZSB3YXMgZm91bmQgYnkgb3VyIHN0YXRpYy1hbmFseXNp
cyB0b29sIGFuZCBtYW51YWxseSByZXZpZXdlZC4KPiAKPiAKPiBbLi4uXQoKQXBwbGllZCB0byBu
YW5kL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogbmFuZDogcmVhbHRlazogc2VsZWN0IFJFR01B
UF9NTUlPCiAgICAgIGNvbW1pdDogMDNkNWJjM2RhODExYjc5ZGYwYzE4MGQ2ODFmMjk1ZjY5MjJj
MGEwNQoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQg
d2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBs
YWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
