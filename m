Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FF0606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NtGQ4OEJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2bC/Azcy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1WYDHDkdurJIIhFM8Hs/mfndXchEuxY+cydZTz4zQCE=; b=NtGQ4OEJGI7u1fIdlsETz5oIzw
	9e/ltaRT0iWsPxQNRHpoUmsn/ptQKO9Z4zl3BvnXeUpwg9k91GeN7itMJehQo1UeWqIkk/wbpQE4W
	BmM9Y8SoJ32oMiNe2t0beUXrf628QpkTsa8gdBZotMZeGDp/6eT5zMykndE+glw0k+8oB91T3roCK
	ZFf7RMyu21EWQzj/UWXiDdFITVISNcmUoIGTmEMvGiQ470eeCq+mNJiMAtClWt2X0YqbuNO5hb4NA
	QXbU9lMx+6f2MI9UCrgqdQufaBQFdkwpKRSJUru6c4lKogL5yRHc97wKgKB0f8Ycr0MRWQX7KNMzz
	E6mQMEtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbB5-00000001aru-2eis;
	Fri, 04 Dec 2026 21:50:51 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAZ-00000001ahr-1wsU
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:50:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D7BAFC026E0;
	Fri,  4 Dec 2026 21:50:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D750F603C4;
	Fri,  4 Dec 2026 21:50:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 68A7011EA17E9;
	Fri, 04 Dec 2026 22:50:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421013; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UF+QaG4qmCFopWDk3Lo3kdwk14SdcIeC+abl4F3laRI=;
	b=2bC/AzcyR4RlHU1ow1xxofv/NmoGaTr5pDtx399sKRa/THJnzrKHbWZiSAVo4eIj5jysb6
	EoUHcS8Z7+hKUabVl8iPdRnTyDW8jRVF6fxADXXXJmhPLEY0CfFiGryDMYeJxXERQFV2s5
	ZAZKfIQWcW2glZshdTIJgoqXNsH4LKiXrmQJkXVVLXZXLEvBXI3/ozlusB8WqgiY2+aaPF
	T4He3nx5yH3PUXMlfrQKhFvsbEnabF3O9PyToTBkswRUX6tCF6CsgtK14X702lSvznUluN
	4BuhAa80Qtg2foEq2eRC5dnNKfFh0nPk+fgLz+9GML2R7ML/EiV/vRO9JhNK5w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Julius Bairaktaris <julius@bairaktaris.de>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129212242.3471386-1-julius@bairaktaris.de>
References: <20261129212242.3471386-1-julius@bairaktaris.de>
Subject: Re: [PATCH] mtd: concat: include <linux/mtd/mtd.h>
Message-Id: <179642101219.1389060.9504767364065073956.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135026_817192_AB88505A 
X-CRM114-Status: UNSURE (   7.08  )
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

T24gU3VuLCAyOSBOb3YgMjAyNiAyMjoyMjo0MiArMDEwMCwgSnVsaXVzIEJhaXJha3RhcmlzIHdy
b3RlOgo+IFNpbmNlIGNvbW1pdCA1OTUwOWRhMGNiNTEgKCJtdGQ6IE1vdmUgc3RydWN0IG10ZF9j
b25jYXQgZGVmaW5pdGlvbiB0bwo+IGhlYWRlciBmaWxlIiksIDxsaW51eC9tdGQvY29uY2F0Lmg+
IGVtYmVkcyBhIHN0cnVjdCBtdGRfaW5mbyBpbiBzdHJ1Y3QKPiBtdGRfY29uY2F0LCBhbmQgaXRz
IGRlY2xhcmF0aW9ucyB1c2UgYm9vbCwgYnV0IHRoZSBoZWFkZXIgaW5jbHVkZXMKPiBub3RoaW5n
LiBJdCBidWlsZHMgb25seSBhZnRlciA8bGludXgvbXRkL210ZC5oPiBoYXMgYmVlbiBpbmNsdWRl
ZDsgYQo+IGZpbGUgdGhhdCBpbmNsdWRlcyBjb25jYXQuaCBmaXJzdCBmYWlscyB3aXRoCj4gCj4g
ICBpbmNsdWRlL2xpbnV4L210ZC9jb25jYXQuaDoxOToyNTogZXJyb3I6IGZpZWxkICdtdGQnIGhh
cyBpbmNvbXBsZXRlIHR5cGUKPiAKPiBbLi4uXQoKQXBwbGllZCB0byBtdGQvbmV4dCwgdGhhbmtz
IQoKWzEvMV0gbXRkOiBjb25jYXQ6IGluY2x1ZGUgPGxpbnV4L210ZC9tdGQuaD4KICAgICAgY29t
bWl0OiAzNDYxNzQ1ZDk4MDAzNWFiOGY5M2QyYWVmYWZiNGFmOTQyYWM1MWM1CgpQYXRjaGUocykg
c2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2Yg
dGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoK
S2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
