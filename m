Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EE4606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qo1oUwY5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=nrUUHAYC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Uz8YS3va
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SN7SQ3q+wLlR/kV98zsKjgyqB/5eWYMilD/RKYdq3F4=; b=qo1oUwY52oKwVn+UJv38Rx5pB1
	FxGveyN64lcbmJoDcXrX+yjGf4PpC6XnqH5ZpHI2eGwLYdpQ6fJzx9bEqS5ccDxtzOu0jkHXESOsO
	5Gx2FvShRiJvxPyCe08xpvRpkSWX1yN60OeLZjif3zz1eF0kEmWc1X7A78qZzyax2u/2xXy56m/fB
	v5utIJRyfAuOoE4+4bqDRt3AIoH/mwF9xUXkVgr2PiSvvKlwSAgo3/yDFmoXV1KrekR8jNM7+/tGh
	lCV8yhc4oNlLAQ9lGRZ21TTpclT0GXiL080uUYH0uLDU23+FFCIHetMf1HYE46BSGnsvD82K3/ZS6
	arrHpTzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaw8-00000001YOE-3102;
	Fri, 04 Dec 2026 21:35:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavD-00000001XlX-1k85
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=JWsFFHJq4iZANfhO0u+dWbXgW7iXRZwKK1cjPFr/lkk=; b=nrUUHAYCOMKc+Um1La01Nc5AJF
	iJkVDNHp2gK7E2+YRTeIUHhQjUmBz/ZRe7zCwGT3V74bWLkPLAb3j4Ll3lMKWFA2Zh5D5KLlPCmow
	CZQPGGCKujHPpUMGz5rVLm0oP7gF2F/lCPlPlrIO4qKdZZsYIO6cF/J/WkidYsRWKUa77yeOPamHF
	XVDuwkWMifFwLlxHaBXzuPRk0h+5Cac6u05dIT+S5rvzEz/zCqnRifY/Ur33w2ZJNKqnOY3TKEJ24
	MVfWBYCC8WVkMZcTPg7meGCwzwN0ODg1eFTeoDSeyGnZ0IXD8/BO4r5nzRq8QXaYPh3Ir5KCQrvMw
	rYMW2U6w==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavA-0000000EoCl-0UxY
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:25 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 07F6B4E418A2
	for <linux-mtd@lists.infradead.org>; Fri,  4 Dec 2026 21:34:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CA830603C4;
	Fri,  4 Dec 2026 21:34:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3DE511EA0CC9;
	Fri, 04 Dec 2026 22:34:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420062; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JWsFFHJq4iZANfhO0u+dWbXgW7iXRZwKK1cjPFr/lkk=;
	b=Uz8YS3vatjNSqoHBV8+Jj95ZtL/SSnimmJqIuoVLvVuNo8yX+9pvI9/rOVNloGEJuszQR7
	27Nqe4/89TYxXavsHIimPMC+3XNS7dZPadoy9Vy+43XjXNKEWiHNV0FhbbWQlUl35DDtZJ
	haGh3HJMHp3D0HHneT0G+aU9TKjBqyoiVY2roaya7VNwpSkXN0/WDPFuAZ1iDccnOqAK5U
	uhmqLLGw1DsdjzJigJ1AnHSFCc/8nGARMW70vKsP8txL3kbo3YwSDNgILUqgWCcLAtRqb4
	k/tiGd+7H4DeU8yur2DH6hFVGxuban6ep1VnXjpPUoqSUZlnQBFQSDOwm2UgIA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Ziheng Wei <zihengw03@163.com>
Cc: stable@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204091047.1768390-1-zihengw03@163.com>
References: <20261204091047.1768390-1-zihengw03@163.com>
Subject: Re: [PATCH] mtd: nand: ecc: release OF node reference when
 platform device is not ready
Message-Id: <179642006147.1379194.2248076284569683213.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213424_204293_1013D833 
X-CRM114-Status: UNSURE (   6.82  )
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

T24gRnJpLCAwNCBEZWMgMjAyNiAxNzoxMDo0NyArMDgwMCwgWmloZW5nIFdlaSB3cm90ZToKPiBJ
biBuYW5kX2VjY19nZXRfb25faG9zdF9od19lbmdpbmUoKSwgb2ZfcGFyc2VfcGhhbmRsZSgpIGFj
cXVpcmVzIGEKPiByZWZlcmVuY2Ugb24gdGhlIG5hbmQtZWNjLWVuZ2luZSBkZXZpY2Vfbm9kZS4g
SWYgb2ZfZmluZF9kZXZpY2VfYnlfbm9kZSgpCj4gcmV0dXJucyBOVUxMLCB0aGUgZnVuY3Rpb24g
cmV0dXJucyBFUlJfUFRSKC1FUFJPQkVfREVGRVIpIHdpdGhvdXQgY2FsbGluZwo+IG9mX25vZGVf
cHV0KG5wKSwgbGVha2luZyBhIGRldmljZV9ub2RlIHJlZmVyZW5jZSBvbiBldmVyeSBkZWZlcnJl
ZCBwcm9iZS4KPiAKPiBDYWxsIG9mX25vZGVfcHV0KG5wKSByaWdodCBhZnRlciBvZl9maW5kX2Rl
dmljZV9ieV9ub2RlKG5wKS4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5r
cyEKClsxLzFdIG10ZDogbmFuZDogZWNjOiByZWxlYXNlIE9GIG5vZGUgcmVmZXJlbmNlIHdoZW4g
cGxhdGZvcm0gZGV2aWNlIGlzIG5vdCByZWFkeQogICAgICBjb21taXQ6IGRhYjU0N2Y0NjY2ZjY2
NDkzNjAwNTNhOTUxMDRiOGM0NDgwZjQ2YTgKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxl
IG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlk
ZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXD
qGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
