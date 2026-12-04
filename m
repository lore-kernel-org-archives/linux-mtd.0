Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79F8606A332
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NhMw1xGX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=08cE7kb0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lsbOnnYDsXu6GdD9PIMFQMqFPzXNqXrOZBPmJhfBK9w=; b=NhMw1xGX0iLH0PJzGphviOfxEs
	eJcNRGBdcbh/NddalV05vEm5nj5HzzhMMZ7NeO9qr7t2kBstGP00o9LXzCXqNAllyAk8GDQ1/REyF
	BjYL7XFSrRj3iClZmUAyhahc3lPBhwvA2r4IuzJX9RKxfuiiDxl1shgQ1fcH5XeLA6miCp3pbw7BR
	UC252adLdFnvAlVYoa8MhXKxWCqY6eeIbh6dfCfrHNXAuHr13vUidLqY0TV6UUmXZBf69/aB3qsPa
	BKAVZkGoriMALMsIKrTq0Wy3edHz4wS3V+0SP95r9eHZDsAIxj88153W8Zcg5I5P0tTVDT2blV5jV
	QVZkKqkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZate-00000001X7t-0bnk;
	Fri, 04 Dec 2026 21:32:50 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZata-00000001X7a-3rWH
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:32:48 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0A9C81A1938;
	Fri,  4 Dec 2026 21:32:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB941603C4;
	Fri,  4 Dec 2026 21:32:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8E55B11EA0CC9;
	Fri, 04 Dec 2026 22:32:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796419964; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=z6BmbOpDQcwLYY2/49ddf+ctl9pCYU7VTrpL+F6zGzk=;
	b=08cE7kb0PasC4KY5BJ6B+sq+xx6NqjgYSX7O4x4/Iw7Gyfb/Ku/5gfIXoaIVHblX03sY/Y
	JuLdXRr8D/4HsOzokB2KmX+1atI6eJeppI8BBA69EpQWZbGt4mRVz0GDP5smr9evNTYh3N
	3U8xgL0tBLKj3pCzxTxuOo49v+/VhbYyXQ+qhY4ApcmuM7MCCP5JlJBUj0+Y+ImSvkk70y
	hxwUV8HgslVTjmmr/UEDsm7ChXrULS4D3EmCWqW2DrS5UpjHkO7P0r5nEen9s4aHt2oKka
	+jsPLzowa5QZDgnLKZJZWicf7tW5oBRX2IiGdmedLd7m9epCq4kAWYIFLmvErg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
  linux-mtd@lists.infradead.org,  bcm-kernel-feedback-list@broadcom.com,
  David Regan <david.regan@broadcom.com>,  Richard Weinberger
 <richard@nod.at>,  Vignesh Raghavendra <vigneshr@ti.com>,  open list
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] mtd: nand: spi: fmsh: add FM25S01 support
In-Reply-To: <CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
	(Jie Feng's message of "Wed, 2 Dec 2026 17:39:16 +0800")
References: <20261201175120.3131416-1-florian.fainelli@broadcom.com>
	<CABOQOSVB6gDDLMfp8nyYpZjyib+ZtnBwKYZewX1OhD0H=OY4qQ@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 04 Dec 2026 22:32:41 +0100
Message-ID: <87a4mk68au.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133247_105458_6F81138E 
X-CRM114-Status: UNSURE (   7.11  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cj4gSW50ZXJlc3RpbmcsIEkgaGF2ZSB0aGUgc2FtZSBwYXRjaCwgYnl0ZSBmb3IgYnl0ZSBhdDoK
PiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1tdGQvMjAyNjExMjMxNjU3MDIuNjQxMjMw
LTEtaGpmMzEwOEBnbWFpbC5jb20vCgpTaW5jZSBJIHdhcyBoYXBweSB3aXRoIHRoZSBwYXRjaCBm
cm9tIEppZSBGZW5nIHRoYXQgd2FzIGVhcmxpZXIgaW4gbXkKbGlzdCAoaW4gb3JkZXIpLCBJIHRv
b2sgaGlzLCBidXQgdGhhbmtzIGEgbG90IGZvciB0aGUgY29udHJpYnV0aW9uIQoKQ2hlZXJzLApN
aXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
