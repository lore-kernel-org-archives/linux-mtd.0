Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBDC606A6A1
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GN2cr4zC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L/HJ4elw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=99SFt/jy7ffdtJXLq9w1uK6siX3BRwhHY1OnsiOdopc=; b=GN2cr4zCJKBjuex6DxyHml66M3
	kBOd1+1GUKt9cwnG9aJ0ze1c1bLTWWXHApHbVtfiMS/FnjxJ68n3axIMFolIhB2UrXyPRnNVZevdp
	Q16q8nym7CqtGHozaWE38LRUTaMG2o83T5dz0cqG9r+oWFga53w4dcIUshnh5YB4z8/VyafFt1hkq
	g7oBuMN0YGe301MYSQzb6+QJN5iSBOo1BQTYFEBvYovBrB2R2kf/SItk8EjORqK4tXGoCdDxj0xfp
	Fzyf1vXxmeZ+Xlxr9LufRHOjKstRuW5uII5CNJpdx0KnJTLPuATQA1LVnANox0K9+VtFKm6fvBaQh
	ZZRfoKTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cj-0000000GYhS-39oj;
	Thu, 17 Dec 2026 11:26:13 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cc-0000000GYaS-0Ofw
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:26:09 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 08B4FC072A0;
	Thu, 17 Dec 2026 11:26:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E298604ED;
	Thu, 17 Dec 2026 11:26:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9916B103C1F9F;
	Thu, 17 Dec 2026 12:25:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506759; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nFnY6GaerFqkauSoLia1s6Buar34DFSR7Dn4SUDinAE=;
	b=L/HJ4elwO64XPeZ+JSTp4Y0mIvJoLK9cYZ+4CEIQYoYNoPrZ0R4BEjOtpCQ4FWbptS/2Uf
	rDcrrQjuzk7wfVsosYpgKXQdBmpi0NU6FXRXGFpphVwVkDUs61YmRYsjCBUqNFMEop5HFy
	YsSMA4RsIJlZCHSTfeEzjaI4zpzmub/rHlxH+Ns3pRhOO5sNBVXNZQ3dh+zTPvOeNK0ZIl
	qC48EeyGz6JS/f0JO/S7VTUYq7v7VqfqBgUkn6wGH9K4UPkXiNv9wcEEUCKnMe7zDQog2b
	lgwc2Ch+kzy1OIHECrfjB5eDpIFuWGbF3d3XMsr49K4G7wMhmsuC2qftXrrCYA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, 
 Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Richard Weinberger <richard@nod.at>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Yu <byu@xidian.edu.cn>
In-Reply-To: <20261215052602.37189-1-26031212453@stu.xidian.edu.cn>
References: <20261215052602.37189-1-26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] mtd: rawnand: cafe: drop redundant DMA buffer free
Message-Id: <179750675651.120437.12675041484191461040.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032608_016158_83D09C51 
X-CRM114-Status: UNSURE (   7.31  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAxNSBEZWMgMjAyNiAxMzoyNjowMSArMDgwMCwgWGluY2hlbmcgV2FuZyB3cm90ZToK
PiBuYW5kX2NsZWFudXAoKSBjYWxscyBuYW5kX2RldGFjaCgpLCB3aGljaCBpbnZva2VzIHRoZSBj
b250cm9sbGVyJ3MKPiBjYWZlX25hbmRfZGV0YWNoX2NoaXAoKSBjYWxsYmFjay4gVGhhdCBjYWxs
YmFjayBhbHJlYWR5IGZyZWVzIHRoZQo+IGNvaGVyZW50IERNQSBidWZmZXIuIEZyZWVpbmcgaXQg
YWdhaW4gaW4gY2FmZV9uYW5kX3JlbW92ZSgpIGxlZCB0bwo+IHRoZSBmb2xsb3dpbmcgcmVwb3J0
IGR1cmluZyBkcml2ZXIgdGVhcmRvd246Cj4gCj4gICBwYWdlIGR1bXBlZCBiZWNhdXNlOiBWTV9C
VUdfT05fUEFHRShwYWdlX3JlZl9jb3VudChwYWdlKSA9PSAwKQo+ICAga2VybmVsIEJVRyBhdCBp
bmNsdWRlL2xpbnV4L21tLmg6MTg0NiEKPiAgIENhbGwgVHJhY2U6Cj4gICAgX19fZnJlZV9wYWdl
cysweGZjLzB4MTIwCj4gICAgZG1hX2RpcmVjdF9mcmVlKzB4NDhhLzB4NjMwCj4gICAgZG1hX2Zy
ZWVfYXR0cnMrMHgyZTEvMHg0NDAKPiAgICBjYWZlX25hbmRfcmVtb3ZlKzB4MWY0LzB4MmEwCj4g
Cj4gWy4uLl0KCkFwcGxpZWQgdG8gbmFuZC9uZXh0LCB0aGFua3MhCgpbMS8xXSBtdGQ6IHJhd25h
bmQ6IGNhZmU6IGRyb3AgcmVkdW5kYW50IERNQSBidWZmZXIgZnJlZQogICAgICBjb21taXQ6IDg4
YjU1NDgzZTE5NzA4N2ZlOGMxMGRlNDg1M2IwY2FlYmU0YTU0ZWYKClBhdGNoZShzKSBzaG91bGQg
YmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4
dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJl
Z2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
