Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D356606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DqJzYTUZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=abXspohr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AW+cg6dMW1gE1dvTGD3ftkcqv2o4R8HJIxiKqyC28Lo=; b=DqJzYTUZogAhR5OFkAFYKWEXvk
	R1R0Nejygjikswj6rx65Honz1jqaud2Vjwhvnx4nyu3c+TP2tLFEmtEbf+wfbSESSGp64/mqnlj4l
	M/CWxJI16gGIeZYrBCrCAxg6BX4Zg9fI62khTWuYWfDm+xRAqM/UaRvYpN3dXNquh5ySAVk6rvsml
	/DsLfw5GUcqSF7u403FLh1YzJcfUalcaVLjetqIuFV0igwQbsYwWY6ooHH8HufUmj6U570EpybOqe
	nHzMhmhcC3/DCZ8le6JYOgxUad2eBMn2LzAzP/PD+CM6DwgH9AtpS5NrGER6RkR+LDEtMavlMVlje
	tjfErKKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavR-00000001XpR-1oJs;
	Fri, 04 Dec 2026 21:34:41 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaum-00000001XSd-2eKg
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:14 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 25FDC1A1938;
	Fri,  4 Dec 2026 21:33:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E8BC0603C4;
	Fri,  4 Dec 2026 21:33:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8078011EA1870;
	Fri, 04 Dec 2026 22:33:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420038; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6Bl9ckZtREe1RH6jLBOgpkm9DosVd9r95j/SDqbnw+c=;
	b=abXspohrY/ttiEPxtmU11EKFT22SzEQlFs8j1QTgymWFa+xvco9nA52pH6LKNw6YUkAOMT
	Ul9jqWJPTtujij8Wb6tVjM5dh5sqE17vfbtdQlCvDUoEozUrlOXZsEm2xSnN3mF4311AL/
	m00ZeUZ8XH6qNeD8NOpEBAdGlEzwG9/3jW0Rkwm9BA7X/BssEwsgIdfZRiVFAlwwD8TG+Y
	G/0ySqml7XiXST2fcpGSTyynRTngix8Sq7LQY69Ffq7ktr+xM9DILRiWIMnQR3rrnzBjji
	T8VcFTKxUMAth0BfgeyhVM7iyCSwLXlAOVCIDg0lZP8YPi+MNuUQ6LRf/00sqA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Ho Jie Feng <hjf3108@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261123165702.641230-1-hjf3108@gmail.com>
References: <20261123165702.641230-1-hjf3108@gmail.com>
Subject: Re: [PATCH] mtd: spinand: fmsh: add support for FM25S01
Message-Id: <179642003640.1379194.98006364775263230.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133403_280473_21F13498 
X-CRM114-Status: UNSURE (   5.79  )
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

T24gVHVlLCAyNCBOb3YgMjAyNiAwMDo1NzowMSArMDgwMCwgSG8gSmllIEZlbmcgd3JvdGU6Cj4g
QWRkIHRoZSBvcmlnaW5hbCBGdWRhbk1pY3JvIEZNMjVTMDEgKDEgR2JpdCwgMjA0OCArIDEyOCBi
eXRlcyBwZXIgcGFnZSwKPiA2NCBwYWdlcyBwZXIgYmxvY2ssIDEtYml0IG9uLWRpZSBFQ0MgcGVy
IDUxMiBieXRlcykuCj4gCj4gCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0g
bXRkOiBzcGluYW5kOiBmbXNoOiBhZGQgc3VwcG9ydCBmb3IgRk0yNVMwMQogICAgICBjb21taXQ6
IDM5MGZkMmI4MzA0NGNkNDYyODA0OWEwOWZkYjgwZTk3Y2M2NDFmNGQKClBhdGNoZShzKSBzaG91
bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUg
bmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5k
IHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
