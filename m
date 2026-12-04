Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF09606A336
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BoAPqSvb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oXsel76O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3P88iXbJpmTdD/7H6BvoPnVTRSOdgGvXVR8Iuhxjbzo=; b=BoAPqSvbzLEM6cEIMaXag67MPk
	w1EiyajPPiCQwXhwTM77N9JCJ1YY5AGpvStuJs71THpmpQJxcgQVmjWCKHXwDK1QrVlMgmsFLjeT1
	ktd4JC9V7tJwJZUF2XAa4MCrIpamzUnIvp8gMy82C9O4qaXTCMywMSNXLpFXyGKAMtGKCd/XMsR2y
	qu6xNLBcwX9gFWpdp1UVfr1Td7InjzmuYaJDsuqeyXmAF99fUsSPFUaYWRouEM0wKx6tCmGq0RICV
	2jF8q27tDTTXzWUpEAEBcjMaW9TLBAoqIUroDwgRkBXByb5lB7WvfZVPxFG+DD8NrngmbKRmP+3V6
	jI4iOQQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavF-00000001XoA-1R6t;
	Fri, 04 Dec 2026 21:34:29 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaun-00000001XSf-2jeM
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:13 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3138D1A1943;
	Fri,  4 Dec 2026 21:34:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 055A5603C4;
	Fri,  4 Dec 2026 21:34:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D2EBF11EA0CC9;
	Fri, 04 Dec 2026 22:33:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420039; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NLY5bjcRJ/+FatNTTRiuN33lNpi6b5JjrtZR82OCFGQ=;
	b=oXsel76OKsQdgUDjXRc1o5wENwaDRS2znPiWKWecYgr7bcGnAc6LlDpNSJap9dT+64HFWs
	B5kvaS4e2FGF2Pi8MdlmAZZxdd8QViV4B4N/afLMl8hgtg4BBUfJr5W91BXrTB1fALcHlt
	eOYJ8qebNf329joNMJXI8UVcsA2AjmTA0lROSzQQvYSfZwMZisrnRgN9A9yf/U1U31A3MT
	SRxyDmgJT9xDKjfcwwGOu6/XvYo4Oo4nOXClYHcDEkLI63wy6SvSXbUprprusu4Br1PgAv
	qI8bkR6kDHDPNMSfx5LclvCyP2hxL16gAqYSTTwMbMEPXxBHgfNEEnA73vOKxg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, Ping Li <leeonion.muyu@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125122135.44696-1-leeonion.muyu@gmail.com>
References: <20261125115108.4147741-1-leeonion.muyu@gmail.com>
 <20261125122135.44696-1-leeonion.muyu@gmail.com>
Subject: Re: [PATCH v5 0/3] mtd: rawnand: protect DMA engines from
 vmalloc'd buffers
Message-Id: <179642003874.1379194.1550309232456991743.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133403_279766_9378FB59 
X-CRM114-Status: UNSURE (   6.58  )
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

T24gV2VkLCAyNSBOb3YgMjAyNiAyMDoyMTozMiArMDgwMCwgUGluZyBMaSB3cm90ZToKPiBXaGls
ZSBkaXNjdXNzaW5nIGEgcHJvcG9zYWwgdG8gYWxzbyBhbGxvY2F0ZSB0aGUgbXRkY2hhciByZWFk
L3dyaXRlCj4gYm91bmNlIGJ1ZmZlcnMgd2l0aCBrdm1hbGxvYygpIFsxXSwgYW4gYXVkaXQgc2hv
d2VkIHRoYXQgcmF3IE5BTkQKPiBjb250cm9sbGVycyBtYXkgRE1BIHRoZSBidWZmZXJzIGhhbmRl
ZCBieSB0aGUgTkFORCBjb3JlIHdpdGhvdXQKPiBkZWNsYXJpbmcgTkFORF9VU0VTX0RNQSwgc28g
bmFuZF9iYXNlIG5ldmVyIGJvdW5jZXMgbm9uLWxpbmVhci1tYXAKPiBidWZmZXJzIGZvciB0aGVt
IChzZWUgdGhlIHVzZV9ib3VuY2VfYnVmIGxvZ2ljIGluCj4gbmFuZF9kb19yZWFkX29wcygpL25h
bmRfZG9fd3JpdGVfb3BzKCkpLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhh
bmtzIQoKWzEvM10gbXRkOiByYXduYW5kOiBpbnRlbDogZGVjbGFyZSBOQU5EX1VTRVNfRE1BCiAg
ICAgIGNvbW1pdDogOWM2Y2YyYmIxMWNhOTliZGJmNzg5ZDE3ZDU5ZjVjYzMwNDRjMDQ1OQpbMi8z
XSBtdGQ6IHJhd25hbmQ6IGludGVsOiB1bm1hcCB0aGUgRE1BIGJ1ZmZlciBpbiBlYnVfZG1hX3N0
YXJ0KCkKICAgICAgY29tbWl0OiBjNDA4OTg4YTgwM2IwYmMyZWJiYzk0MDIyMTBkN2ExZjVhMzVj
YjQ4ClszLzNdIG10ZDogcmF3bmFuZDogcjg1MjogZGVjbGFyZSBOQU5EX1VTRVNfRE1BCiAgICAg
IGNvbW1pdDogYmIyOWM2NTFmOGVjYjhhYTAwNTYzMGQ3NzM5ODU5YmJjMjc2MDcxNAoKUGF0Y2hl
KHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0
IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVu
KS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxp
c3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQv
Cg==
