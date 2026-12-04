Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE52A606A6A9
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ERSVBu+h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gclvJEff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1Kh4BT3dOBeRvFQdGmZtftYL4PANoJYrPE+IwLP+w+s=; b=ERSVBu+h7EmTG08OnaCh9ad+98
	IhlUNwDO+ZuXNPka9HzxEeZQ+VJxU5QeApTatMaqGICurtb6dj76QZ/3MKiNGIWHV/34jFKAkiKVc
	3pEEVe8vMPBwZZr6HaJOsd4/B+epV8T3CayH+egSi1wXMPJhtngi1LWX98zF4SPXneIVnaWeGRI4U
	ATImBeJBUQ2Ow0/beoZ9mEQa+PBLtepYinSpLuPbOTdv68YKDYr+Cz1/V0nNh4XypxQGmzA0Sh2uc
	OPDKqqCSVeDyS0aFoiBC2O9EHoxGBYaKdU3vwESXvP2I/Te/o96JkG5XCYdx/CLDUZHAFvsmI7BFE
	UvdJ4bNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAQ-00000001ade-2pfi;
	Fri, 04 Dec 2026 21:50:10 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAM-00000001acT-21Hk
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:50:08 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CC30E1A195E;
	Fri,  4 Dec 2026 21:50:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 97F59603C4;
	Fri,  4 Dec 2026 21:50:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4AB0411EA17C9;
	Fri, 04 Dec 2026 22:49:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420999; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GPgSDrC8pSmV75FaGJqKmbpelnb2uQRNMiLy+IeNQS4=;
	b=gclvJEff1tYBGI9+yl+mrsUrSSzO6RvwrfYIgGBwI2TJkcT0eggKmST2jZIgcvu9r2cZyD
	fYNyq55FLxaqrQnfHPca4vXTGOeYa3NtMZpN07F4rmnCeMBfZnYQOiSMe10719cXfNr4JV
	a6l43aV4mcnlkYZLoqBLbTu4ceB4sFyhSFeMe1W/3PvQnAssQX+NkyINFx5siUVJxM2BAj
	Q+TmWa+CRjZZvAcXh2c/fy/WkdFQ0X41qXQ1Z6iMxkAcQ13td4HoLyLWyJlE5b7cR+wjlN
	Es/mAddMe1V7eme6ygdtk2gZ/52bND1GLeawj8ao3TjSq7UF8Y0wuy7k4LJtgA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-mtd-partition-node-reference-v1-v2-1-73e93921db68@gmail.com>
References: <20261108-submit-mtd-partition-node-reference-v1-v2-1-73e93921db68@gmail.com>
Subject: Re: [PATCH v2] mtd: retain the partition node reference across
 device registration
Message-Id: <179642099697.1389060.12234013744002786195.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:49:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135006_951828_D339245D 
X-CRM114-Status: UNSURE (   8.55  )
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

T24gU3VuLCAwOCBOb3YgMjAyNiAxNTo0ODoxNiAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gbXRkX2NoZWNrX29mX25vZGUoKSBvYnRhaW5zIGEgY2hpbGQgbm9kZSByZWZlcmVuY2Ugd2hp
bGUgbG9va2luZyB1cCBhCj4gcGFydGl0aW9uLCBzdG9yZXMgdGhlIG5vZGUgaW4gdGhlIE1URCBk
ZXZpY2UsIGFuZCBkcm9wcyB0aGUgcmVmZXJlbmNlLgo+IGFkZF9tdGRfZGV2aWNlKCkgb25seSB0
YWtlcyBpdHMgb3duIHJlZmVyZW5jZSBhZnRlciB0aGUgaGVscGVyIHJldHVybnMuCj4gQSBjb25j
dXJyZW50IGR5bmFtaWMgRFQgcmVtb3ZhbCBjYW4gcmVsZWFzZSB0aGUgbm9kZSBpbiB0aGF0IGdh
cC4KPiAKPiBSZXR1cm4gYSByZWZlcmVuY2VkIG5vZGUgZnJvbSB0aGUgbG9va3VwIGhlbHBlciBh
bmQgdHJhbnNmZXIgdGhhdCByZWZlcmVuY2UKPiB0byB0aGUgTVREIGRldmljZS4gRm9yIGFuIGFs
cmVhZHkgc3VwcGxpZWQgbm9kZSwgYWNxdWlyZSB0aGUgcmVmZXJlbmNlIGluCj4gdGhlIHNhbWUg
aGVscGVyLiBUaGUgZXhpc3RpbmcgcmVnaXN0cmF0aW9uIHVud2luZCBhbmQgZGV2aWNlIHJlbGVh
c2UgcGF0aHMKPiByZW1haW4gcmVzcG9uc2libGUgZm9yIHB1dHRpbmcgaXQuCj4gCj4gWy4uLl0K
CkFwcGxpZWQgdG8gbXRkL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogcmV0YWluIHRoZSBwYXJ0
aXRpb24gbm9kZSByZWZlcmVuY2UgYWNyb3NzIGRldmljZSByZWdpc3RyYXRpb24KICAgICAgY29t
bWl0OiAzYjg3MmViYzI5MzlkNWQzMGVmOTI5NmIxY2E3YzQ0OWY5Yjc3YmVhCgpQYXRjaGUocykg
c2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2Yg
dGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoK
S2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
