Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9648606A334
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rRFH2dyr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=H4MABXfT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GUrAq5OC4T7CB00W6xVoE3xdOW4dtCuCeycCVqAM5mA=; b=rRFH2dyrxSH3BP6t1BCWN5nzi6
	Qb0AF89FENeZMTRU38o7008y6aRuAceSh08U/PArq4l8dJNuybnXdTlg4ncrAQxjyAUx7bBE2Xy48
	242tMjhhxo8XoFJF43Zzq6V3XYRc0TV79srr09VZlbxW3nZBhBm9akFMcQrGUR63m6rOVtZLEuJbV
	m62a/0XyathwcavBDNCBmp28VFgOJnJhQfW3xnZxvIMsCtBYM/9S+ptwaNsU/Y2Cqh8jRV/uaI8zO
	434thF2DTQ+rKtH/7BGAU+bL70Qq91470XrUHiJnHet96m+HVSHZN/pvz3hYshg6LV8yazBDbpxEK
	aMuD32kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cY-0000000GYY0-2WIH;
	Thu, 17 Dec 2026 11:26:02 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cU-0000000GYV0-2A7s
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:26:01 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 69BA7C072A0;
	Thu, 17 Dec 2026 11:26:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC97D604ED;
	Thu, 17 Dec 2026 11:25:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 652EC103C1F92;
	Thu, 17 Dec 2026 12:25:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506752; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+PajA1KYuqWWL9xk4LLzUcKJpMQEUp+YuvumBjf05+U=;
	b=H4MABXfT0ijTOEPFZBJE5oUnH1JGYQ/dfPswaHEqPjK590vM70sxqomGKttqrM+Tkg4vBs
	CUCUMDuLcc/+3wQ08+eAHBC/vVPZZCM5jENkh/pswnqizohN4pXCv0mcq4oqsF6WvNqF+5
	VcV3GaVjkPANVIQo510pg5rdOalrReGAip0YL4ZQ1xQ9v8jiJQiyHB1+RA+X9/HT8/oVbf
	jvsjjH1pToQ/rWZpD9UDmgbPe9vx+mleolBZ/OYgg4feKkYIuG6V/btyZnNtbJKgrjVDYq
	3hWQPkQEDzrDzsMicZfiQ9oiMlF9md0uIIyAM0vgV8Ul7LjfS22VQ3C0mBBH2A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, 
 Yuansheng Yang <0xbeac@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261214083424.3846701-1-0xbeac@gmail.com>
References: <20261214083424.3846701-1-0xbeac@gmail.com>
Subject: Re: [PATCH] mtd: nand: ecc-bch: Clear ctx.priv when freeing engine
 configuration
Message-Id: <179750675128.120437.13881658186275744766.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032600_776416_FCBACE80 
X-CRM114-Status: UNSURE (   6.93  )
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

T24gTW9uLCAxNCBEZWMgMjAyNiAxNjozNDoyNCArMDgwMCwgWXVhbnNoZW5nIFlhbmcgd3JvdGU6
Cj4gbmFuZF9lY2Nfc3dfYmNoX2luaXRfY3R4KCkgYXNzaWducyBlbmdpbmVfY29uZiB0byBuYW5k
LT5lY2MuY3R4LnByaXYgYW5kCj4gZnJlZXMgZW5naW5lX2NvbmYgYWxvbmcgd2l0aCBpdHMgaW50
ZXJuYWwgYnVmZmVycyBvbiBzdWJzZXF1ZW50IGZhaWx1cmVzCj4gKHN1Y2ggYXMgbmFuZF9lY2Nf
c3dfYmNoX2luaXQoKSBmYWlsdXJlIG9yIE9PQiBFQ0MgbGF5b3V0IG1pc21hdGNoKSwKPiBsZWF2
aW5nIG5hbmQtPmVjYy5jdHgucHJpdiBwb2ludGluZyB0byBmcmVlZCBtZW1vcnkuCj4gCj4gQ2Fs
bGVycyBzdWNoIGFzIHJhdyBOQU5EIGRyaXZlcnMgdGhhdCBpbnZva2UgbmFuZF9lY2Nfc3dfYmNo
X2NsZWFudXBfY3R4KCkKPiBvbiB0aGVpciBlcnJvciBwYXRoIHRoZW4gc2VlIGEgbm9uLU5VTEwg
bmFuZC0+ZWNjLmN0eC5wcml2IGFuZCB0cmlnZ2VyIGEKPiB1c2UtYWZ0ZXItZnJlZSBhbmQgZG91
YmxlLWZyZWUgYWNyb3NzIGVuZ2luZV9jb25mLCBiY2gsIHJlcV9jdHgsIGFuZCB0aGUKPiBzY3Jh
dGNoIGJ1ZmZlcnM6Cj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbmFuZC9uZXh0LCB0aGFua3MhCgpb
MS8xXSBtdGQ6IG5hbmQ6IGVjYy1iY2g6IENsZWFyIGN0eC5wcml2IHdoZW4gZnJlZWluZyBlbmdp
bmUgY29uZmlndXJhdGlvbgogICAgICBjb21taXQ6IDA5MzdmNGI2ZDE1MTg5OWI3MTEzOWZhY2Jj
MGNiMGMzZjQ0N2NjMWYKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51
eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyBy
b2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVRE
IGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtbXRkLwo=
