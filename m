Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28202606A332
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lXEfyScr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLYOYQXL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BQccJkfEYtnRTi3w3MraCVW8Ae4L6m9NzoTHC90MaR8=; b=lXEfyScrXVP4mgXF3EdmybAVHI
	CZc5Ry1yuCj+M1MXFDfJW5cSY97rYvwnLYSznaw8RsQUIce5CPgeKnqSzZF0NnyU8S9OVY2pO/wL6
	z7Gw9VJ2a4fpWvcEPNz+BfOvlfMPeCtPEpTPgKIMkSD4yaHTgWpmaVxCuanQ4CtOnH1DZwHx2b+pt
	Ykb7Oa/o8E3I8dMmfxB4W/ZjPsfI+aNWKenj8uid0/d8poArxw1C31lE38QaJPyJ4mGoDmfjHQj8g
	TqKpM+H2G6cxuDCvMrLi+Gm+ctlx/fsiPKk/bOuFF5T3rKvvYjbi86NV0OXEGo2HNBd7gy9k52Y6c
	+0UfIqyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaup-00000001XUx-3RTA;
	Fri, 04 Dec 2026 21:34:03 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaub-00000001XMs-31I2
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:58 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2EC5F1A1938;
	Fri,  4 Dec 2026 21:33:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 039CD603C4;
	Fri,  4 Dec 2026 21:33:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BEC8411EA1940;
	Fri, 04 Dec 2026 22:33:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420027; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=f+hP2skA/zPVEb7IAYyGV77NbGCX2VZpY6mDELI1NXU=;
	b=DLYOYQXLNL+AkEm/AM8pIK3N9/L+YYKLKpnkPhPOz3dQYmqcFeVT/WsmCG+/TsHEyGte7G
	W6gX0mNVdhAWdrHNEMrxOdffFD2oVOCn5rBwo3jMasEBWPaHGOghnIUYP/ChuODdmldap4
	fJsHZS25SG9lZFn9UfyqnKr0leajnxhTXzuM7wsTds7L2QBDZWYE9t4tsb35k5vNLsXJsJ
	fB3SENiaKkHk1GUZJZIdDC5TrNcByNQTQajRDSgb+ZJj0hTcSKkSXKTwalMBb/6S4keY2B
	ZovI0sTfj8HrU2mGkmPMAWB86eyOYHXrgBS0vWc1wXfFczLXeUInkLZ5xwiB7Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Stefan Agner <stefan@agner.ch>, Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, mehmet.fide@screeningeagle.com
In-Reply-To: <20261119131246.187406-1-mehmet.fide@gmail.com>
References: <20261119131246.187406-1-mehmet.fide@gmail.com>
Subject: Re: [PATCH v3 0/3] mtd: rawnand: vf610_nfc: fix the OOB of written
 pages and command timeouts
Message-Id: <179642002462.1379194.105234453667647447.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133353_064679_4AC3A9CE 
X-CRM114-Status: GOOD (  10.69  )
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

T24gVGh1LCAxOSBOb3YgMjAyNiAxNDoxMjo0MyArMDEwMCwgTWVobWV0IEZpZGUgd3JvdGU6Cj4g
RnJvbTogTWVobWV0IEZpZGUgPG1laG1ldC5maWRlQHNjcmVlbmluZ2VhZ2xlLmNvbT4KPiAKPiBU
aHJlZSBmaXhlcyBmb3IgdGhlIHZmNjEwX25mYyBkcml2ZXIuIEFsbCB0aHJlZSB3ZXJlIHBvaW50
ZWQgb3V0IGJ5Cj4gU2FzaGlrbywgb24gdGhlIGxhcmdlLU9PQiBzZXJpZXMgWzFdIGFuZCBvbiB2
MSBvZiB0aGlzIG9uZSBbMl0uCj4gCj4gMS8zOiB0aGUgRUNDIHBhZ2Ugd3JpdGUgdHJhbnNmZXJz
IHRoZSBzcGFyZSBhcmVhIG91dCBvZiB0aGUgY29udHJvbGxlcgo+IFNSQU0gYnV0IG5vdGhpbmcg
ZXZlciBwdXRzIGNoaXAtPm9vYl9wb2kgdGhlcmUsIHNvIGV2ZXJ5IHdyaXR0ZW4gcGFnZQo+IGdl
dHMgd2hhdGV2ZXIgdGhlIHByZXZpb3VzIHRyYW5zZmVyIGxlZnQgYmVoaW5kIGFzIGl0cyBPT0Iu
Cj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbmFuZC9uZXh0LCB0aGFua3MhCgpbMS8zXSBtdGQ6IHJh
d25hbmQ6IHZmNjEwX25mYzogd3JpdGUgdGhlIE9PQiBieXRlcyBvbiBwYWdlIHdyaXRlcwogICAg
ICBjb21taXQ6IDM5OTU0NTFhNzE4NjNlYTNmMzQ2YTI0MGNlODI2YTdkMGUwNTFjOGMKWzIvM10g
bXRkOiByYXduYW5kOiB2ZjYxMF9uZmM6IGtlZXAgYSB0aW1lZC1vdXQgY29tbWFuZCBmcm9tIGNv
bXBsZXRpbmcgdGhlIG5leHQgb25lCiAgICAgIGNvbW1pdDogY2ZkNGU1MWQwOGE3YjBkMWE2OWRl
YzJkMTNhNzYwMGI0MWRiMjA5NgpbMy8zXSBtdGQ6IHJhd25hbmQ6IHZmNjEwX25mYzogcmV0dXJu
IGFuIGVycm9yIHdoZW4gYSBjb21tYW5kIHRpbWVzIG91dAogICAgICBjb21taXQ6IGZiZDg3MTA0
NDc1MDFiYzE0MDQ2YWIyNTNiYjBiZmM4Zjk4ZGI0MDQKClBhdGNoZShzKSBzaG91bGQgYmUgYXZh
aWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAo
cHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMs
Ck1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
