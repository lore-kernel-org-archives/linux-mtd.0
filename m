Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7278A606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hSKEzG4A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=R3MtYZGs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=e9cRlck7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xMZM8C8yaRLNpOtomU89A/JC0xX+TQ8loV/g82xNqTw=; b=hSKEzG4AFIDQ6Y4G5vElQFKOZJ
	rXNtczeZv9iis1kivNPCENBjuQwbaj/2gLB0+tVPByYnFWaXrqznIJPS7rPXslMXBvzrZQgv0PFpU
	SLhIbiXbbf6nQwNOFdx5Z9brdoCRQFvPi2t01i4At6QEcXoGRgHqHa+smjUJW+Fie7vXWeSAP/1S7
	f0g3lYL5tDD6167DrpyGLkuIPfbWm9hwHzzugkXDkTntuvxhOrIUxa6ERnaSRtApIX7XllHNyvctF
	8diYGxH/HWDPIkGhOtb+FWHgS4hDIE4DpYFIYK7yk2zqqUbkzJV+P58uu3iu5FQYQwj6I0pPgqP3C
	PhnEz15A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZawH-00000001YSl-40Hw;
	Fri, 04 Dec 2026 21:35:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavD-00000001XlW-11Ae
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=WzmigwFO6ml19BBlH9gsq5C7TqMlkDmukZRTEnhqlkY=; b=R3MtYZGsA2Y2+ufZz2iP3Tm6Z5
	EM+kyWlwV6f1w01cHq9D5UdtjVL5XFMyuD1yyuac/9PqCfGF1JkQ7q982lSRAeyev9rL7lqyIjiEZ
	uWGsxwvvpE81FIqxR2W1v2ndI03A4abop6MnZA7ICmbw79A7aNE7w+fpiEQfWqN9QMPXr2hhUTrRR
	r/aLGACEUjC/Lh4GerTwlktpKzr1aWCC6HJ2qHEppQBr9VDglAzVwvjhoV9UDBUZCv61sxewausvw
	mGWMm0Ig2JDlbqVVVfWCWdVKwqeQneXqAL8jYK/CM3yPpqwerU6Nw8qaEd3orNTSYmx344fgSCdh3
	hoEorOJQ==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav9-0000000EoC1-2ICg
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:25 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EE9614E418A1;
	Fri,  4 Dec 2026 21:34:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C48AD603C4;
	Fri,  4 Dec 2026 21:34:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2920411EA18B6;
	Fri, 04 Dec 2026 22:34:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420061; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WzmigwFO6ml19BBlH9gsq5C7TqMlkDmukZRTEnhqlkY=;
	b=e9cRlck7/vGBc3avCvunYpFyqf9JALSd1BZXyTXY1ZbXy5WlrccZmqZJVNlWeT+nGSDFoh
	0v0HyL/uf6gx0gxlN8MKddTQgQXSa9e1RmpRZG7Jv7We56pjWQN8HIX13BB8mQ62js5G4O
	9pXSusz9EfJXLcdxv1rnKlaoIwk+hVnwaZ5GmhceuO+ebS1ddZLsQIlXSFyOmDOh4zfoCU
	w+pEYdInZYvrZCzvWhX6H9wzBSVeEZpRZXVimuN15R/KpOsFj6dfmv7fUWpLegvdRYzR26
	qKV0qLCM2zK4jYkbkWFfPqHLpkc5qGWA7ktmTQ2U0aJPesVMdN1E4N5OhU+G5g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Pengpeng Hou <hppiscas@163.com>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>
In-Reply-To: <179634951882.74470.11507529546459165045@163.com>
References: <179634951882.74470.11507529546459165045@163.com>
Subject: Re: [PATCH] mtd: rawnand: xway: depend on MTD_RAW_NAND=y
Message-Id: <179642006004.1379194.15270891143241688763.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213423_624053_4964156B 
X-CRM114-Status: UNSURE (   8.23  )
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

T24gRnJpLCAwNCBEZWMgMjAyNiAwOTo1ODozOCArMDgwMCwgUGVuZ3BlbmcgSG91IHdyb3RlOgo+
IFRoZSBYV0FZIE5BTkQgY29udHJvbGxlciB1c2VzIGJ1aWx0LWluIHBsYXRmb3JtIHJlZ2lzdHJh
dGlvbiBhbmQgY2FsbHMKPiB0aGUgcmF3IE5BTkQgY29yZS4gQSBib29sZWFuIGNvbnRyb2xsZXIg
c2VsZWN0ZWQgdW5kZXIgYSBtb2R1bGFyIHJhdwo+IE5BTkQgY29yZSBjYW5ub3QgcHJvdmlkZSBh
IHdvcmtpbmcgYnVpbHQtaW4gZHJpdmVyLgo+IAo+IFJlcXVpcmUgTVREX1JBV19OQU5EPXkgZm9y
IE1URF9OQU5EX1hXQVkgcmF0aGVyIHRoYW4gcmVseWluZyBvbiBob3cgdGhlCj4gdG9wLWxldmVs
IE1URCBkaXJlY3RvcnkgaGFwcGVucyB0byBiZSBlbnRlcmVkLgo+IAo+IFsuLi5dCgpBcHBsaWVk
IHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiByYXduYW5kOiB4d2F5OiBkZXBlbmQg
b24gTVREX1JBV19OQU5EPXkKICAgICAgY29tbWl0OiBiNGQ5NDYwMGRjMTA3NDcxYzliMTM2ODkz
MDkzMjNmMjUwMTI1MDJlCgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGlu
dXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8g
cm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
