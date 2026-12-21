Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E3D606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 15:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eOe7Nikf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0IGDbYoX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0ZEk8PRwkdHCgV4S6mfSASgSzVA8kdQlTxHT3Nee/yo=; b=eOe7Nikfze1YjPObbJpUbJVXKK
	kpxgjXm07KzNbjBtWp2/VUqHqJ3cFJmiLMTnR6Qt95bRLMhZKkX5XUu24m3k8OOa4HMcodKv6mzdO
	uR7dUWV7WqThVTaYixUzY3dw7If8copBdqWdrytObGoEXjeHabQ9uTbFHU45akgB4FEUuewFAqYy+
	SO61ryhOpqGRjby36fiPVJdOqADhoqFzCsuoPRgP9USQtZbGPPxj3mL6G7JUTr54jdsYrR+i2KzvE
	P+bIJHS+dyF49HtlOU0IOUHLUJ7QLAnPakewDRUP2hWtyZb+4d1v7EByw/7AZZPxCbFA+4vxEPiRa
	LPIvngUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffMN-00000008N84-0RyH;
	Mon, 21 Dec 2026 15:31:35 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffMJ-00000008N7Q-3ZQm
	for linux-mtd@lists.infradead.org;
	Mon, 21 Dec 2026 15:31:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EF8614E41A75;
	Mon, 21 Dec 2026 15:31:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB37760360;
	Mon, 21 Dec 2026 15:31:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E2DA1103C1A1C;
	Mon, 21 Dec 2026 16:31:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797867084; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=QeMBO+p6ub3A9xNi7suodkQQ+3W5Pc08k9ADuRmg4yw=;
	b=0IGDbYoXgQ4rYpl+GOQxSJ+PyUMEXw54mQUyKRORucY3Xl+8RMIVC68CAUKLNKs3M853Lm
	tzSmefqPNQXPCL+uB8PTbrKhwfng6t3TG/XFjIMQrhC8TZwTac+N3cpF9/UWLtDtvSRh8q
	ojaxSy9xRryB3Fjo1Z11XbwB4nnQXEnHtCfpD+hIMS3eYzXOUSVCkm6XUWTTw28Qm24Otd
	koBcHNpTI+z0KuA6xcMWtWUKdT1L7BNnooo+OSRp6QY5V1K7Q23NZRsiGfwACQTm1Eb5Df
	zSSdBjUF0HVExlZspXf2UsxwufvQB6gOlqOi1tR1WmSQQol8eUXBoRlLn8zryg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261221120030.1046262-1-pratyush@kernel.org>
References: <20261221120030.1046262-1-pratyush@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: remove myself from SPI NOR maintainers
Message-Id: <179786708162.237313.18035933637600061232.b4-ty@bootlin.com>
Date: Mon, 21 Dec 2026 16:31:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_073132_048742_B4985EE7 
X-CRM114-Status: UNSURE (   7.49  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMSBEZWMgMjAyNiAxMjowMDoyNiArMDAwMCwgUHJhdHl1c2ggWWFkYXYgd3JvdGU6
Cj4gSSBoYXZlIG5vdCBiZWVuIGFibGUgdG8gZGVkaWNhdGUgcHJldHR5IG11Y2ggYW55IHRpbWUg
dG8gU1BJIE5PUiBvdmVyCj4gdGhlIHBhc3QgeWVhciBkdWUgdG8gbXkgZm9jdXMgb24gb3RoZXIg
c3Vic3lzdGVtcy4gUmVtb3ZlIG15c2VsZiBmcm9tCj4gdGhlIG1haW50YWluZXIgbGlzdCBhbmQg
YWRkIGEgQ1JFRElUUyBlbnRyeS4KPiAKPiAKCkFwcGxpZWQgdG8gbXRkL25leHQsIHRoYW5rcyEK
ClsxLzFdIE1BSU5UQUlORVJTOiByZW1vdmUgbXlzZWxmIGZyb20gU1BJIE5PUiBtYWludGFpbmVy
cwogICAgICBjb21taXQ6IGQ5YjY4YjA0MjU2MDc4Zjg5MThkOWY2YmZlYWJjYzg1Zjk4YWE4M2MK
ClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwg
YmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMg
YnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFp
bGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtbXRkLwo=
