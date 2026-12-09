Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D6A606A68C
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C2SvoQ7r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g+TbsDrr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2UqO1Xib3TDzcbMjmRndeatOq97tWrSBzS/4ofobkaQ=; b=C2SvoQ7rK8KTxEIGxaKUYzKP3W
	OkWCn+uxaeQf+b4yK7ydwsAJZDFUdK/tFO9AH6HbTo1VujjwZLxBzuIQp+NPWTM4ZJh8EGNQkRyH3
	8DA0zUqL+nweSboRS/cQt0x4YUs8MDj9BUyGFKls1gwyZhuiXaUgtJVCoin2WXVF0wxGIHXmjjUkm
	VmXuAZ4YejQiEd8dgNUiRI+x+xVY1D5slzS3REA8SugZdjmrZEnfjfy6UpDFXZXq1zl9W4VLGj5vi
	Lq5aI5ubj8x+CB/NkA7nZ0MmjXOmJ2jkjyCCBZqhyiIFX4sX0InG1wd1z5OF9ygkNzu1ZhuehP3Y+
	jEW+dddg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFF5-0000000Bedn-2P5C;
	Wed, 09 Dec 2026 10:49:47 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFF1-0000000Bebl-3Dkg
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:49:45 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 82493C08C9F;
	Wed,  9 Dec 2026 10:49:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 50AEE601DE;
	Wed,  9 Dec 2026 10:49:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9665011ED0930;
	Wed, 09 Dec 2026 11:49:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813380; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Gcr5Q5J3yedt/iorz2UaYt6hhsvqQtu8vq1RBOag9/Q=;
	b=g+TbsDrrig58ilbYTFqdTkYZl1Xjvh1Qrpw5TS0dk2sepo5VtwpV0KDlE7BhgBXrxJ1UkH
	uGWTxOcjKtIesz7PoPCU661PBpH/y/5d77DoeBOzowf37lvsuP4CWhn7CyDzbcG21aCBSm
	eGr3ImPar/NPeXoA85tYLicnaVkedYlBS8QyyO6wdjpSF7FmAPTPGECQCu4+UbY3YHhUJs
	WC+X7InKA7FvXgg9/wIA27XzD2bnPJfNQvrB+9u6Q1oSyL2UCFEvyqGq2d3GTnaagrTF8J
	YxCIBmwEtQednq26FqnnxydPGa/xoQ17eR2t3PAgFTvM+i/VbApCVfz1GtlAoQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, Orgad Shaneh <orgads@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 lkp@intel.com, oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261207192032.1839464-1-orgads@gmail.com>
References: <20261207081122.1626801-1-orgads@gmail.com>
 <20261207192032.1839464-1-orgads@gmail.com>
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through
 map->cached
Message-Id: <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024943_950298_9FD1BD75 
X-CRM114-Status: UNSURE (   9.04  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAwNyBEZWMgMjAyNiAxOToyMDozMiArMDAwMCwgT3JnYWQgU2hhbmVoIHdyb3RlOgo+
IGNmaV9hbWRzdGRfcG9pbnQoKSBoYW5kcyBvdXQgbWFwLT52aXJ0LCBhbiBfX2lvbWVtIG1hcHBp
bmcsIGFzIGEgcGxhaW4KPiBwb2ludGVyLCBhbmQgc3BhcnNlIHdhcm5zIGFib3V0IHRoZSBhZGRy
ZXNzIHNwYWNlLiBUaGUgd2FybmluZyBpcwo+IHJpZ2h0OiB0aGUgY2FsbGVyIHJlYWRzIHRoZSBw
b2ludGVyIGFzIG1lbW9yeSwgYW5kIGEgbGluZWFyIG1hcCB3aXRoCj4gdGhlIHNpbXBsZSBhY2Nl
c3NvcnMgZG9lcyBub3QgbWFrZSB0aGF0IHNhZmUuIFRob3NlIGFjY2Vzc29ycyByZWFkCj4gbWFw
LT52aXJ0IHdpdGggbWVtY3B5X2Zyb21pbygpOyBvbmx5IG1hcC0+Y2FjaGVkIGlzIHJlYWQgd2l0
aAo+IG1lbWNweSgpLiBPbiBhcm02NCwgcGh5c21hcCBtYXBzIHRoZSBmbGFzaCBhcyBkZXZpY2Ug
bWVtb3J5LCB3aGVyZSB0aGUKPiB1bmFsaWduZWQgbG9hZHMgb2YgYSBwbGFpbiBtZW1jcHkoKSBm
YXVsdDsgb24gc3BhcmM2NCwgc3VuX3VmbGFzaCdzCj4gb2ZfaW9yZW1hcCgpIHJldHVybnMgYSBw
aHlzaWNhbCBhZGRyZXNzLiBCb3RoIHBhc3MgdGhlIGN1cnJlbnQgdGVzdAo+IGFuZCBwcm9iZSBB
TUQtc3R5bGUgY2hpcHMsIHNvIGEgamZmczIgbW91bnQgdGhlcmUgbm93IGZhdWx0cyB3aGVyZSBp
dAo+IHVzZWQgdG8gcmVhZCB0aHJvdWdoIG10ZF9yZWFkKCkuCj4gCj4gWy4uLl0KCkFwcGxpZWQg
dG8gbXRkL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogY2ZpX2NtZHNldF8wMDAyOiBwb2ludCgp
IG9ubHkgdGhyb3VnaCBtYXAtPmNhY2hlZAogICAgICBjb21taXQ6IDYzMGUxZTVjZjNiYWRlMzQz
MmQ4MzljNDY0YjBiMjY5OTdlOThkM2YKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9u
IG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQg
dGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
