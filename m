Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4A6606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R8uGuLSM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=amQ01+c0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ok7am0NwkE4zigpuI6jUWgreW7zOdJLG6GDnV/HWPNA=; b=R8uGuLSMntG7VKnr2c584Ez0b5
	z+OmQtevdfRvNDxV0vR4jdFdzRSwR5GVgE+lUsAirUC84u4ItIi/ZJxuzVFPMnhHO1pDGkdQLrzCH
	44omcoZgKdv822a3HViXcEY1vFLlBchJtQYL8bj10VLnAqNW56oMGO40BFtOMkbDW9nSlcNTLrXtm
	TnB7SiPWpTMm9QgkqekjQIJwqYx873KZx0aWWcmR9YWvLK0fGVKvcTIckqkgJYFt6vvS1KRghUZPV
	uMDdmrApYv8Y9DC1XpC8B2ko2UvBQtq4EXQs0zf2B8rJv6VvsiGvW+z8A21HCeRQLmG0G9KMAcJJQ
	wItkPYCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbCG-00000001bFt-0IdY;
	Fri, 04 Dec 2026 21:52:04 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbBE-00000001axY-2plq
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:51:22 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 352054E418A8;
	Fri,  4 Dec 2026 21:50:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0478F603C4;
	Fri,  4 Dec 2026 21:50:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E287011EA17E9;
	Fri, 04 Dec 2026 22:50:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421058; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2REPrtaHrROb2JZWSDzM/4bvNORZkfJ9xkotZ9FWfhg=;
	b=amQ01+c00ZrhFEvRBAtM7sLvGqjaUXvh1hQrcMyss0WG3KjWYUacq0dQqNdI9l3GgTYp/q
	zOq+zKFPpxLMgk9rXjAZtE6SGBZADhrk1UagPOLDQ9iFD+ahM6LF8xkCCyaXZNd+GoYVgV
	xcFxtkBBvc7trgJkGthYLxfF73AHY+D/1vU86kk2cB+SYLCYpezlR1eJbhOg/OFn76UcQB
	qsRXuZAlPMwNtVAtNZsSEeppQnXzXNT94SUWv3b1XXt/iuf0BSlpubIM23JmJsCnfhzziE
	f0bRooOtwAvHFhjM/kARx9gchxVbhWBy6ooQ35XIY07ot5NpQzYKHn+8oNb8/g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Ziheng Wei <zihengw03@163.com>
Cc: stable@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204091047.1768390-1-zihengw03@163.com>
References: <20261204091047.1768390-1-zihengw03@163.com>
Subject: Re: [PATCH] mtd: nand: ecc: release OF node reference when
 platform device is not ready
Message-Id: <179642105784.1389060.861806694813060245.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135116_277937_E4A89CB1 
X-CRM114-Status: UNSURE (   5.52  )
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

T24gRnJpLCAwNCBEZWMgMjAyNiAxNzoxMDo0NyArMDgwMCwgWmloZW5nIFdlaSB3cm90ZToKPiBJ
biBuYW5kX2VjY19nZXRfb25faG9zdF9od19lbmdpbmUoKSwgb2ZfcGFyc2VfcGhhbmRsZSgpIGFj
cXVpcmVzIGEKPiByZWZlcmVuY2Ugb24gdGhlIG5hbmQtZWNjLWVuZ2luZSBkZXZpY2Vfbm9kZS4g
SWYgb2ZfZmluZF9kZXZpY2VfYnlfbm9kZSgpCj4gcmV0dXJucyBOVUxMLCB0aGUgZnVuY3Rpb24g
cmV0dXJucyBFUlJfUFRSKC1FUFJPQkVfREVGRVIpIHdpdGhvdXQgY2FsbGluZwo+IG9mX25vZGVf
cHV0KG5wKSwgbGVha2luZyBhIGRldmljZV9ub2RlIHJlZmVyZW5jZSBvbiBldmVyeSBkZWZlcnJl
ZCBwcm9iZS4KPiAKPiBDYWxsIG9mX25vZGVfcHV0KG5wKSByaWdodCBhZnRlciBvZl9maW5kX2Rl
dmljZV9ieV9ub2RlKG5wKS4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBtdGQvbmV4dCwgdGhhbmtz
IQoKWzEvMV0gbXRkOiBuYW5kOiBlY2M6IHJlbGVhc2UgT0Ygbm9kZSByZWZlcmVuY2Ugd2hlbiBw
bGF0Zm9ybSBkZXZpY2UgaXMgbm90IHJlYWR5CiAgICAgIGNvbW1pdDogMjdkMmM3YmZlMDY2N2Y0
MzliYWZmYjlmMDU3NDA1ZGY4MmM2ODE5ZAoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUg
b24gbXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRl
ZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOo
bAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
