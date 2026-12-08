Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297DC606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 10:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kA6GNbUM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z8Ht4Rvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MdXnygq0I7b6uUh5JAnjkTpSvj61AnaEjGYys6yIEOw=; b=kA6GNbUM+axpAK8BW6+w1bprgn
	Ex1YHUc7CjsflAvun7dCRi1PsEnsV29ubwrItT13NWFkb6E1ZodzPJHQICVDe8VxklsRVcUDXC5/1
	pCYrRtJuV2c7cOwpOhY8yD/rdiPv5m5VZv/MM2eH0wC3+ZGEn5HRGwUOAPUuH4EU/MKLAUZNs71go
	POfzShIqK/rqp10i/tf69ufwwqutqzJQNcQxpe1PiBB8H2D9iUKdJLHM6YEt2nYOAHfTT3AMUrpYV
	jBG4vSEt9fnQfSy7dKfvnU0xPz+Mm4ryQY3hP4WOwXAGSZ4SaivpuZwWPWybuUrnQ18d1o62m5cOS
	uP2N21tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFx-00000008k9n-34SB;
	Tue, 08 Dec 2026 10:17:09 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasFo-00000008k71-1mYW
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 10:17:09 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 723A24E41908;
	Tue,  8 Dec 2026 10:16:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4513660259;
	Tue,  8 Dec 2026 10:16:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3F01A11EA0BDD;
	Tue, 08 Dec 2026 11:16:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725016; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dYS0NBTdG3v8kM1eDOaRfLVwtJJySUCnOKE1ia/YmSw=;
	b=z8Ht4RvjLfT6LaV9CgzKlGjNfJAlNz5kjeanoFiDsGJjYQ/azU4IrXSRRV9ffq/ZhAn2tI
	WgjmQvkaTNF1E7JJfII2ym+9Fq0YxhTzDm/+TBxMWJjhKobhZgt+lxB6BEwJzsPAq/z37c
	2DG75YJSahEAaOM6oDPYASuuKAXthQGgd1FZqbEWtw7njC7iOREDF3oriiYSsFcT8h+fZK
	giMfKytfARhPO4w1J275PInNxXrhiTuVcCEK4JNAwyKU7tNVk5UBzA7+sdwjufdOF2beah
	76fDFwJFY6176tjCWH+v33ZMw0Tw8IEa6bxGFbMmPcYFVq0iwEV82AV40QYeYg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Kees Cook <kees+treewide@kernel.org>,  Hui-Ping
 Chen <hpchen0nvt@gmail.com>,  linux-mtd@lists.infradead.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 10/10] mtd: rawnand: nuvoton: Store subpage buffer per
 NAND chip
In-Reply-To: <20261207133948.3527519-11-lee@kernel.org> (Lee Jones's message
	of "Mon, 7 Dec 2026 13:39:03 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-11-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:16:51 +0100
Message-ID: <87a4mg84bw.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021704_604320_FA600CAA 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTGVlLAoKT24gMDcvMTIvMjAyNiBhdCAxMzozOTowMyBHTVQsIExlZSBKb25lcyA8bGVlQGtl
cm5lbC5vcmc+IHdyb3RlOgoKPiBtYTM1X25hbmRfaHdlY2NfaW5pdCgpIGFsbG9jYXRlcyBhIHBh
Z2UgYnVmZmVyIHNpemVkIGZvciBlYWNoIGNoaXAncwo+IG10ZC0+d3JpdGVzaXplIGFuZCBzdG9y
ZXMgaXQgaW4gdGhlIHNpbmdsZSBjb250cm9sbGVyLXdpZGUgbmFuZC0+YnVmZmVyCj4gcG9pbnRl
ci4gIFdoZW4gbXVsdGlwbGUgY2hpcHMgd2l0aCBkaWZmZXJlbnQgcGFnZSBzaXplcyBhcmUgYXR0
YWNoZWQsCj4gdGhlIGxhdGVyIGFsbG9jYXRpb24gb3ZlcndyaXRlcyBuYW5kLT5idWZmZXIsIGNh
dXNpbmcgc3VicGFnZSB3cml0ZXMgb24KPiBhIGxhcmdlci1wYWdlIGNoaXAgdG8gb3ZlcmZsb3cg
dGhlIHNtYWxsZXIgYnVmZmVyLgo+Cj4gTW92ZSB0aGUgYnVmZmVyIHBvaW50ZXIgZnJvbSBzdHJ1
Y3QgbWEzNV9uYW5kX2luZm8gdG8gc3RydWN0Cj4gbWEzNV9uYW5kX2NoaXAgc28gZWFjaCBhdHRh
Y2hlZCBjaGlwIG93bnMgaXRzIG93biB3cml0ZXNpemUgYnVmZmVyLgo+Cj4gRml4ZXM6IDVhYmI1
ZDQxNGQ1NSAoIm10ZDogcmF3bmFuZDogbnV2b3RvbjogYWRkIG5ldyBkcml2ZXIgZm9yIHRoZSBO
dXZvdG9uIE1BMzUgU29DIikKPiBDbG9zZXM6IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9idWcvbGlu
dXgtYjg5M2JjMzctMzQ4Yi00N2FkLTlhN2UtNDAwYTM3MmM2OTY4Cj4gQ2M6IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgoK
TWF5IEkgc3VnZ2VzdCBrZWVwaW5nIGEgc2luZ2xlIGRyaXZlciBidWZmZXIgKGJlY2F1c2Ugb25s
eSBvbmUgY2FuIGJlCnVzZWQgYXQgYSB0aW1lKSBhbmQgcmVhbGxvY2F0aW5nIGl0IGR1cmluZyAt
PmF0dGFjaCgpIGlmIHRoZSBjaGlwCmdlb21ldHJ5IGlzIGJpZ2dlcj8gVGhpcyB3b3VsZCBzYXZl
IGEgZmV3IGtpQiBvZiBSQU0uCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBt
YWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1tdGQvCg==
