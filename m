Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4F2606A32F
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ltvwZhYp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tAMeNKyl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dhlYvQlTYAhsQQeBV9GiQAD74prHHn2VoYTWIUJIvYc=; b=ltvwZhYpD9wLL+1yrzvuD3TkHr
	motiun+/sNBEmb+/TBBH142KBImuYCBN3VYvWdslUNvzQ1Z9ex2yD/9F5pjnGPFDtXBkpHIhq1gDw
	szSvUEBC7e7qa4rZt/zArYAT7/w8Ko6aW406H2cT1lIEhPPyl1SRpaJHeWj+szWFx580vGoXtdPcl
	9+HTJeJ5G3k60tpRTxN/81D7gZ6AM9Xj9Gt0SntDzP6ukU5q9GJCvGJHZ3tS/Lexko8mEoC4P341c
	IMmoSKutG/oDaNX8cw2LYPXL+V9KtR4z1MbwyA/qGQu0aSj9jzLM5RFRpw+7A4rfTmXjT+uNrUEMj
	Q7aO5qvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauf-00000001XOe-44Eg;
	Fri, 04 Dec 2026 21:33:53 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauF-00000001XDB-3kii
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:45 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 647141A1938;
	Fri,  4 Dec 2026 21:33:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 39DAF603C4;
	Fri,  4 Dec 2026 21:33:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 513F211EA1940;
	Fri, 04 Dec 2026 22:33:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420001; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WXi24WzL4V6PpHEGe2Ff3EONxkQ5o7qmUcOtMlzezrs=;
	b=tAMeNKylTZqc3qB5FMqOL4ReN8tadUeK9ikqOT6JpckEfeh9OM8H4F5IktwF/wHyobJ0nv
	4tU2z/xmvMbWPF42hgXqXhDaL9k1ysf54zV4uncaB0R8o0a1jiUtuZQzGPboth9kwZuMwn
	Ojumc1NEmQitiOHSkDnb5+NXgM/zfNKQvt4TxItKs62JSkTEERI8Ew8j1uGIAaiNk4ZWHc
	3rU032pVxXc32fLaTO9vPxk8iYyQFOFZ81p8okKDaMCHJ2bhlJ3p8pwQAlXmqtgnHs09ZL
	6DJ1HvJfjK6LSOL/TcACUFTr7FOHUoH5cIJL++++BRXUtpCPrmiy7fTSI495Wg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-macronix-otp-errors-v1-v1-1-8f64a2ad5a10@gmail.com>
References: <20261108-submit-macronix-otp-errors-v1-v1-1-8f64a2ad5a10@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: macronix: preserve OTP operation errors
Message-Id: <179641999999.1379194.902507985222096265.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133328_971946_3472C7D7 
X-CRM114-Status: UNSURE (   8.80  )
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

T24gU3VuLCAwOCBOb3YgMjAyNiAxNTozMzowNCAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gVGhlIE9UUCByZWFkL3dyaXRlIGhlbHBlciByZXBsYWNlcyB0aGUgcmVzdWx0IG9mIGVuYWJs
aW5nIE9UUCBtb2RlIG9yCj4gdHJhbnNmZXJyaW5nIGRhdGEgd2l0aCB0aGUgcmVzdWx0IG9mIGRp
c2FibGluZyBPVFAgbW9kZS4gU3VjY2Vzc2Z1bCBjbGVhbnVwCj4gdGhlcmVmb3JlIGhpZGVzIGFu
IGVhcmxpZXIgZmFpbHVyZS4gVGhlIHJlYWQgd3JhcHBlciBjYW4gcmVwb3J0IGFuIGVtcHR5Cj4g
dHJhbnNmZXIgaW5zdGVhZCBvZiB0aGUgZXJyb3IsIHdoaWxlIHRoZSB3cml0ZSB3cmFwcGVyIGNv
bnZlcnRzIGl0IHRvCj4gLUVOT1NQQyBiZWNhdXNlIG5vIGJ5dGVzIHdlcmUgcmVwb3J0ZWQuCj4g
Cj4gS2VlcCB0aGUgb3BlcmF0aW9uIHJlc3VsdCBhbmQgdGhlIGNsZWFudXAgcmVzdWx0IHNlcGFy
YXRlbHkuIFJldHVybiB0aGUKPiBvcmlnaW5hbCBlcnJvciB3aGVuIGFuIG9wZXJhdGlvbiBmYWls
cywgb3IgdGhlIGNsZWFudXAgZXJyb3Igd2hlbiB0aGUKPiBvcGVyYXRpb24gc3VjY2VlZGVkLiBT
dGlsbCBhdHRlbXB0IHRvIGRpc2FibGUgT1RQIG1vZGUgYWZ0ZXIgYW4gZW5hYmxlCj4gZmFpbHVy
ZSwgc2luY2UgdGhlIGZhaWxlZCBjb21tYW5kIG1heSBhbHJlYWR5IGhhdmUgY2hhbmdlZCB0aGUg
ZGV2aWNlLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0g
bXRkOiByYXduYW5kOiBtYWNyb25peDogcHJlc2VydmUgT1RQIG9wZXJhdGlvbiBlcnJvcnMKICAg
ICAgY29tbWl0OiBmMzc4ZjJhMWQ4ZGFjMzViOWYzM2FhMjUwN2Q0ODc1ZDQzNjRkZDZhCgpQYXRj
aGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBh
cnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRo
ZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
