Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223BD606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7G4vOJA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=I1hXerUv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CnZlojbG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pSLMqUeP2LXT9t9bOhPigXIqLgQ5LUTBWl1mjBFAAQw=; b=j7G4vOJABY+18K84qoPBelt4t2
	vaJ4pXbTK3ghUGADYvmKgPz8yxhXj//FgaFddopfYNjDPbxatX3SZUQK6hQY0gp2eaij76dAz71ry
	FyoagMyKvou42IhseHvNxbVoh50MF8118CozWHUW2DiVHQxdZYyXsOFfJsCzOmI6gQqFeeHSXlHrs
	/QsVgGuJnTzj6wa4WV4lqrW2kjr6oci0OJzAtP9ZexbMuB8w4bNeRsAX7bO43G2pBzDx32322LHW4
	YgvjnW81d7viogaKnrvkfsnm8sD5XFdp5gmawwyik59IE4+kFbU8xlmL7Ws23PTOj2QEOvnlNo3B3
	Hdq7R+zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9dH-0000000GZ7d-3M3v;
	Thu, 17 Dec 2026 11:26:47 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9dG-0000000GYyT-1GLS
	for linux-mtd@bombadil.infradead.org;
	Thu, 17 Dec 2026 11:26:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=kZgVPQHbQGpDIyhuyYHVuzQrQ8qyyqiUrckeXS11o50=; b=I1hXerUv96PbrQG5ANzmb+Zwuk
	ZbwyfToARL1HpT2bCAWm6v6kz5Fba5+MhLLmfaYl8iaor0ntDTUquM9+P2rT+Cwa7KWj9mLrWUsXR
	BdBQA/w99iCi20kqEvi81p3qXEMGx6oHIEXjgMxPntvT3oF0W766bwokagV8//ObzLVCxTtwuoJp0
	Hb8urXwKJPr4Zmbay4KETL6NOayR9PuNmB8al0nuSaDK6WmzQpxBp2O2SRXU8sB4pvvObuCmDeD4x
	PCM6+cfX+8wf0v2ovV3TTPF8moufZmNIGUpX6EUy+Wk+U4kDROpQqPwbAv/+pFrwj1npszl9qSOcK
	Fy0PZLOw==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9co-0000000GViA-05NK
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:26:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 563CC1A1AF8
	for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 11:26:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A824604ED;
	Thu, 17 Dec 2026 11:26:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 20E24103C1DBC;
	Thu, 17 Dec 2026 12:26:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506776; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kZgVPQHbQGpDIyhuyYHVuzQrQ8qyyqiUrckeXS11o50=;
	b=CnZlojbG7r40eMtWippM21Y9fExwwLRsgI1htDScCJeN4HDGmXweJEKEwy55mjuVn+oXWz
	wPISzNReT3V7BEsxrtlY1rWcyQNmXBNW9DpY25SVtTnwyC287JCqAD8Q6aXRUwwrBthliB
	ypdrcaNQcN5GCFLpz8AFZgNyM1G3bWbgqGhxS6FLoLLs3MS3FmtwTE8l8vS1lEo6WhUtLn
	ChJbq/FlXNVolAST64JLYJJxOv9BW1GlhIvGJElRZMkURcYsbAYOHGo+u974CYz7u+a2wX
	FYMAQVnOgvPHWKTgKSQOjFISBVBMi0wRf5V06Fxp6Ln4TQMTjVH24K3Cv9hnEA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Alan Yeh <me@haeimalan.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-f35uqa512m-v2-1-66eb4f44d35a@haeimalan.com>
References: <20261216-f35uqa512m-v2-1-66eb4f44d35a@haeimalan.com>
Subject: Re: [PATCH v2] mtd: spinand: foresee: add support for F35UQA512M
Message-Id: <179750677502.120437.17315949644673117529.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_112618_101330_E2DEC140 
X-CRM114-Status: UNSURE (   8.74  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAxNiBEZWMgMjAyNiAyMzoyNTo1MiArMDgwMCwgQWxhbiBZZWggd3JvdGU6Cj4gQWRk
IHRoZSBGT1JFU0VFIEYzNVVRQTUxMk0sIGEgNTEyIE1iaXQgMS44IFYgU1BJIE5BTkQgdXNlZCBp
biB0aGUgWGlhb21pCj4gQVgzMDAwRSByb3V0ZXIuIEl0IGlzIGEgc21hbGxlciBGMzVTUUEwMDFH
OiAyMDQ4ICsgNjQgYnl0ZSBwYWdlcywgNjQKPiBwYWdlcyBwZXIgYmxvY2ssIDUxMiBibG9ja3Mg
b2Ygd2hpY2ggYXQgbW9zdCAxMCBhcmUgYmFkLCBhbmQgMS1iaXQKPiBvbi1kaWUgRUNDIHBlciBz
ZWN0b3Igd2l0aCB0aGUgc2FtZSBzdGF0dXMgYml0cyBhbmQgc3BhcmUgbGF5b3V0LiBJdAo+IHN1
cHBvcnRzIHRoZSBzYW1lIHgxLCB4MiBhbmQgeDQgY2FjaGUgcmVhZCBhbmQgcHJvZ3JhbSBsb2Fk
IGNvbW1hbmRzLgo+IAo+IFRoZSBlbnRyeSBhbmQgdGhpcyBkZXNjcmlwdGlvbiB3ZXJlIGRyYWZ0
ZWQgd2l0aCBhbiBBSSBjb2RpbmcgYXNzaXN0YW50Cj4gKENsYXVkZSkuIFRoZSB2YWx1ZXMgd2Vy
ZSBjaGVja2VkIGFnYWluc3QgdGhlIGRhdGFzaGVldCwgYW5kIHRoZSBJRAo+IGFnYWluc3QgdGhl
IGNoaXAgb24gdGhlIGJvYXJkLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhh
bmtzIQoKWzEvMV0gbXRkOiBzcGluYW5kOiBmb3Jlc2VlOiBhZGQgc3VwcG9ydCBmb3IgRjM1VVFB
NTEyTQogICAgICBjb21taXQ6IDYzMGE1OTk4MjkxODA4MmI0OThjZTE4MzQxNmZiZmRhODg1NGJl
YzEKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdp
bGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFp
bnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24g
bWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtbXRkLwo=
