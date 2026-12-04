Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6841606A330
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c2y7pnv5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bn0Yyk3M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jD1GJrdTikTWazHSK9hqGv5o1Z/08vwU6qFODBEzqVI=; b=c2y7pnv53iJiNsK4jDUxFHTXOz
	nuMHP9LokNXyQBgA6fmate/RVij8iioyITO2YPrNSNcN1lJKYuE54x0oYwh1u++r2Zu9MIWmGGWir
	WosBk4LpAPrpdspdQoe9d/8cFiY6SEJ0XrjfRg1bZRy8aZyEIZvpB5ImOLal8sGUCuRmFdWWWFRWh
	sYa4M6RjYbhin1oQWrEvT5Urq4H9kh0nDUj+E2PabNvyjW/z6ntR//aL9AiDA2+cNuqfFxSjDXoCF
	zhlVwjNxVLVr4p3UKsiAwBdU4HmEdYSeza9t9o5JOoDTKNPKmy2dzeRrcPrR//6Wt8QBFfkbojyhA
	8w7fNuWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaup-00000001XUR-2J9A;
	Fri, 04 Dec 2026 21:34:03 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauT-00000001XJp-1iip
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:57 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D01351A1941;
	Fri,  4 Dec 2026 21:33:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A36DB603C4;
	Fri,  4 Dec 2026 21:33:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E466011EA18DD;
	Fri, 04 Dec 2026 22:33:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420014; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NN4dPTk9rymI5FCbbI64I5OD87G7QyKvrdCABSG4WUI=;
	b=Bn0Yyk3MhgCO50gIaJA0ieZnmZl7O31Z7Y1uCoXIfOnD1Q+kdZgMY3DOVx7x5GcyfPFJWg
	saa6M/6sDpm5xSmRIgaMxKleAAAHNVilGI0V3VklADDmn7KjMEiUR5vv6KqAYPXldkpZST
	hzgCI3x5YMTbAy2R7gP0HkR++80cVp4NOa2MoqwLNlWBsemKGyLdcZM+0zcZRFV7Fmb9uY
	d7raPy7QHgdculkWXvmX/hRGoanGZKgx9UeF7hSUPIk8Obd301bALomKvtko8os7VclEoY
	2hUIc67sHXRJFBv/+upsva5uSiG3d3KJJnI9yp9h39k2sexJw16MUQn0jbMJHA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-r852-dma-timeout-race-v1-v1-1-6b24c6368de6@gmail.com>
References: <20261108-submit-r852-dma-timeout-race-v1-v1-1-6b24c6368de6@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: r852: serialize DMA timeout cleanup with
 interrupts
Message-Id: <179642001351.1379194.13757811487038666513.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133343_331941_04BD560B 
X-CRM114-Status: UNSURE (   8.49  )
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

T24gU3VuLCAwOCBOb3YgMjAyNiAxNjoxMzo0MCAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gcjg1Ml9kb19kbWEoKSBjYWxscyByODUyX2RtYV9kb25lKCkgd2l0aG91dCBpcnFsb2NrIHdo
ZW4gaXRzIGNvbXBsZXRpb24KPiB3YWl0IHRpbWVzIG91dC4gQSBjb21wbGV0aW9uIGludGVycnVw
dCBjYW4gZmluaXNoIHRoZSBzYW1lIHRyYW5zZmVyIGFuZAo+IHVubWFwIGl0cyBidWZmZXIgYmVm
b3JlLCBvciBjb25jdXJyZW50bHkgd2l0aCwgdGhlIHRpbWVvdXQgY2xlYW51cC4gVGhlCj4gc2Vj
b25kIGNsZWFudXAgdGhlbiB1bm1hcHMgdGhlIGJ1ZmZlciBhZ2FpbiBhbmQgb3ZlcndyaXRlcyB0
aGUgcmVzdWx0Lgo+IAo+IFRha2UgaXJxbG9jayBhZnRlciB0aGUgd2FpdCBhbmQgYWJvcnQgb25s
eSBpZiB0aGUgRE1BIHN0YWdlIGlzIHN0aWxsCj4gYWN0aXZlLiBJZiB0aGUgaW50ZXJydXB0IGNv
bXBsZXRlZCBmaXJzdCwgcmV0YWluIGl0cyByZXN1bHQgYW5kIGNvcHkKPiBzdWNjZXNzZnVsIGJv
dW5jZWQgcmVhZHMgYmFjayB0byB0aGUgY2FsbGVyIGV2ZW4gd2hlbiB0aGUgd2FpdCBleHBpcmVk
Lgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiBy
YXduYW5kOiByODUyOiBzZXJpYWxpemUgRE1BIHRpbWVvdXQgY2xlYW51cCB3aXRoIGludGVycnVw
dHMKICAgICAgY29tbWl0OiBhZDEzZGIzNjZlMTcwYWVjNDI4Yjk0NDFmMzBiM2Q1N2Q4ZDY4MWZl
CgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxs
IGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5z
IGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LW10ZC8K
