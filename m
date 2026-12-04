Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7066606A686
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xmUWODpg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HY9KZY6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eS7I1a1jm+PhbgMxQnjOZ0gk6DJ59fnJk2elfn9i0QM=; b=xmUWODpgYgljXBC6BZsu3In5LP
	I90kajYLN6k/8NT9iHeBzxZe1PfyLk8WOKBz1b8yLeER8AIDoNOyPZnPmM2MUKKb1RMtPHJA/1CTw
	xNp5dvdGo++NeZx0/zzFSJ9QmYT0rRGYiTqI01w24Cu9vUq0ehGAHHFuh0PHEmsBzk0bCgNuQWTnm
	TvHw2abQIGy0ZBBMxtU644rbeSkhiWGiIHsN5WhzgxfZ/jmZtW8UZ6FE57vS6geC5C2vrZXZSZP8D
	sow8MehvOoA2TP5LpViQPA632/I9Zwrj3kuOewHOaWEnWaumOL2xT9KkmXSfVht1YIe46S+Ajp15Y
	VFc+aNMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaup-00000001XSI-1H2p;
	Fri, 04 Dec 2026 21:34:03 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauV-00000001XK0-2slP
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1F186C026DD;
	Fri,  4 Dec 2026 21:33:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1FD2D603C4;
	Fri,  4 Dec 2026 21:33:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9397811EA0CC9;
	Fri, 04 Dec 2026 22:33:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420021; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dWnPo7wzk6JzzikWA0eKIRtxMls8VfNl+nRbMUxee8w=;
	b=HY9KZY6KDtXSLaHyDUDIA+rQVFpSWA/piBTDvodmlCNNvpYJ+ezeiDy2G0bCl4D3dCh+Pq
	HWw2c8SYVVW0M18I0vvEP5CBkl27o31LHtjHghf/5lO4NeNvz8RaeInFhdxcE6OZEAbgue
	kJgJrBtbtCybVuLzUR0exAndAgcBBsDMeEgBkWsTvJ76aOot7FXGpXpCEO82GCve7kbE8G
	Las9dPqslTrBCR1yuHOesH8tFuh32SUbEJWwnRrVrKBp/dQWUw2UZ8RoagmGrMrAIh7KMo
	tJP9DK0IXlKBkDzqJo7+IOmkGCGLSC/oiEO5wKrmvd4oyAzDNDmSC+YEsAz4BQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261108-submit-r852-smartmedia-attach-v1-v1-0-56d08c0571a2@gmail.com>
References: <20261108-submit-r852-smartmedia-attach-v1-v1-0-56d08c0571a2@gmail.com>
Subject: Re: [PATCH 0/4] mtd: rawnand: restore SmartMedia setup in r852
Message-Id: <179642001918.1379194.7886280145645539511.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133343_943660_D74CDB20 
X-CRM114-Status: UNSURE (   7.99  )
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

T24gU3VuLCAwOCBOb3YgMjAyNiAxODoyOToxOSAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gcjg1MiBpbnN0YWxscyBpdHMgb3duIE5BTkQgY29udHJvbGxlciwgYnV0IHRoZSBzaGFyZWQg
U21hcnRNZWRpYSBzZXR1cCBpcwo+IHN0aWxsIGF0dGFjaGVkIHRvIHRoZSB1bnVzZWQgbGVnYWN5
IGR1bW15IGNvbnRyb2xsZXIuIFJ1biB0aGF0IHNldHVwIGZyb20KPiByODUyJ3MgYXR0YWNoX2No
aXAgY2FsbGJhY2sgc28gdGhlIG1lZGlhLXNwZWNpZmljIE9PQiBsYXlvdXQsIGJhZC1ibG9jawo+
IGhhbmRsaW5nIGFuZCBwYWdlLXNpemUgY2hlY2tzIHRha2UgZWZmZWN0LiBSZXN0b3JlIHRoZSBo
YXJkd2FyZS1FQ0MKPiBkZWZhdWx0IGR1cmluZyBwcm9iZSBzbyB0aGUgUENJIHBhdGggc2VsZWN0
cyBhIHZhbGlkIGVuZ2luZSB3aXRob3V0IGEKPiBOQU5EIGRldmljZS10cmVlIG5vZGUuCj4gCj4g
Wy4uLl0KCkFwcGxpZWQgdG8gbmFuZC9uZXh0LCB0aGFua3MhCgpbMS80XSBtdGQ6IHJhd25hbmQ6
IHNtX2NvbW1vbjogcmVzdG9yZSB0aGUgZmlyc3QgRUNDIHJlZ2lvbiBvZmZzZXQKICAgICAgY29t
bWl0OiA5NDdjNDY4ZTAwZWVjODYyY2NjY2QwZGQ2N2NhYmM5YmJkNjg2NDU4ClsyLzRdIG10ZDog
cmF3bmFuZDogc21fY29tbW9uOiBhdm9pZCByZWN1cnNpdmUgbG9ja2luZyB3aGVuIG1hcmtpbmcg
YmFkIGJsb2NrcwogICAgICBjb21taXQ6IGY3ZTAwZDNmNGE5ODRkNzA2YTcwODhiMGU1NDc2OGY2
ZmJkMGQ5YjQKWzMvNF0gbXRkOiByYXduYW5kOiByODUyOiB1c2UgdGhlIHN0YW5kYXJkIE9PQiB3
cml0ZSBvcGVyYXRpb24KICAgICAgY29tbWl0OiBkOGJkZWY4MDY2MjI4NmM1ZGQ3ZGIyYjYwODU4
M2JiZmQxOTUzYzRkCls0LzRdIG10ZDogcmF3bmFuZDogcjg1MjogcmVzdG9yZSBTbWFydE1lZGlh
IGFuZCBFQ0MgaW5pdGlhbGl6YXRpb24KICAgICAgY29tbWl0OiBjZmIyZDhiOGNjNmZhNTc3ZmYw
ZmY1NWY2MDY0YzU1OTJiNWY0YjUyCgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBt
dGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRo
YXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
