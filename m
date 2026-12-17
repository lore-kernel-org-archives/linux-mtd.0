Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC6C606A336
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAnLDpw0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xkdE/wP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HuIf5kbn95usBf+/BYE9YZvPDZy4P63hYPZY6G9L0ic=; b=sAnLDpw0BzQP5hf61NUrjfmh5c
	Ner1ilDHV8TRrqnksisrpczTBwpnFrEoEa38IBIWQjWGxp9Mxgl8IBhkDrJ5pDivF0lnUGpGxahzF
	0urtPUD3Y46VYZfHpP3oFayN67g9pyPZ6TFo9UyDPtNwSUeCwhvjyZCQyuL+91B2mi0vupqerqjlw
	Ykz/0IMViE1rRzghTJuy7nnWW5cYtdocaPBVuqvNKZLFXJouSN50waFJugc4VBhWCJloO8l4pgLFP
	kTpWC5aQErHNpKxkeMheWli7/45nODbY5QZq4jRP8ntM9IcTAyOUX6zdFxdZ+1tU0FMLlVXEAQ8Gl
	TElGGyag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cz-0000000GYsU-25V4;
	Thu, 17 Dec 2026 11:26:29 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9ck-0000000GYhF-2hiC
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:26:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 149974E419DA;
	Thu, 17 Dec 2026 11:26:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC4A9604ED;
	Thu, 17 Dec 2026 11:26:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 72840103C1F09;
	Thu, 17 Dec 2026 12:26:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506771; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=how/q0nHjWAlwOPm5hD7zu59YDXVYX0d6ZNVKbf+ELc=;
	b=xkdE/wP/mvNTavlQOlS1PKKGUtfqoo6SIN0gRNfsi25avo7lMPgCG8jDkGZSUIPPJPeG8M
	SP+LkyqiElUDsygiKxEcQklo6qSJlcYCUWUriszR9kiWqCAN9vye4qbsdiH6ISHsJmQ1zE
	7lHRI6q+Sr3S4RUW7L4dfwjIdCHN1Rbrxo9t+o+vodyH7+Sni7jC5BopGiclbo3kK6G27m
	7NCbzGX/sa/pf9d6ToiDo/FuwdVItsZF53UicygIlloecLkpp+Rd9KrMG6YzGH71LYRpog
	eSRITmISJKBIPPVOtMvkNSBrl8H2PwNMwmffF1vsnI5iDOS57mw076ti2vOauw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
Subject: Re: [PATCH v5 0/5] mtd: rawnand: cadence/nuvoton: Misc fixes
Message-Id: <179750676730.120437.1951807613057850477.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032626_331607_70619245 
X-CRM114-Status: UNSURE (   6.31  )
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

T24gV2VkLCAxNiBEZWMgMjAyNiAxMDo1ODoyNSArMDEwMCwgTWlxdWVsIFJheW5hbCB3cm90ZToK
PiBTbWFsbCBzZXJpZXMgZml4aW5nIGEgcmVwb3J0IGRhdGluZyBmcm9tIFNlcHRlbWJlciBvbiB0
aGUgQ2FkZW5jZQo+IGNvbnRyb2xsZXIuCj4gCj4gCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhh
bmtzIQoKWzEvNV0gbXRkOiByYXduYW5kOiBjYWRlbmNlOiBGaXggRE1BIGRldmljZSBkZXJlZmVy
ZW5jZSB3aGVuIERNQSBpcyBkaXNhYmxlZAogICAgICBjb21taXQ6IDk2ODY0NGJjMDUyMGY3MjRh
YWI1MGQ1YjRhMmFjZDM5NGI3YmY5NmUKWzIvNV0gbXRkOiByYXduYW5kOiBjYWRlbmNlOiBPbmx5
IGNvcHkgdGhlIGRlbGl2ZXJlZCBPT0IgYnl0ZXMKICAgICAgY29tbWl0OiA3Y2RiOTc4ZjM0Mjhi
ZTEyNWY3YzRlNzQxYTYzOWM1NTI5NzlmYTI4ClszLzVdIG10ZDogcmF3bmFuZDogY2FkZW5jZTog
U2l6ZSB0aGUgYm91bmNlIGJ1ZmZlciBjb3JyZWN0bHkKICAgICAgY29tbWl0OiA4YzllNjEzN2I4
NDg3MGZjYzI5YTdmNzAyYTY4ZDczODVlYzVjNWI4Cls0LzVdIG10ZDogcmF3bmFuZDogY2FkZW5j
ZTogU2NhbiBhbGwgY2hpcHMgYmVmb3JlIHJlZ2lzdGVyaW5nIHRoZW0KICAgICAgY29tbWl0OiAy
YTMwZmY0NzlkMDI4ZTI2MDM3NDU5ZWZjZGUyOGIyMzZiNjYyZDZmCls1LzVdIG10ZDogcmF3bmFu
ZDogbnV2b3RvbjogU2NhbiBhbGwgY2hpcHMgYmVmb3JlIHJlZ2lzdGVyaW5nIHRoZW0KICAgICAg
Y29tbWl0OiBiYjk3MWIwNDNjODEwN2VjMmMzMWIxODgxNjE2MTk1ZWM1MjBhMDFjCgpQYXRjaGUo
cykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQg
b2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4p
LgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlz
dApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
