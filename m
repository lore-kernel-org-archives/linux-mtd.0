Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E038606A332
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F+DW+huC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Me7EAwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y+G1hJg2cFtPVp3fmYFtinThpC9ufrsiFl8SBMbCBw0=; b=F+DW+huCDJEFem9v4Tp8vudiTh
	5jB0qPXTbBmi9Z/MR7CSrZR0N7fgD2bmMojqj5Z1CY8TDStrF0E5eT90ekhJNohGfZdSn99aDs75k
	+5ECwRY6ozC3qB/HpLS3Tz3LEqaTNENLrEZ+b0nIRu7hbkBIRkm5RRHyAQRsr/j5CXmTmPkEPN3y3
	KZT89gq4zT3BuGmDy0rNDLF98no8stMb+a3J/MQHGUrmMuhKTzu3cmrwbIoXzPXJc33OPuwf+kDwn
	ykqubRmeNqVtZvxVFXarQKH4/u0VwT4iqDGYrgocRVtCe/XFgollbgPFP7NMokxCT6JDLVngGPKdN
	3XMl6VMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauN-00000001XHZ-2uIw;
	Fri, 04 Dec 2026 21:33:35 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZau5-00000001XCc-1GrW
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:32 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 88AC1C026DC;
	Fri,  4 Dec 2026 21:33:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 87579603C4;
	Fri,  4 Dec 2026 21:33:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FDA811EA0CC9;
	Fri, 04 Dec 2026 22:33:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796419990; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xxq4b3OZEkzXQuLnq7zkKVTf6YxmcCoh0BTJ2//UCpc=;
	b=0Me7EAwzw4SSYyySgznl1xLTwIW5Dl/RYNHkaxMka4W7u5xP9BkiCSBZ6W5Xq0wivHAYsi
	vedlMfnPbQU4iKLJC2NKFcG8O6g2VM4xdKss1+SBTKrFPKzEd1pFCMtH9sgnCUPFAh9KJQ
	hdXr31Dy6euuRbQg1cvsRHSWVxWwZQ5tf1NplwXCqxU/oTVJoi52S9O+RfBmE0Djg2n1Z2
	ij0Eb1KVEDUFwr6lDtYCKDZPZhi0N4eO9yxHw8f86LtRLdKmmRxU+l3lmrnbjwcDoVpD2N
	tq+va5pwQnBY9oH7hm/N94qfTQJ3VxlS1W8k4IsjNb/RuAuGkY+NV5Q0hmfKlQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 David Woodhouse <dwmw2@infradead.org>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-nandsim-page-count-v1-v1-1-63e961cc1dcf@gmail.com>
References: <20261108-submit-nandsim-page-count-v1-v1-1-63e961cc1dcf@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: nandsim: reject unrepresentable page
 counts
Message-Id: <179641998838.1379194.108439945639181004.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133327_761864_CCF46C5A 
X-CRM114-Status: UNSURE (   9.24  )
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

T24gU3VuLCAwOCBOb3YgMjAyNiAxNTozOTo1MiAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gVGhlIHNpbXVsYXRvciBzdG9yZXMgaXRzIHRvdGFsIHBhZ2UgY291bnQgaW4gYW4gdW5zaWdu
ZWQgaW50IGFuZCB1c2VzCj4gc2lnbmVkIGludCBpbmRpY2VzIHRvIGluaXRpYWxpemUgYW5kIGZy
ZWUgdGhlIHBhZ2UgYXJyYXkuIEEgZGV2aWNlIHNpemUKPiBhY2NlcHRlZCBieSBvdmVycmlkZXNp
emUgY2FuIGV4Y2VlZCBib3RoIGxpbWl0cyBldmVuIHdoZW4gdGhlIGVyYXNlYmxvY2sKPiBjb3Vu
dCBpcyByZXByZXNlbnRhYmxlLiBJbiBwYXJ0aWN1bGFyLCBhIHBvd2VyLW9mLXR3byBwYWdlIGNv
dW50IGFib3ZlCj4gVUlOVF9NQVggdHJ1bmNhdGVzIHRvIHplcm8gYW5kIHJlYWNoZXMgYSB6ZXJv
LXNpemVkIGFsbG9jYXRpb24uCj4gCj4gUmVqZWN0IHBhZ2UgY291bnRzIGFib3ZlIElOVF9NQVgg
YmVmb3JlIGFsbG9jYXRpbmcgd2VhciBjb3VudGVycyBvciBwYWdlCj4gc3RvcmFnZS4gVGhpcyBw
cmVzZXJ2ZXMgdGhlIGZ1bGwgcGFnZSBjb3VudCBhbmQga2VlcHMgdGhlIHBhZ2UtYXJyYXkKPiBp
bmRpY2VzIHJlcHJlc2VudGFibGUsIHdoaWxlIHJlcG9ydGluZyBpbnZhbGlkIGdlb21ldHJ5IGFz
IC1FSU5WQUwuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbmFuZC9uZXh0LCB0aGFua3MhCgpbMS8x
XSBtdGQ6IHJhd25hbmQ6IG5hbmRzaW06IHJlamVjdCB1bnJlcHJlc2VudGFibGUgcGFnZSBjb3Vu
dHMKICAgICAgY29tbWl0OiBiMWQ3NTg2MDE0NDc2ZWUwMmZiYjI2NzdkNzVjMzc4ZWI2MGIwNDVh
CgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxs
IGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5z
IGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LW10ZC8K
