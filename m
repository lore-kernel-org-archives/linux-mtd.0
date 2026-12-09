Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1ED606A335
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YovmSa37;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y4m1CWTx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W6ki8D9SJOaDEBIO0BDvSr2SRM3nt7DWAaVcziILPjA=; b=YovmSa37Xhs+jcYwN7BKNWZnpz
	0rJ9sgmAgrdfMuTw+ErDpjQmr2Zc3iNDjOj1sxAUGJD9Kvm9DGR22jcrNxtw+YKcSpkDxdc2uqM9S
	6zwQHDOAzA3CigpxEgfiwLwY2RtTrvY+zbpmgB1K0XTsmzU8Zurybgtr60xHvKnznLSt72qf/8smV
	eTQDRN2fECIT6/Sq2DnSE18JlfXSmrv1/JUpqPc8H05T8x6puyfQB4te13PrGEA94wajLK7TMKTBM
	qxW2w6T0KuWbEA8C80Ei4SOYH7AoxW4b9ByB7IHCSR9jWUmLfS7N8FKB/Zs8HzwV7k8FktF7JsZWq
	8PA2RqPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMI-0000000Bhqr-2pAF;
	Wed, 09 Dec 2026 10:57:14 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFME-0000000Bhmz-3KFS
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:57:13 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 45F7CC08CA3;
	Wed,  9 Dec 2026 10:57:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3DEC7601DE;
	Wed,  9 Dec 2026 10:57:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE40911ED0A32;
	Wed, 09 Dec 2026 11:57:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813828; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mF1HOQFCDCzCLCxiSBDEBLH9hfWljJwY+18T3l7gmdg=;
	b=y4m1CWTxwEwNveq6QbgIqJT6P2PWjkYKM8VUaFc2d35dKnvYJUyZ9HjRBNEQ6S9lfX5nag
	OKwSkbsFqIFJBERKcYJtXN3rUuwMdcQazsO/W4UVZp1F6rem9KXn7B4ClxAjcV2gB4WF1g
	V+tUdpn2vgm+vhxvQaUDz5Jc2xPV9hhcOSW/FvyiFxJK9/pIce2dYTGMxabL6DuIlZHDzM
	+CLZH30oiISVeR7LeGea2PjJW++nUOQ5aHrBV4op3+vLO6xVF8ydazSvw7kBFEpq8Mt/47
	NAQaaMiZ/nxcafEPLHpq1tighlkmmpuD7bbwy9z4S1s9a5GbOoM/uEu1u9XQEw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, Rosen Penev <rosenp@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261206044122.306763-1-rosenp@gmail.com>
References: <20261206044122.306763-1-rosenp@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: ndfc: correct ECC errors in Smart Media
 byte order
Message-Id: <179681382658.2410270.4421987539826284454.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025712_634307_B3737DD2 
X-CRM114-Status: GOOD (  11.53  )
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

T24gU2F0LCAwNSBEZWMgMjAyNiAyMDo0MToyMiAtMDgwMCwgUm9zZW4gUGVuZXYgd3JvdGU6Cj4g
VGhlIE5ERkMgY2FsY3VsYXRlcyBpdHMgRUNDIGluIFNtYXJ0IE1lZGlhIGJ5dGUgb3JkZXIsIGFu
ZCBzaW5jZSBjb21taXQKPiA0MThiMmU1NmI4YTYgKCJbTVREXSBOQU5EOiB1c2UgU21hcnRNZWRp
YSBFQ0MgYnl0ZSBvcmRlciBmb3IgbmRmYyIpIHRoZQo+IGRyaXZlciBzZWxlY3RzIE1URF9OQU5E
X0VDQ19TTUMgKG5vdyBNVERfTkFORF9FQ0NfU1dfSEFNTUlOR19TTUMpIHNvIHRoZQo+IHNvZnR3
YXJlIEhhbW1pbmcgY29kZSBjb3JyZWN0cyBlcnJvcnMgaW4gdGhhdCBvcmRlci4KPiAKPiBDb21t
aXQgMzA5NjAwYzE0ZTM2ICgibXRkOiByYXduYW5kOiBBbGxvdyBzZWxlY3Rpb24gb2YgRUNDIGJ5
dGUgb3JkZXJpbmcKPiBhdCBydW50aW1lIikgcmVwbGFjZWQgdGhlIGNvbXBpbGUgdGltZSBvcHRp
b24gd2l0aCB0aGUKPiBOQU5EX0VDQ19TT0ZUX0hBTU1JTkdfU01fT1JERVIgZmxhZywgYnV0IHNl
dHMgdGhhdCBmbGFnIG9ubHkgZm9yIHRoZQo+IHNvZnR3YXJlIEVDQyBlbmdpbmUuIFRoZSBOREZD
IHVzZXMgdGhlIG9uLWhvc3QgZW5naW5lLCBzbwo+IHJhd25hbmRfc3dfaGFtbWluZ19jb3JyZWN0
KCkgaGFzIGNvcnJlY3RlZCBpdHMgZXJyb3JzIGluIHRoZSByZWd1bGFyCj4gYnl0ZSBvcmRlciBz
aW5jZSB0aGVuLiBUaGF0IHN3YXBzIHRoZSB0d28gbmliYmxlcyBvZiB0aGUgZmF1bHR5IGJ5dGUK
PiBhZGRyZXNzIHdpdGhpbiBlYWNoIDI1Ni1ieXRlIHN0ZXA6IGEgc2luZ2xlIGJpdCBlcnJvciBh
dCBieXRlIDB4MDEgb2YgYQo+IHN0ZXAgaXMgImNvcnJlY3RlZCIgYnkgZmxpcHBpbmcgdGhlIHNh
bWUgYml0IGF0IGJ5dGUgMHgxMC4gVGhlIHJlYWQKPiBzdWNjZWVkcyBhbmQgcmVwb3J0cyBjb3Jy
ZWN0ZWQgYml0ZmxpcHMsIGJ1dCB0aGUgZGF0YSBub3cgaGFzIHR3byBiYWQKPiBiaXRzIGluc3Rl
YWQgb2Ygb25lLiBVQkkgdGhlbiBzY3J1YnMgdGhlIGJsb2NrIGFuZCB3cml0ZXMgdGhlIGRhbWFn
ZWQKPiBkYXRhIGJhY2sgd2l0aCBhIHZhbGlkIEVDQy4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBu
YW5kL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogcmF3bmFuZDogbmRmYzogY29ycmVjdCBFQ0Mg
ZXJyb3JzIGluIFNtYXJ0IE1lZGlhIGJ5dGUgb3JkZXIKICAgICAgY29tbWl0OiBmMTkyMzM4YmVh
NjQ5ZTBlYjA4MDI1ZmEyYjQxZTUzOGQ4YWUxMjc2CgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWls
YWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHBy
b3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApN
aXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
