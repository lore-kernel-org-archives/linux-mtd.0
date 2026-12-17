Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1546606A32F
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tkbPbUBc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wRgEFxYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gtIUAoa9npmEGMWsnkxFqWsWYon71NF+N+DQiQ6HYE8=; b=tkbPbUBci7ZflD23BHSmpH8duW
	rgXNXdmPUsPL38mkrVuOjWMsCUcVpJem276I2NimrbYEHjE3k4xEtexdYr7DucNgjDkm0smd289yN
	ohB2JdvjeF//YLf8K4Kb9XvkjTwm2jcAYOj3We+xsK8bApwlJ8qky8KUxTSWLaFbtntSI0DwyTnGb
	TtQeyANcg0NLxdKy44zA6kjHnQVWJGeKO/L2SsNWn0zA5McV/A1InfNuwbmqjbItCoc0YKMA1TVjL
	xcwVPZtoQvrF/4SKnmWnWIHN2IJLDFolLw1srcCJaZXNv/fxkSLAtAJWE28lZVaaLIXoRMaO1GvGN
	t5Y2WtsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cR-0000000GYTA-1p5i;
	Thu, 17 Dec 2026 11:25:55 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cP-0000000GYQl-1fGp
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:25:54 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D54A24E4198B;
	Thu, 17 Dec 2026 11:25:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A9488604ED;
	Thu, 17 Dec 2026 11:25:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2554F103C0B34;
	Thu, 17 Dec 2026 12:25:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506747; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2lA7SD5z/Kk7upZ0oFhAJRALdg/etQu0ZW9nfhM3nSg=;
	b=wRgEFxYYFM1E2RbmmjGVv2baYu+DLcgYaIFkXbS8Q1WpIOSLXQdV8mzxEdTdtp5Fo+n/D3
	zjZSl/WzgDpRhjBINDFyI8RHgR+D+9Ra7xt4dFk+F8do+0JO1m0UR02Ge/JMwm1X3UD/He
	Z7cK0uYRK/nQOHGbrZM0MJaGcEjoJOeSvJazBa27zuWGEXRG/D03jgpJTjo77XpOf63sSA
	nJy5+ainM+IlE1wuxelH+7c/BNwOnP5nNJxDfNn111uG8Emjo10C9UnsX0Zfmy3HM1ukmX
	bLgvo0zN9EpBNT+PRCmGBXzFNalQKaPBh5Fg38Bl28qkz/w4rsmAsNwvgoIEhA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212044222.2937531-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] mtd: rawnand: sh_flctl: fix NULL pdev deref in flste
 IRQ handler
Message-Id: <179750674502.120437.10364917016766368825.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032553_603958_C924B032 
X-CRM114-Status: UNSURE (   5.01  )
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

T24gU2F0LCAxMiBEZWMgMjAyNiAxMjo0MjoyMSArMDgwMCwgWXVhbmZ1IFhpZSB3cm90ZToKPiBm
bGN0bF9wcm9iZSgpIHJlZ2lzdGVycyBmbGN0bF9oYW5kbGVfZmxzdGUoKSBhcyBhIHNoYXJlZCBp
bnRlcnJ1cHQKPiBoYW5kbGVyIGJlZm9yZSBmbGN0bC0+cGRldiBoYXMgYmVlbiBhc3NpZ25lZC4g
IFRoZSBoYW5kbGVyIGRlcmVmZXJlbmNlcwo+IGZsY3RsLT5wZGV2IG9uIGl0cyBmaXJzdCBsaW5l
Ogo+IAo+ICAgICBkZXZfZXJyKCZmbGN0bC0+cGRldi0+ZGV2LCAiZmxzdGUgaXJxOiAleFxuIiwK
PiAgICAgICAgICAgICByZWFkbChGTElOVERNQUNSKGZsY3RsKSkpOwo+IAo+IFsuLi5dCgpBcHBs
aWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiByYXduYW5kOiBzaF9mbGN0bDog
Zml4IE5VTEwgcGRldiBkZXJlZiBpbiBmbHN0ZSBJUlEgaGFuZGxlcgogICAgICBjb21taXQ6IDg5
Y2RjNDY5ZGZiZjllNDI0YjZmNjZmYjM4ZDY3N2I5YjU1NmQ2MTYKClBhdGNoZShzKSBzaG91bGQg
YmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4
dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJl
Z2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
