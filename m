Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763EF606A33C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=noquA5mw;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=oMJBx32Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Fgyzrr46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rReMsMVa4VtCpXkcCkqu1ANUFqc7xSSluxMwyZkBuME=; b=noquA5mwefDTeoWRSkUTAIFq6x
	irewccCEMhfXP7YH//RN0RiJp8QGDuqkU3w2G/Hm+RlPV+7m2GItCAe0bI/i4fmMSXX0PoDn2qotM
	Ji4R2GAm+tF9mFgqlFx7OXHKK0i1gY8AoWnh7I7C8MClzvURDnM/LUwsbsWNHFSjTkOUIKpQN7U5l
	LLAaGMgT0UGx5Ft8tTv5MHFm5TZsSjsqMdX/X/gUBok7uToDW7HtwOnOkPRDyEeXO7nQcCCw9PPOS
	VvZBIv6xslbewijDjafQaxp6mLZisJNrI5WcqX3aVweYP6YZ//dimm/ngJe3DJcrYaCwiB+rk4zWq
	mlw5Gr6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavG-00000001Xp1-0Jfn;
	Fri, 04 Dec 2026 21:34:30 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauz-00000001XXb-0Eru
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=miOF897h3agBTp5srEn+QIdh5xzvAxAECqdHqOog2NI=; b=oMJBx32Yt8tJ0BaoHDNgWw+2TD
	4EXTyt2si4gfy/dmLfKE8eFPNjFALINFk/S9F4p+DnQMRUSoFJAfGGvS6RJzh3Bu3orxt35opwmym
	jSF1NHDxXttzoc48VWGKfJUaLy9+Xr5w1wKgx8LV++etJASF2Sdmt3Cc6Yp98Xw7Dyv8+Aaev/DNj
	4qJ8l4t8DcntIBfQi7+1e1mJEo0BiyIf4CBSnVLXMkYyUlSP5PlQrifU1RVGdQOl5sz9cH40hsFNW
	s4FUrYTEwTx0Uw4IQifYEiN5o5ZD1hd3HnU4ulLRYV1bvPowYxTUs3HCk/laF5eNuIFeTZRdIM77V
	LA8YDUCg==;
Received: from smtpout-04.galae.net ([185.171.202.116])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauu-0000000Eo8Q-3lrW
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C1462C026E0;
	Fri,  4 Dec 2026 21:34:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C0EC0603C4;
	Fri,  4 Dec 2026 21:34:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4126011EA18B6;
	Fri, 04 Dec 2026 22:34:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420047; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=miOF897h3agBTp5srEn+QIdh5xzvAxAECqdHqOog2NI=;
	b=Fgyzrr46Yy3rX9/5y6YdWrYio+YzfYvPOCz5sbDPuXRe1hcaz791W9u16AijsT+zi9zX4h
	N454liiuxQYT0PJppIdX/c86KFAwWtGkIPBTgZivwc5PBXXbeZb8RoJ3Jdy29z18zfAi4c
	swKAe3a5vb5+SBBaETF6OCvSmdiragSUd6hfEerj8gKdOL326z718jpmUrFkFjK8cJ/c9O
	8KsE+BtQF+ld1DBwmR7lyKu8bzWzfYjAmdBW15kGdnVOgqpfD4rGWG8Yx/8MyCrcC06b8/
	jLNgCYPK9E/LZMWfVLBpEc0KS44jbDkd3+oaM5rEzeFQHofG84U7TUE+JoFMvQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Cong Nguyen <congnt264@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129171353.476707-1-congnt264@gmail.com>
References: <20261129171353.476707-1-congnt264@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: ndfc: clean up the NAND chip if
 registration fails
Message-Id: <179642004611.1379194.17415758995871613837.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213409_959822_F8855428 
X-CRM114-Status: UNSURE (   8.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

T24gTW9uLCAzMCBOb3YgMjAyNiAwMDoxMzo1MyArMDcwMCwgQ29uZyBOZ3V5ZW4gd3JvdGU6Cj4g
SWYgbXRkX2RldmljZV9yZWdpc3RlcigpIGZhaWxzIGluIG5kZmNfY2hpcF9pbml0KCksIHRoZSBw
cm9iZSBmYWlscyBhbmQKPiBuZGZjX3JlbW92ZSgpIG5ldmVyIHJ1bnMsIHNvIG5vdGhpbmcgY2Fs
bHMgbmFuZF9jbGVhbnVwKCkgZm9yIHRoZSBjaGlwCj4gdGhhdCBuYW5kX3NjYW4oKSBzZXQgdXAu
Cj4gCj4gQ2FsbCBuYW5kX2NsZWFudXAoKSB3aGVuIG10ZF9kZXZpY2VfcmVnaXN0ZXIoKSBmYWls
cy4KPiAKPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEKClsxLzFdIG10
ZDogcmF3bmFuZDogbmRmYzogY2xlYW4gdXAgdGhlIE5BTkQgY2hpcCBpZiByZWdpc3RyYXRpb24g
ZmFpbHMKICAgICAgY29tbWl0OiA3OTkzY2EwMzhiZGE3NDY4NjgxOTMwNDZlZGIxMWMxOGUyYTA3
YWFhCgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3
aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxh
aW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9u
IG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LW10ZC8K
