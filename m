Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC15E606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EHzz1WTQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SybybJqb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HT4vLJYa6PaNg2J0I6yAdvYKJmFP8q7OQ6yL86o9/ZM=; b=EHzz1WTQ59DU/2xbCaGqBkjCU/
	WG5nrzQQetr7mB+TJySwr5XRupNMI/c/9zjEXUtXJ6JBXo2a3HfOB61e/6MBGv7sNtOBmJD4EB3m5
	RT/nYRuzpRy3Ps1xi82o7RzJd3b+JP9j9Xg+PYHExe+9UG//IHB7cFFhfQIi3HsO5O9gUD8z0fksG
	VRSY9C9k6PL2KfRsx1pV+DMr/vfatYYGHc1ZY3fqd1CneQr3bzZKP8txfyFZesFn1J8WoB+hpLOpM
	9sZjzUfqkh0n84pL4XPrZLizoCi7PozXAkF6EAyfSlMwtnyyOwzr4JccC3giwDWMW6VrSSgNCxTqP
	6Yehqp8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbCI-00000001bIf-0VMD;
	Fri, 04 Dec 2026 21:52:12 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbBD-00000001awG-0Ubc
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:51:23 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B77754E418A5;
	Fri,  4 Dec 2026 21:50:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 63E766088C;
	Fri,  4 Dec 2026 21:50:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A2CF11EA17E9;
	Fri, 04 Dec 2026 22:50:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421054; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=P4s8iKDIDCWC1sjE7g0B/11hZU8M2zRtO8rL2HbV2pI=;
	b=SybybJqbITPnnrslHPDLmRE172nZbbvrWtmfbdGcUIfl7i2gnySGKsTrixu5++ZdCj4McU
	aovBsEe/culxjdlGgPYt9FaAw7dGc/EfOQArPfK8wQuNBToEANMxzgkyurXh+W+5xdQMo4
	YCiObHQ+751K+u97yhLTWi8rXw5KRsSshbMvrg8GqHFciA2V9n8HxbHX3Vc1mHqHSZfyB+
	sI7S+5WU8TtXUZFaAHrfYgTiVtBh7q97TzaE6D+xjyw9OZoblGN+e7dB2u3pxAh2Evs8ZF
	EWoilYFqmh59gsDe2NFa0UHtx/Al0BYpUnSH6w1thB9j2O5t7jaUL052+hDFnw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Rosen Penev <rosenp@gmail.com>, 
 Dmitry Antipov <dmantipov@yandex.ru>
Cc: linux-mtd@lists.infradead.org, lvc-project@linuxtesting.org
In-Reply-To: <20261203114300.1108693-1-dmantipov@yandex.ru>
References: <20261203114300.1108693-1-dmantipov@yandex.ru>
Subject: Re: [PATCH] mtd: sm_ftl: fix memory leak in sm_add_mtd()
Message-Id: <179642105313.1389060.3065922173174051507.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135116_297936_C83391D6 
X-CRM114-Status: UNSURE (   7.00  )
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

T24gVGh1LCAwMyBEZWMgMjAyNiAxNDo0MzowMCArMDMwMCwgRG1pdHJ5IEFudGlwb3Ygd3JvdGU6
Cj4gTG9jYWwgZnV6emluZyBoYXMgZm91bmQgdGhlIGZvbGxvd2luZyBtZW1vcnkgbGVhazoKPiAK
PiB1bnJlZmVyZW5jZWQgb2JqZWN0IDB4ZmZmZjg4ODAxNzU1ZjAwMCAoc2l6ZSAxMDI0KToKPiAg
IGNvbW0gInN3YXBwZXIvMCIsIHBpZCAxLCBqaWZmaWVzIDQyOTQ5Mzc4ODMKPiAgIGhleCBkdW1w
IChmaXJzdCAzMiBieXRlcyk6Cj4gICAgIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAw
IDAwIDAwIDAwIDAwIDAwICAuLi4uLi4uLi4uLi4uLi4uCj4gICAgIDAwIDAwIDAwIDAwIDAwIDAw
IDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwIDAwICAuLi4uLi4uLi4uLi4uLi4uCj4gICBiYWNr
dHJhY2UgKGNyYyA4NmYzMDNiMik6Cj4gICAgIF9fa21hbGxvY19jYWNoZV9ub3Byb2YrMHgxODkv
MHg0MDAKPiAgICAgc21fYWRkX210ZCsweDVlLzB4MWQ2MAo+ICAgICBibGt0cmFuc19ub3RpZnlf
YWRkKzB4OWYvMHhmMAo+ICAgICBhZGRfbXRkX2RldmljZSsweDExMjYvMHgxNjAwCj4gICAgIG10
ZF9kZXZpY2VfcGFyc2VfcmVnaXN0ZXIrMHg3YmQvMHhhZjAKPiAgICAgbXRkcmFtX2luaXRfZGV2
aWNlKzB4MjBjLzB4MmMwCj4gICAgIGluaXRfbXRkcmFtKzB4OWYvMHgxMjAKPiAgICAgZG9fb25l
X2luaXRjYWxsKzB4ZjUvMHg0ZjAKPiAgICAgZG9faW5pdGNhbGxfbGV2ZWwrMHhlYS8weDFjMAo+
ICAgICBkb19pbml0Y2FsbHMrMHg1OS8weGEwCj4gICAgIGtlcm5lbF9pbml0X2ZyZWVhYmxlKzB4
MWQ3LzB4MmUwCj4gICAgIGtlcm5lbF9pbml0KzB4MjIvMHgxZDAKPiAgICAgcmV0X2Zyb21fZm9y
aysweDIzMS8weDU5MAo+ICAgICByZXRfZnJvbV9mb3JrX2FzbSsweDFhLzB4MzAKPiAKPiBbLi4u
XQoKQXBwbGllZCB0byBtdGQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiBzbV9mdGw6IGZpeCBt
ZW1vcnkgbGVhayBpbiBzbV9hZGRfbXRkKCkKICAgICAgY29tbWl0OiA2Zjg2YTZiOGNkYTg5NDU3
ZDc5ZWM2YzdjYTk5NDMyYzE5NzI2M2Q1CgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBv
biBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVk
IHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hs
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
