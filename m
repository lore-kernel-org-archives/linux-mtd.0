Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A986F606A32D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bq0SM/OP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=e/1r1sE5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2gxAXK9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T5tEcdrVncMiJtXSOZwoKLzYa0dGcxoy96JHWn1HIX8=; b=Bq0SM/OP+XGqOdvMc+agS0WoqC
	2StjWXuLTYSiDts+qbTfu0hIWpLWIk1I43f9sVGYgLT6j1XaY1KwVnDRePh8q6gk+JneQUf5Fzks0
	qDN63saIPA8IZcWUf7DlPuioYT4fFJQszKcPY6WgAE8znj6Jp1Xc2EG7UFak6gq8q9oG+aXIqQKBL
	jyw9JKC4PjelqGKykfeWvtNfI/UbLn3x1+WQCRrtO85VjN1Qh5qQYltxZotAet3gVDImAlcp7ugp9
	F7BWjx1zcr8Wm+x/SmAie4pZb2uNfxuM0jGUTqey1/fywQZQl+OIcnBL2wY7A5/2SfMKjkhn4gENZ
	XAZlN+Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9dK-0000000GZAR-19wZ;
	Thu, 17 Dec 2026 11:26:50 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9dI-0000000GZ7a-1cJn
	for linux-mtd@bombadil.infradead.org;
	Thu, 17 Dec 2026 11:26:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=3UYKBBSsvz0HFVNB4E7gdZNE8VH0our2KM5Dlw/Rfgs=; b=e/1r1sE51s1r55j/Oe6jHy8QZT
	8tSwtXZUfLQ7DgjSyKlZJey6K5sUa1DfS9kSSlOgciLd2Ftc6JSUoqzZ6BAVgBIOEzkHtvSRw8RjQ
	EKpmtqQU9jKdHtgoeax2wwlG+LucfTg/6MggAENXmp8252zn6cjG1/XTR0wiok8R/vCfZTYnKj9A0
	quhcAnJc+wmju2XwpqLYmOmkSGd7pRpzyPFx7Vxy2klJJFxawM5F1jQgfIE3q1rf+QhI/7yNWsjA0
	aGsJeBOOB2wAOk500v4kZROjjzmAbZw339bDh0cC6DZLtiOpICvQ3A3PI79NWjy71cUiTgv3tz+9o
	OWbD4UpQ==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9d0-0000000GVk8-334W
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:26:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 111B14E4198B;
	Thu, 17 Dec 2026 11:26:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D0B28604ED;
	Thu, 17 Dec 2026 11:26:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DEFF5103C1F92;
	Thu, 17 Dec 2026 12:26:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506778; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3UYKBBSsvz0HFVNB4E7gdZNE8VH0our2KM5Dlw/Rfgs=;
	b=2gxAXK9uOQwRHWtE8/rXr4hmrjIxS3ZMBc/jmWZ1Rbf8AwYKlV8QXnGdtFOed+FLPyw4Tt
	O2rYyE+AeBAKMrB/O5vCCtru1gBPn+JWYh0F5fUjV0K46+ubrESH32U3Vip4roLhU0gTyR
	Zc46k46u7wikxt3BGwy6ThXXwYghBMfAkqtP8isjIEqDhGYBoQklho4/1Ll1ac/znaKpiV
	p7U79Be1CJ6dkuLVgughlRpiYoFBoysG+IsIpxLEg4GUCF4mt4m/0BW+ExomQZq65VnikU
	k3V4OLTVvF2PKNhRDmUuDUqoM32k/DS3/SlF9qFyA/M9dRUVWdFMiMQ4UqfR6w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Teng Wu <gigadevice2025@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
In-Reply-To: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
References: <52ac678e2bc94398abcee91d0fddbd4a@gmail.com>
Subject: Re: [PATCH v2 0/4] mtd: spinand: gigadevice: fix GD5F1GM9
 continuous read support
Message-Id: <179750677680.120437.12434030223815340886.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_112644_238741_A880EE98 
X-CRM114-Status: UNSURE (   8.14  )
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

