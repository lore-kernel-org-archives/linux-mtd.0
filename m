Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08C7606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xpHQ123g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FVGUOpO4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NAv6T5q6Y3hLtWTCbmV7eqBfV3GekpScqDboO45fKzM=; b=xpHQ123gdHxU63pkKoikKdE4/a
	srQF8844zN8MqhFvRu8LYRcvzw0L+JChfh3jV/vUcArrxGNtJjS09YCjC8SFlW5nXqnEfENhxhHL5
	u7AZgq71RZhv17MdxCfKZkclEYviBH19N0zjkMZCvDCwq2ehNNQlI2NDE6juMvlPR4HFlT2UeFwyI
	FumfPR9r2V97JldAiHnsBkLZ1IV4u4lN6lIEt6jAHeyGN5INovWWksI5cRYgk99mhb8lwBOh0Zigj
	HK9wOJf+RQX1YlQRaibu+pY3KBlsuqhySviKgDNZde5S+oSmCjMhAc7GqKO8k0L+k70q8AQQPoGT1
	h4nj8F0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Ot-0000000GWCx-1W0w;
	Thu, 17 Dec 2026 11:11:55 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Op-0000000GWBb-2oQ3
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:11:53 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2DDDFC072A2;
	Thu, 17 Dec 2026 11:12:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A561E604ED;
	Thu, 17 Dec 2026 11:11:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E9287103C1F6E;
	Thu, 17 Dec 2026 12:11:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505909; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uEbAUalh0GYF4g5wVcU+PbQEYEoLBaDoOXCB9vCGHuE=;
	b=FVGUOpO4DJO0Xt1znxYC5EasCEvF6cXOUNZMkOiV2plwzsKwfCHHLbKCAdFd/cl7yszwyb
	rzupRwTjkQpJq/t6go0lOrpsd9KzqmDZbAxxLLJv6YmbsE7t02ol4sstKevDT4L8xL0s8/
	8WL4G3Cb0NrdISIrHUd6Issr4CjzFKx0sN1ZMC3PsPWf1m7Y2sEl8kJjZAdBYDu9qo2Jwp
	BqUI4YQXFoax/Y63XC4WtpP1pmb+3SMcvoYElL1f4RNTJq1x/uyYJGMSx27EaHSAG5c2ZC
	hzP9B9KjtPIJ7lKeBNaawewZp9IhycHVjsgeT8P1a/4gNhQBUUna3UynernhcA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
References: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] mtd: spear_smi: initialize the wait queue before
 requesting the IRQ
Message-Id: <179750590561.94611.13142303744562305033.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:11:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031151_854003_698F2F4A 
X-CRM114-Status: UNSURE (   6.22  )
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

T24gU3VuLCAxMyBEZWMgMjAyNiAyMjozNzowMSArMDgwMCwgWXVhbmZ1IFhpZSB3cm90ZToKPiBk
ZXZtX3JlcXVlc3RfaXJxKCkgc3RhcnRzIHRoZSBpbnRlcnJ1cHQgYmVmb3JlIGNtZF9jb21wbGV0
ZSBpcwo+IGluaXRpYWxpemVkLCBzbyBhIHBlbmRpbmcgU01JIGludGVycnVwdCBsZWZ0IGJ5IHRo
ZSBib290bG9hZGVyIHJ1bnMKPiBzcGVhcl9zbWlfaW50X2hhbmRsZXIoKSBhbmQgd2FrZXMgYW4g
YWxsLXplcm8gd2FpdCBxdWV1ZS4gIEluaXRpYWxpemUKPiB0aGUgbXV0ZXgsIHdhaXQgcXVldWUg
YW5kIGhhcmR3YXJlIGJlZm9yZSByZXF1ZXN0aW5nIHRoZSBJUlEuCj4gCj4gCgpBcHBsaWVkIHRv
IG10ZC9uZXh0LCB0aGFua3MhCgpbMS8xXSBtdGQ6IHNwZWFyX3NtaTogaW5pdGlhbGl6ZSB0aGUg
d2FpdCBxdWV1ZSBiZWZvcmUgcmVxdWVzdGluZyB0aGUgSVJRCiAgICAgIGNvbW1pdDogNzE0NDc3
ZjYxMTlkZjU2M2QzMDVmNGUyMzFhMTJiZGE1ZTgxMmNiYgoKUGF0Y2hlKHMpIHNob3VsZCBiZSBh
dmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBS
IChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJk
cywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
