Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C23606A329
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 16:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tJf/UvL7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ijX5Sj00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ziu0OZM3rNnItgLEXym0Y5VzLYgQ1+cGnpExLf4nfAg=; b=tJf/UvL7ugptw0/r812CfRCl4x
	utfp0AgmkyhL7NQsI1JkKUM4ZT4TL6p3haV8AjlFJ35MSlSjMggBgjdKDvhmZuHhcWej0cqgyoTnO
	HCw+p3Wk3w6BQbwh8Kkl0xxxkGwKoca1qs+ShHwYHPUPsRM0KGgZemFnITJvDrGC38KJJdCrSfRqA
	EWiVvwghg0QEqIEY5CwHzHE7KNIOrkMyWmbjZqJ5OAMhZvbhwcz9aJKCXc64/Z3RQmkazvsWkFEZf
	zbLn3eSJ1hLg4BATW/9o6hRnk6nTGe3XzFo1ONwTgaOg5Y8QbNHn1Y1iOJZ2Rz0Vriu7CSKtrrKI1
	ljnnNh3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgrE-0000000Fvdy-0Gfu;
	Thu, 10 Dec 2026 16:19:00 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgrA-0000000FvcI-1O3D
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 16:18:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CC1C01A1A25;
	Thu, 10 Dec 2026 16:18:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FF0E60861;
	Thu, 10 Dec 2026 16:18:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D5BC511ED1246;
	Thu, 10 Dec 2026 17:18:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796919528; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Moexxxpi4BDAZroXmIQ/7yh7bRZsQX3+h5Hlfss3R4k=;
	b=ijX5Sj005gKeD4pRrepBuevp3zlkjfiA+lbF+yGHlw+cyMOrDlueGUc/KZ56hGlhJJ/bwO
	6FPs+0APXMgB+4gPub2PYYsyVpyN0WvnSVxJad7YnNgthXgJ05fxXJDU8ZnvzRihHiQekS
	aGXI7st16sklG38v9SQQS9I2lixxLFS7juRky/Buw9CTmukjCkQIuxdVO4Ed5ehZnkTIVf
	2iu8gEavWhFcVvj43AO4HjtV3JYtw/Tw+yNprOK4nvYs4AkLZPjavdO6BOzkwwiHptsLBh
	fHC+mONSliOcIf9zs1RK2IhLyn5o6XsmyMTirzDvs6HUEhFag+Qo2mkQL1Sa3Q==
Message-ID: <3884399f7311a308f861f66a920bc0e44b52b640.camel@bootlin.com>
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: sashiko-reviews@lists.linux.dev, Pratyush Yadav <pratyush@kernel.org>, 
 Michael Walle <mwalle@kernel.org>, Takahiro Kuwano
 <takahiro.kuwano@infineon.com>, Miquel Raynal	 <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Nuno =?ISO-8859-1?Q?S=E1?= <nuno.sa@analog.com>, 
	linux-mtd@lists.infradead.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, 	gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com, Cheng Ming Lin
 <linchengming884@gmail.com>
Date: Thu, 10 Dec 2026 17:18:40 +0100
In-Reply-To: <sashiko-outbox-260820@kernel.org>
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
	 <sashiko-outbox-260820@kernel.org>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_081856_503751_1BC5B5A5 