T24gVGh1LCAxNyBEZWMgMjAyNiAxMDoxNzowNCArMDgwMCwgVGVuZyBXdSB3cm90ZToKPiBUaGlz
IHNlcmllcyBmb2xsb3dzIHVwIG9uIGNvbW1pdCA0OWI5MjU0MjE3MDQgKCJtdGQ6IHNwaW5hbmQ6
Cj4gZ2lnYWRldmljZTogQWRkIGNvbnRpbnVvdXMgcmVhZCBzdXBwb3J0IikgdG8gZml4IEdENUYx
R005IGNvbnRpbnVvdXMKPiByZWFkIHN1cHBvcnQsIHZlcmlmaWVkIHdpdGggdGhlIG10ZC11dGls
cyBjb250LXJlYWQgdG9vbHMgKG5hbmRkdW1wIC1DLAo+IGZsYXNoX3NwZWVkIC1DLCBhbmQgbmFu
ZGJpdGVycnMgLWkgLWMpOgo+IAo+IC0gUGF0Y2ggMSBmaXhlcyBjb250aW51b3VzIHJlYWQgRUND
IHN0YXR1cyByZXBvcnRpbmcgYnkgcXVlcnlpbmcgN0NoCj4gICBkaXJlY3RseSAoQzBoIG9ubHkg
cmVmbGVjdHMgdGhlIGxhc3QgcGFnZSkgYW5kIGRlY29kaW5nIGl0cyA0LWJpdAo+ICAgc3RhdHVz
IGNvZGUgYWNjb3JkaW5nIHRvIGRhdGFzaGVldCBUYWJsZSAxOC4KPiAtIFBhdGNoIDIgbW92ZXMg
dGhlIFdpbmJvbmQgY29udGludW91cyByZWFkIGNhY2hlIG9wIG1hY3JvcyBpbnRvCj4gICBpbmNs
dWRlL2xpbnV4L210ZC9zcGluYW5kLmggYXMgc2hhcmVkIFNQSU5BTkRfQ09OVF9SRUFEX0ZST01f
Q0FDSEVfKl9PUAo+ICAgaGVscGVycy4KPiAtIFBhdGNoIDMgYWRkcyBkZWRpY2F0ZWQgQ29udGlu
dW91cyBSZWFkIE1vZGUgMSAoTlI9MCwgQ1JEQz0wKSBjYWNoZQo+ICAgcmVhZCBvcCB2YXJpYW50
cyBmb3IgR0Q1RjFHTTkgdXNpbmcgdGhlIHNoYXJlZCBtYWNyb3MgYW5kIHdpcmVzIHRoZW0KPiAg
IHZpYSBTUElOQU5EX0lORk9fT1BfVkFSSUFOVFNfV0lUSF9DT05UKCkuCj4gLSBQYXRjaCA0IG1v
dmVzIHRoZSAyLWJ5dGUgZGV2aWQgR0Q1RjFHTTkgZW50cmllcyBhaGVhZCBvZiB0aGUgMS1ieXRl
Cj4gICBkZXZpZCBHRDVGMUdNNyBlbnRyaWVzIHdpdGggYW4gZXhwbGFuYXRvcnkgY29tbWVudC4K
PiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEKClsxLzRdIG10ZDogc3Bp
bmFuZDogZ2lnYWRldmljZTogZml4IEdENUYxR005IEVDQyBzdGF0dXMgaGFuZGxpbmcKICAgICAg
Y29tbWl0OiA5NGRlNmU0N2VhMTE4NGIzZTk0NjZmN2E4NmQwMjQyMDYxYmE2Yzk1ClsyLzRdIG10
ZDogc3BpbmFuZDogbW92ZSBjb250aW51b3VzIHJlYWQgb3AgbWFjcm9zIHRvIHNwaW5hbmQuaAog
ICAgICBjb21taXQ6IDY0MDk5NWQ5YjVmYzFjMmNhODA4Zjg5YjExMjFlY2U0NDkwM2I4NjkKWzMv
NF0gbXRkOiBzcGluYW5kOiBnaWdhZGV2aWNlOiBhZGQgY29udGludW91cyByZWFkIG9wIHZhcmlh
bnRzIGZvciBHRDVGMUdNOQogICAgICBjb21taXQ6IDBmZDZmY2E4MGJkOTE3ZmVmODA1YTMzMjE2
MmE2OWEwMjhlZWU3OTUKWzQvNF0gbXRkOiBzcGluYW5kOiBnaWdhZGV2aWNlOiBwbGFjZSBHRDVG
MUdNOSBlbnRyaWVzIGJlZm9yZSBHRDVGMUdNNwogICAgICBjb21taXQ6IDZjY2YzZDFkOTUzOGY3
ZjQyMDRmNjMzMWUzZWY4YTI4NGY1ZWQ1YmMKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxl
IG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlk
ZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXD
qGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
