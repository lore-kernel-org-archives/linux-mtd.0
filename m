Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE6A606A338
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kAi79WF8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IMMnQwyU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XjR+y1Mj5blcD6c4bEl8JEdcKm2bnf4umSN4T1OTicc=; b=kAi79WF8rQsYF8aySqJYHG+sPz
	6oth8Yh5SSfR51s9beUbHysonh+Ms7VfFHn6Y3LgyPXucrqLNsPhIOvX8j3Koq2N1L4HjhtH9NfaB
	EzEo2eqbQoTkUKLkoJKps7oJ482XLnQWFBD+y7AF5+61F/jCXHdp7yvkbMMPHCEM+kyrA4vFsvTbh
	vEdwLGDZeRePXbCnwHfHmIvKmvFxGsSz/RwvIb8V7RXT6oAqTSeX0xdrObSxB6/TzBPGMrzN/mZ7n
	3xYvV6qGgQMlj4d7xTrSyzTClKse3g6YrGzWi4cmhKcKpP1wZbo/qN5g71tizm7e7gKwD0d8mRF2c
	a2udhmPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMA-0000000Bhlb-3HnG;
	Wed, 09 Dec 2026 10:57:06 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFM8-0000000Bhkb-2Uei
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:57:05 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D841D1A19E2;
	Wed,  9 Dec 2026 10:57:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AA80E601DE;
	Wed,  9 Dec 2026 10:57:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 597BE11ED0A3E;
	Wed, 09 Dec 2026 11:56:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813821; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eoJh3FhSk45iihMP0x5az0ORCAOApSE9urzHYG4HXTM=;
	b=IMMnQwyU/nSGcqJqIsjJjQ8LxfrEFA5Ymk4vytUeGAgGUxG/XjJst6JuKLitQBUgR5XdR0
	1n4icuqcwhMXfY9wkygPDALUTtCK35+X8YzB7WHdVi0Ndg/zEmiCvTzjKN1WdILBtWSUOF
	O7hGt98N58maT38vJbyNkWjJSTRdUiNb95wP5akDYIaO944nSvg0Fpi598UaKwZrYme+hh
	xH7dIfXRVknr+SltvkWNygicf/09+pAtx+87kGf56dCODKLvDt37tXRunUmw/CcYAV4duZ
	X/LIabNjH/YMKX9LDhTaDLg6TNjwK7d2oMnpdG40mLBTCxuM0SX5pI4qYpx1Ww==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-r852-registration-unwind-v1-v2-1-dd0e9ccfe31d@gmail.com>
References: <20261204-submit-r852-registration-unwind-v1-v2-1-dd0e9ccfe31d@gmail.com>
Subject: Re: [PATCH v2] mtd: rawnand: r852: disable the engine when card
 registration fails
Message-Id: <179681381889.2410270.15797964450654720167.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:56:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025704_872540_1CC7D526 
X-CRM114-Status: UNSURE (   8.04  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAwNCBEZWMgMjAyNiAxNToyNjo1OCAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gcjg1Ml9yZWdpc3Rlcl9uYW5kX2RldmljZSgpIGVuYWJsZXMgdGhlIE5BTkQgZW5naW5lIGJl
Zm9yZSBzY2FubmluZyBhbmQKPiByZWdpc3RlcmluZyB0aGUgY2FyZC4gSWYgc21fcmVnaXN0ZXJf
ZGV2aWNlKCkgb3IgZGV2aWNlX2NyZWF0ZV9maWxlKCkKPiBmYWlscywgdGhlIGVycm9yIHBhdGgg
bGVhdmVzIHRoZSBlbmdpbmUgZW5hYmxlZCB3aGlsZSBjYXJkX3JlZ2lzdGVyZWQKPiByZW1haW5z
IGNsZWFyLgo+IAo+IEEgc3Vic2VxdWVudCByZW1vdmFsIHdvcmsgaXRlbSBzZWVzIG5vIHJlZ2lz
dGVyZWQgY2FyZCBhbmQgc2tpcHMKPiB1bnJlZ2lzdHJhdGlvbi4gVGhlIGRldmljZSByZW1vdmFs
IHBhdGggYWxzbyByZXR1cm5zIGltbWVkaWF0ZWx5IGZyb20KPiByODUyX3VucmVnaXN0ZXJfbmFu
ZF9kZXZpY2UoKSBpbiB0aGlzIHN0YXRlLCBzbyBuZWl0aGVyIHBhdGggZGlzYWJsZXMKPiB0aGUg
ZW5naW5lLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0g
bXRkOiByYXduYW5kOiByODUyOiBkaXNhYmxlIHRoZSBlbmdpbmUgd2hlbiBjYXJkIHJlZ2lzdHJh
dGlvbiBmYWlscwogICAgICBjb21taXQ6IDBmNWJkMzI2ZTdhZDBlMjNjMmE5NjgwNWM2YTY3Nzlk
MGFhOTUwOGMKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQg
YW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBj
b21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1
c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtbXRkLwo=