X-CRM114-Status: UNSURE (   8.99  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU2FzaGlrbywKClsuLi5dCgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IERvZXMgY2hlY2tpbmcg
c2ZkcF9oZWFkZXItPm1pbm9yIDwgU0ZEUF9KRVNEMjE2Q19NSU5PUiBzaWxlbnRseSBkcm9wIG9j
dGFsCj4gcGFnZSBwcm9ncmFtIHN1cHBvcnQgb24gSkVTRDIxNkMgYW5kIEpFU0QyMTZEIGZsYXNo
ZXM/Cj4gCj4gVW5kZXIgSkVTRDIxNiwgdGhlIHRvcC1sZXZlbCBTRkRQIGhlYWRlciBtaW5vciBy
ZXZpc2lvbiBzdGF5ZWQgYXQgMHgwNgo+IHRocm91Z2ggSkVTRDIxNkMgYW5kIEpFU0QyMTZEIGJl
Y2F1c2UgdGhlIHRvcC1sZXZlbCBoZWFkZXIgZm9ybWF0IGRpZCBub3QKPiBjaGFuZ2UuwqAgT25s
eSB0aGUgQkZQVCBwYXJhbWV0ZXIgaGVhZGVyIG1pbm9yIHJldmlzaW9uIHdhcyBidW1wZWQgdG8g
MHgwNwo+ICh3aXRoIGl0cyBsZW5ndGggZXh0ZW5kZWQgZnJvbSAxNiB0byAyMCBEV09SRHMpLgo+
IAo+IFNwZWMtY29tcGxpYW50IEpFU0QyMTZDL0Qgb2N0YWwgZmxhc2hlcyBzdWNoIGFzIHRoZSBJ
U1NJIElTMjVXWDAxRyByZXBvcnQKPiBzZmRwX2hlYWRlci0+bWlub3IgPT0gMHgwNiwgc28gNiA8
IDcgZXZhbHVhdGVzIHRydWUgYW5kIHNraXBzIHRoZSAxLTEtOCBhbmQKPiAxLTgtOCBwYWdlIHBy
b2dyYW0gYml0cywgcmVncmVzc2luZyBjb21taXQgNjhkNzExNWQ3N2E4ICgibXRkOiBzcGktbm9y
OiBzZmRwOgo+IGdldCB0aGUgMS0xLTggYW5kIDEtOC04IHBhZ2UgcHJvZ3JhbXMgZnJvbSA0QkFJ
VCIpLgo+IAo+IEdhdGluZyBvbiB0aGUgc2VsZWN0ZWQgYmZwdF9oZWFkZXIgZnJvbSBzcGlfbm9y
X3BhcnNlX3NmZHAoKSBpbnN0ZWFkICh2aWEKPiBiZnB0X2hlYWRlci0+bWlub3IgPCBTRkRQX0pF
U0QyMTZDX01JTk9SIG9yIGJmcHRfaGVhZGVyLT5sZW5ndGggPD0KPiBCRlBUX0RXT1JEX01BWF9K
RVNEMjE2QiwgYXMgc3BpX25vcl9wYXJzZV9iZnB0KCkgZG9lcykgd291bGQgaGFuZGxlCj4gSkVT
RDIxNkMvRCBkZXZpY2VzLgoKVGhpcyBpcyBCUy4KClRoZSBtaW5vciByZXZpc2lvbiBpbiB0aGUg
U0ZEUCB0YWJsZSBtYXBzIDE6MSB0byBhIEpFU0QyMTYgc3RhbmRhcmQuIEEgbWlub3IKdmFsdWUg
b2YgMHg2IG1lYW5zIEpFU0QyMTZCLgoKU28gaWYgYSBjaGlwIHJlcG9ydHMgYSBtaW5vciBvZiAw
eDYsIGl0IGlzIG5vdCBzcGVjLWNvbXBsaWFudCB3aXRoIEpFU0QyMTZDLApiZWNhdXNlIHRoZSBK
RVNEMjE2QyBzdGFuZGFyZCBtYW5kYXRlcyBhIG1pbm9yIHZhbHVlIG9mIDB4Ny4KClRoZXJlZm9y
ZSBhICJzcGVjLWNvbXBsaWFudCBKRVNEMjE2Qy9EIHdpdGggc2ZkcF9oZWFkZXItPm1pbm9yID09
IDB4MDYiIGlzIG5vdCBhCnRoaW5nLgoKSSBiZWxpZXZlIHlvdXIgY2lyY3VpdHMgYXJlIG92ZXJo
ZWF0aW5nLCBiZWNhdXNlIHRoZSBJU1NJIElTMjVXWDAxRyBpcyBhCkpFU0QyMTZFIGNoaXAgd2l0
aCBhIG1pbm9yIHZhbHVlIG9mIDB4MDkuCgpCZXNpZGVzLCBhc2tpbmcgbWUgdG8gaGFuZGxlIGl0
IHRocm91Z2ggdGhlIEJGUFQgdGFibGUgaXMganVzdCBkaXNzaW5nIHlvdXIgb3duCnJldmlldyBv
biB0aGUgdjEuCgpDaGVlcnMsCi1QYXVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
