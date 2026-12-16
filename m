Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3283606A336
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 15:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t3iZRHIX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T1zrT8BR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RRJTr3/2ppIfStVp/QyPYGhty0KdS25sTNyMykGn7cA=; b=t3iZRHIXJsD8pgmr3y329QuWXI
	u041N1igqxnxfkzJqBHlbNf82WlQN+LYEmijs93L0tNkFSjmbGHFCGfdlmg5Gvv225qe36zSwI3Qi
	WNPMhKbTvns2MDa9gHJ1Fs0G6sAxM4g4Ybd6Nu424FVm4KN6/MBPKjsYEkzXFQt/AT7RJrC33m0TL
	lL05eAGhIIxB2F9lhNYScoWSUwdEzwWs33dEKuo+he5Upu0jC4xdYfY7POnOAkGtOM0Wd05D894Rg
	t5h28OsBaNAHjr2WOunl9ai3NE5VvYimyf5Dd0KvY9xuJvxYjV1jlTpqF9S9Kd444R6pcsKcfzF0n
	bhx/iStg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqj0-0000000EA7d-108f;
	Wed, 16 Dec 2026 15:15:26 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqix-0000000EA70-1DJd
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 15:15:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A7C644E419E4;
	Wed, 16 Dec 2026 15:15:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7D57960887;
	Wed, 16 Dec 2026 15:15:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 30667103C1F46;
	Wed, 16 Dec 2026 16:15:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797434121; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3J5v27AAHtVv7RBILG1DXich5UKFJ7xo/IlEM0uVtAw=;
	b=T1zrT8BReJZaRMgvzNgwM6uBQCJErO4Akl5EgctZFx2EkYcgtGAKM0GcSJ+UqyDzzj0azz
	GEmF+biWe1Mf3GiOjmnco3WZ0Op4c07X+qlTsvPTvFo1xoA+b9RtxvTE7hvbOJMSN1k2dz
	aBaykQyj+2Ir/bxfKb4GIXdNRAR8bEEstwio1KhdFPEwNwTljC98Ua/bhYgG2O85XlxuSO
	KbdY6GX/dzf0cmy0amXQVR7l9qwxdHTkSH0pon+glx/oTbRuJ9rW4T7gTvZq2y2jhal0Ul
	HcgfLD8RNq49Od9uYNdEAhhtW6ZMAocWoWlzBQLptTtj1mmX/SwUE6HOV3r5fg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Tudor Ambarus <tudor.ambarus@linaro.org>,
  teng.wu@gigadevice.com
Subject: Re: [PATCH 0/3] mtd: spinand: gigadevice: fix GD5F1GM9 continuous
 read support
In-Reply-To: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com> (Teng Wu's message
	of "Tue, 15 Dec 2026 16:43:17 +0800")
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:15:18 +0100
Message-ID: <874icd8dfd.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_071523_467065_AC81DC53 
X-CRM114-Status: UNSURE (   8.54  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gVGVuZywKClRoYW5rcyBmb3IgdGhlIHNlcmllcy4KCk9uIDE1LzEyLzIwMjYgYXQgMTY6
NDM6MTcgKzA4LCBUZW5nIFd1IDxnaWdhZGV2aWNlMjAyNUBnbWFpbC5jb20+IHdyb3RlOgoKPiBU
aGlzIHNlcmllcyBmb2xsb3dzIHVwIG9uIGNvbW1pdCA0OWI5MjU0MjE3MDQgKCJtdGQ6IHNwaW5h
bmQ6Cj4gZ2lnYWRldmljZTogQWRkIGNvbnRpbnVvdXMgcmVhZCBzdXBwb3J0IikuIE15IGVhcmxp
ZXIgdGVzdGluZyBkaWQgbm90Cj4gYWRlcXVhdGVseSBjb3ZlciBjb250aW51b3VzIHJlYWQgcGF0
aHMgYW5kIGJpdGZsaXAgaW5qZWN0aW9uOyB3aGlsZQo+IHJlLXRlc3RpbmcgR0Q1RjFHTTlVRSBt
b3JlIHRob3JvdWdobHkgd2l0aCB0aGUgbXRkLXV0aWxzIGNvbnQtcmVhZCB0b29scwo+IChuYW5k
ZHVtcCAtQywgZmxhc2hfc3BlZWQgLUMsIGFuZCBuYW5kYml0ZXJycyAtaSAtYyksIEkgZm91bmQg
YW5kIGZpeGVkCj4gdGhyZWUgaXNzdWVzOgoKSSBhbSB0aHJpbGxlZCB0byBrbm93IHRoZXNlIHdl
cmUgaGVscGZ1bC4KCj4gLSBQYXRjaCAxIGZpeGVzIGNvbnRpbnVvdXMgcmVhZCBFQ0Mgc3RhdHVz
IHJlcG9ydGluZyBieSBxdWVyeWluZyA3Q2gKPiAgIGRpcmVjdGx5IChDMGggb25seSByZWZsZWN0
cyB0aGUgbGFzdCBwYWdlKSBhbmQgZGVjb2RpbmcgaXRzIDQtYml0Cj4gICBzdGF0dXMgY29kZSBh
Y2NvcmRpbmcgdG8gZGF0YXNoZWV0IFRhYmxlIDE4Lgo+IC0gUGF0Y2ggMiBhZGRzIGRlZGljYXRl
ZCBDb250aW51b3VzIFJlYWQgTW9kZSAxIChOUj0wLCBDUkRDPTApIGNhY2hlCj4gICByZWFkIG9w
IHZhcmlhbnRzIHZpYSBTUElOQU5EX0lORk9fT1BfVkFSSUFOVFNfV0lUSF9DT05UKCkgc28gdGhl
Cj4gICBkdW1teSBjeWNsZXMgbWF0Y2ggdGhlIGRhdGFzaGVldCBhbmQgZWxpbWluYXRlIHRoZSAy
LWJ5dGUgcXVhZCByZWFkCj4gICBzaGlmdC4KCkFoIGdyZWF0LCBzbyBHaWdhZGV2aWNlIGFuZCBX
aW5ib25kIGRvIGhhdmUgYSBzaW1pbGFyIHBhdHRlcm4sIEknbSBoYXBweQp0byBrbm93IHRoYXQg
YWxsIHRoaXMgaW5mcmFzdHJ1Y3R1cmUgd2lsbCBiZSByZXVzZWQuCgpUaGFua3MhCk1pcXXDqGwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpM
aW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
