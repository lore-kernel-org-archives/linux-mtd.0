Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695C4606A68C
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qhWP72IN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hfA/dXUM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1iHrm9383BNkCuso6rblnZkCaxWjReR7C8YFZ6Ol4dI=; b=qhWP72INrws4qF3Uk8t3EBgLEq
	qUKaEc9mTGSp0rx0TDyY+FU778LRG7eYYAHFpRqiq3zrgas0pPqrSWAEOUdP3wyiHd5NxYE6cwAoa
	yP4O2P/oDBHrBiKnn5txejZ5Qt7h56/aLa1lcPWUnutrOk3CFc8BV3Yw8PJAb0MnzysZdTn1KXPtL
	NeU/0UhAxgiEOUFn4CNM8qnSwzQD8QOjke/Uhz8qksVJTSJRrEiZ3sNocrXXmIoPrWjk6Z7bUkj0/
	s1L8x1Pl5VPIZVs4ntzehe6nLtDmhRDkuIBPsTRKpO7A6yUvr0hKcGVK9mIb6Fb11h1jD1K7241bh
	cVGAGOYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx3-0000000AN9e-3IUx;
	Tue, 22 Dec 2026 10:18:37 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx1-0000000AN8c-3oAK
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:18:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2B542C0729D;
	Tue, 22 Dec 2026 10:18:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C49F9602E5;
	Tue, 22 Dec 2026 10:18:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42E49103C1A89;
	Tue, 22 Dec 2026 11:18:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797934713; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FS7a3iU/WTm/Rpya9pLUhv/jaGO/HERpbyK46t7jEwU=;
	b=hfA/dXUMoqf4SAzBnhYwLHy4ZKbIAMKRioMhBfIjwgxKiWXNbUKXG8q6xFQJVDXFZgXnPj
	zu6R6jMt+z6vxprHolkVFrH0mUl0pl78zm+jugXNp1/jge7X0eiRJWVFKKPl7UnBr8m3kv
	NEE0ap5Kk4DBOwxT2W1Yo5nsCJVGzeeIBjpFkXlMa+dnHfeeANsg2e2OaHKnmHmF3RGSoW
	JW93w9hQ7PKra0UmYR5akSkp6QPTruinHRWj8wrZtQQWg1Bp29UR8UfTwCQws/lYxvrZxb
	jj+MeYnFiPs6EuvmY4/9xe9UFdCWcPfoZQdh6kABmRSJN6zI24nnWCPn5oeSLw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,  Liu Chao
 <liuc63@xiaopeng.com>
Subject: Re: [PATCH 2/2] mtd: rawnand: nuvoton: reject invalid BCH error
 addresses
In-Reply-To: <20261222100116.76262-3-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Tue, 22 Dec 2026 18:01:16 +0800")
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
	<20261222100116.76262-3-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 11:18:30 +0100
Message-ID: <87fqvp8vpl.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_021836_093933_3F198A06 
X-CRM114-Status: UNSURE (   8.73  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjIvMTIvMjAyNiBhdCAxODowMToxNiArMDgsIEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3Bl
bmcuY29tPiB3cm90ZToKCj4gbWEzNV9uZmlfY29ycmVjdCgpIHRha2VzIHRoZSBlcnJvciBieXRl
IGFkZHJlc3Mgc3RyYWlnaHQgZnJvbSB0aGUKPiBjb250cm9sbGVyIChOQU5ERUNDRUF4ICYgMHgw
N2ZmLCB1cCB0byAyMDQ3KSBhbmQgb25seSBjbGFzc2lmaWVzIGl0IGJ5Cj4gcG9zaXRpb24uICBB
biBhZGRyZXNzIGluIHRoZSBwYWRkaW5nIGJldHdlZW4gdGhlIHRocmVlIHJlZHVuZGFuY3kgYnl0
ZXMKPiBhbmQgdGhlIHBhcml0eSBjb2RlLCBvciBhdCBvciBwYXN0IGVjYy5zaXplICsgcGFkZGlu
Z19sZW4sIGlzIG5vdCBhCj4gYnl0ZSBvZiB0aGUgY29kZXdvcmQsIHlldCB0aGUgY29kZSBzdGls
bCBmb2xkcyBpdCBpbnRvIHRoZSBwYXJpdHkKPiBvZmZzZXQgYmVsb3c6CgpCZWNhdXNlIHRoZSBj
b250cm9sbGVyIGlzIHRydXN0d29ydGh5LgoKSWYgeW91IGZhY2UgYSByZWFsIHdvcmxkIHByb2Js
ZW0sIHRoZW4gd2UgY2FuIGZpeCBpdC4gQnV0IHRoYXQgaXMgbm90IGEKcmVhbCBwcm9ibGVtLgoK
VGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
