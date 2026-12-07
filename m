Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DCA606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 08:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zpQLKxxG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xwrVnNHy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wgJX3NpLKPWsYDDaAK8pbJHJNPtlR9nO09kRQkbnKO4=; b=zpQLKxxGiiJ7rEgKekVJ2F0sy7
	F5dBYu58qhyFYCqCkGH4bsYgYgamj0IKUgLjH+Ig5rFtmI8QI3HfFqqSMlKCzAnw5bLWWXkkoVfF4
	jtKt4NzGSdA+RUjBtZcX2rX7018U2wydsqBqAb7wtukBlhVygnqA14yEQcolhY+DiEPrjvq3x4FJx
	A2ZjNHPs+dTbkAffosItGHCvqQ1oRYLPTqWb95Kfu+c98xRBLU3OnXZpIWXXO68sN05WDj/DnDUKJ
	gR+D/p3RaNvLfZZJk1Crsy+i6y2OVp02qlwUtMavc2BMoNwmfeg8QD5kQCBpKdb+JAzodVhXBZIBw
	FGj6zddA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU5D-00000004v00-3kX2;
	Mon, 07 Dec 2026 08:28:27 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaU55-00000004uwA-3veE
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 08:28:26 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 926954E418EC;
	Mon,  7 Dec 2026 08:28:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 557D1602E2;
	Mon,  7 Dec 2026 08:28:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5202911EA1719;
	Mon, 07 Dec 2026 09:28:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796632093; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=58ZxzB8r6kvdIGlKkfFoiwPKqqixIZ8+OcSQX4u8Lwk=;
	b=xwrVnNHytpdmysWQ0IrzjaefLKAsDNhgKNbP9OX0yAZngI7g94aqEzu5XykwV1PA84ftqQ
	cWgUi/HrD4Z8Hl4BbFX07btBj7apfxf9TFnsQ6nOkY7Rk2/HCdzgbz8h1hnv4p14NA6UU4
	jV0Q7dLDL8SxDUbRnuGOvtucg5E9ZmuKWLzj/B8qANxkz0MOzy/W63AJ9EDZeK1Yq/sgRQ
	5/9k90lw4dR3f2l8egOwVSqfsXGOsgErnvGE+qSQWLT4Xxg86ItBAhfUNTefAc9Pxtkti0
	KN2YrAMOweRZID9kr+cx6j6fIaSl5fXirvQu9MRkcLQE2tGNUSN/gTG6xQGebA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Pratyush Yadav" <pratyush@kernel.org>,  "Takahiro
 Kuwano" <takahiro.kuwano@infineon.com>,  "Pawel Zalewski"
 <pzalewski@thegoodpenguin.co.uk>,  <linux-mtd@lists.infradead.org>,
  <linux-kernel@vger.kernel.org>,  Uwe =?utf-8?Q?Kleine-K=C3=B6nig?=
 <u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v2 00/10] mtd: use desginated initializers in
 *_device_id arrays
In-Reply-To: <DNECQL9PIP32.12J7AOB7WS4LO@kernel.org> (Michael Walle's message
	of "Mon, 07 Dec 2026 09:19:30 +0100")
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
	<179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
	<DNECQL9PIP32.12J7AOB7WS4LO@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 07 Dec 2026 09:28:09 +0100
Message-ID: <878q21bili.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_002820_137803_DC02531F 
X-CRM114-Status: UNSURE (   4.67  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjAyNiBhdCAwOToxOTozMCArMDEsICJNaWNoYWVsIFdhbGxlIiA8bXdhbGxlQGtl
cm5lbC5vcmc+IHdyb3RlOgoKPiBPbiBGcmkgRGVjIDQsIDIwMjYgYXQgMTA6NTAgUE0gQ0VULCBN
aXF1ZWwgUmF5bmFsIHdyb3RlOgo+PiBbMDIvMTBdIG10ZDogc3BpLW5vcjogVXNlIG5hbWVkIGlu
aXRpYWxpemVycyBmb3Igc3BpX2RldmljZV9pZAo+PiAgICAgICAgIGNvbW1pdDogMTg0MjJmMmQx
MWY5MDYxYWE3YzljN2VjZDBmOWMyZGY0MWJhOWEzMwo+Cj4gQWN0dWFsbHksIEkgZGlkbid0IHdh
bnQgdG8gcGljayB0aGF0IG9uZS4KCkFoLCBzb3JyeSwgSSdsbCBkcm9wIGl0LgoKVGhhbmtzLApN
aXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
