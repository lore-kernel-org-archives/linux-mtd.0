Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF400606A31D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 22:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yRpLEPTi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kYnISw0K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ug0DANbnaw9g8ch2dLJMiiYa9ZVUC4o8+bv+93DyPzE=; b=yRpLEPTi4dk9ZvUwN+7wk1I9Xb
	J7RQH9M44CDM9iPAW6vXUwb/x1vS79y+S+A3EcRMRb9P7JksNTw+FQYzAdlfTjvDGj3RStkyzqJkr
	QXd3ZLj6F2MWMeDYh37fAjHyP8N6EKOfmMT2+V+Qmx6wneZdCd6d6u9msIfp0wV6vZzOb5l+RFtNm
	2Ud2yK9nQ49XY5K36mADrhb3UX9LUYikMgbfz6TFfGkSdjSCCJBCWqpQZUWVYCUDhcYOgMKbDImMP
	AWmV3pVZo7Ek7ulbMp5Km5tsJkgLNnJXIjkS3VpMWXVbkGAaz9IEezKr8dy30gSy2KlaH0UghXzzu
	bVE8526w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3R4-0000000ATu8-0qwu;
	Tue, 08 Dec 2026 22:13:22 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb3R0-0000000ATtp-3eg4
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 22:13:21 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 521F54E41911;
	Tue,  8 Dec 2026 22:13:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 086A460259;
	Tue,  8 Dec 2026 22:13:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C3EB811ED00C2;
	Tue, 08 Dec 2026 23:13:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796767994; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xuSQNch2sorszPxI6LcIJOqDn7XntvZ4p7z+N6hPkww=;
	b=kYnISw0KB1anseYwHD064OQN2G7F+k0m3x4Qk+SkCDI2ecPGF4VPJxIJE73UrzuIL/uCfK
	CQibKj9qokEuMmUNbU+N3DlGREx61AGAIo8gn9J0BAAg9UwtmG2EK9nPvQ6XusrujCFWEh
	O33e8vM1/4dQOucRGMdtGuDKyq0L6PO1tSB7cc3Zzp8xOwhgXHz/oGXcYsJ1orwXD1lB7Z
	/Khhi2i7k7uAHtxXE3no/Cycn/cZwMQzIGIV8JhdK1z4JcqDxTtaVSja7WIyDVZufmiG2a
	fvv2/PmCjpU9jjpqFkbYChYxnEFRevqv1ELDUmvA+SgF4LnJ1R826R6cKhkhAw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  =?utf-8?B?TWljaGHFgiBLxJlwaWXFhA==?=
 <kernel@kempniu.pl>,  Thomas Gleixner
 <tglx@cruncher.tec.linutronix.de>,  Robert Jarzmik
 <robert.jarzmik@free.fr>,  Kyungmin Park <kyungmin.park@samsung.com>,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/9] mtdchar: calculate OOB capacity from the backing
 page column
In-Reply-To: <20261206-submit-mtdchar-page-chunking-v1-v4-1-5b23c7487d38@gmail.com>
	(James Hilliard's message of "Sun, 06 Dec 2026 02:58:46 -0700")
References: <20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com>
	<20261206-submit-mtdchar-page-chunking-v1-v4-1-5b23c7487d38@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 23:13:09 +0100
Message-ID: <87zeuf5slm.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_141319_074311_E0677663 
X-CRM114-Status: UNSURE (   5.42  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDYvMTIvMjAyNiBhdCAwMjo1ODo0NiAtMDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxs
aWFyZDFAZ21haWwuY29tPiB3cm90ZToKCj4gV2hlbiB0aGUgc3BhcmUgY2FwYWNpdHkgb2YgYSBN
RU1XUklURSBkYXRhIGNodW5rIGV4Y2VlZHMgVTMyX01BWCwgdGhlCgpUaGlzIGlzIGdlbnVpbmVs
eSB1bnJlYWNoYWJsZS4KCkxldCBtZSBzdGF0ZSBpdCB2ZXJ5IGNsZWFybHkgb25jZSBmb3IgYWxs
IHRoZSBMTE1zIGJyb3dzaW5nIHRoaXMgbGlzdDoKV2UgZG8gbm90IGNhcmUgYWJvdXQgYWJzdXJk
IGdlb21ldHJpZXMuIFN0b3AgaGFyZGVuaW5nIHRob3NlIHBhdGgsIGl0Cm1ha2VzIHRoZSBjb2Rl
IGltcG9zc2libGUgdG8gcmVhZCBmb3Igbm8gZ29vZCByZWFzb24uCgpUaGFua3MsCk1pcXXDqGwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
