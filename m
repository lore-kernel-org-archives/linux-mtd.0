Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F15606A684
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 14:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9f8orF+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tHwFU0zN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3pCMxnNRBYk/+Jq3U9D6W4cjTzGLYZvq/5NgfMCFL+c=; b=f9f8orF+kN3pjfSgXcieR9uaq8
	xUuZCxgGeRujY1eZ36CqSurCtOgBO//PBKG7IEIJPDsTXquLFA8jFeEaBi02yS9FhC69ktW6ozcOJ
	KhCtxdMOsApDPLhSW+n1msZScXmeZYDvivRYWZdNsaj+z9QCZZbDt8BM0LX3+efgpujAFLNZiRSra
	+IwyfLUU4pmh+C+21+VUbc3UpZUNEcfU+SAIP1jpJUbMnKjN+VFc1NV6mb3kbgrTCI+1VYS4GShMl
	hIM6GPqucsEe5Z8ZIADek0d16Q/doIGEgEEN8zBneL1auVYxKJ6HPh3EaHN0XqdQOnRGFs5MS3jYZ
	QuHVvPxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0rC-0000000Aqz0-0YLp;
	Tue, 22 Dec 2026 14:28:50 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0r7-0000000AqyW-3n7I
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 14:28:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 081EC1A1B9D;
	Tue, 22 Dec 2026 14:28:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CA727602E5;
	Tue, 22 Dec 2026 14:28:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BBA65103C103D;
	Tue, 22 Dec 2026 15:28:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797949718; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hAF9JqBoAvE8EHf5b4iuHY8vkqq9+116G47WeWC+3Qw=;
	b=tHwFU0zNld+Qjks1/6nI1FXifGgGfxAcz6xS5dcDhX5TsO7o/L9gLR/Bxnu0BvQktotEbN
	NknaheQ7OkvoKa6PuvpsOy73kEG6ZOxPO7DLDlxgGmhxdza/8xDhvq3Z+R7LxVNLWEuWz4
	KIbZvAPUFzDH8N6BZy/YZx+rfdIA+voHPPYp5C5a339ZMX3QBRvSswOmdkpBYjNaLRknJc
	6W3JihsggMvf96p0v+iDF4CEcSVwgf+Ux0NsKDo4xgb4yFt68yAl4OqhCgzxsyH8ZufSVh
	tycEYZYahurnlCBxU98JXFX4yZ3GfNToP6scbmwzhPy30Wt/bcNbGqTPvHjTXg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  "Pratyush Yadav" <pratyush@kernel.org>,  "Takahiro
 Kuwano" <takahiro.kuwano@infineon.com>,  <linux-mtd@lists.infradead.org>
Subject: Re: [GIT PULL] mtd: spi-nor: Changes for 7.5
In-Reply-To: <DNR6WWDCU67T.5SFMHBUW9IVX@kernel.org> (Michael Walle's message
	of "Tue, 22 Dec 2026 11:30:17 +0100")
References: <DNR6V6G1360F.YQPMXSQVIOF@kernel.org>
	<DNR6WWDCU67T.5SFMHBUW9IVX@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 15:28:35 +0100
Message-ID: <87h5g575kc.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_062846_100172_4CD2A2F7 
X-CRM114-Status: UNSURE (   7.26  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFlbCwKCk9uIDIyLzEyLzIwMjYgYXQgMTE6MzA6MTcgKzAxLCAiTWljaGFlbCBXYWxs
ZSIgPG13YWxsZUBrZXJuZWwub3JnPiB3cm90ZToKCj4gW0knbSBzb3JyeSwgSSBmb3Jnb3QgdGhl
IHN1YmplY3QuLl0KCldoYXQgc3ViamVjdCBkbyB5b3UgbWVhbj8gdGhlIGN1cnJlbnQgU3ViamVj
dDogaXMgZmluZS4KCkJUVyBwdWxsaW5nIHRoZSBsaW51eC1tdGQgcmVwb3NpdG9yeSB3aXRoIC0t
dGFncyB0ZWxscyBtZSB0aGF0IHRoZXJlIGlzCmluZGVlZCBhbiBlcnJvciBkdWUgdG8gdGhlIGZh
Y3QgdGhhdCB0aGlzIHdvdWxkIHNoYWRvdyBzcGktbm9yL2Zvci03LjQsCnNvIHRoYXQgcmVhbGx5
IG1lYW5zIEkgcHVsbGVkIHRoZSAibm90IHNvIGdvb2QiIHRhZyBiZWZvcmUgeW91IGZvcmNlCnB1
c2hlZCBhbmQgSSBkaWRuJ3Qgbm90aWNlLgoKTm8gcHJvYmxlbSBmb3IgdGhlIDcuNSB0YWcuCgo+
IFRoZSBmb2xsb3dpbmcgY2hhbmdlcyBzaW5jZSBjb21taXQgNzQ3NWVhOGI1ODYxNmIzM2MwNGFm
Yjk3NmNmMGZiYWFkOWRkNjNmYjoKPgo+ICAgTGludXggNy40LXJjMiAoMjAyNi0xMS0wOCAxNjoy
MjoyMCAtMDgwMCkKPgo+IGFyZSBhdmFpbGFibGUgaW4gdGhlIEdpdCByZXBvc2l0b3J5IGF0Ogo+
Cj4gICBnaXQ6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvbXRkL2xp
bnV4LmdpdAo+ICAgdGFncy9zcGktbm9yL2Zvci03LjUKClB1bGxlZCBpbnRvIG10ZC9uZXh0LCB0
aGFua3MhCgpNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
