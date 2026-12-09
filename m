Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F21C606A68D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z1fn7d8T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MeHJtGCB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cv20dmkVwVwoWAbNGuMP2XUjijAuU7rFaWZqSOUb5S4=; b=Z1fn7d8T/RvQJGbhGmuiihAsKw
	cMxBPUd5TFjd0DpMBwOfGHKrvR+rZ/wUUoSukNXsMCgobA0bkrHPT/cYomjFAP2obWFEijn4y9wP2
	+uKfhFNtYtTMeR3WDAHKs8o8/UaLRQbVfoiDY0HbHyEX+fFY+CiqCQSzynYd+Jk5xenfUT2zGOu3C
	1WG2b9vhWS/ofxoF6u8lxhp1eRNKR2GA3GbjTq7nsa+oYqezenRvj7Jm1lC++RRjVR7gzHs2e1cIX
	Q2qmUgSmpH2rGp8+2iFlslDqiOF2Q+MoTPOFA+lE2AKamNnllvj4Dck+pTRoFXx9nnKweuR1iUpMp
	4oPGewlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFF8-0000000Befp-2pVj;
	Wed, 09 Dec 2026 10:49:50 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFF6-0000000Bedk-2ZAd
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:49:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 978B0C08C9F;
	Wed,  9 Dec 2026 10:50:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8D084601DE;
	Wed,  9 Dec 2026 10:49:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5191611ED0A2B;
	Wed, 09 Dec 2026 11:49:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813385; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=r4+aTVmR9VxKRtLqs9iMIVdF+3dV5vEivcok0G6svNM=;
	b=MeHJtGCB+29edJtG/uPKdnai3t9ve9gUvub+QzImBeR4WmfTAEW1IROSVgN1EcXGzJMw1x
	0gVv14MnE0yaS0PK5xDrbgJD+COSAhHtpJCnzgNnjF6VdKY8ZKv1Wpqsa/Dm1Vb/PhiVGp
	TIfSlemFXXa6hyzqn+l3rz6gVTaItT+0n2FkRQcOGt0RpTcOPV6AghjZhd6ZkS3D3zkKko
	d5bGn/sLuoQtEjbtK4XHsQPcfta0IuGFyQpdVpzsUedSEU4QCyqzTIMzdjZ8LaQkac4PvU
	xethsKNoC17YIU2AKzgAEyKEENRXGM3G3/szDs1CVCSaK7HlUq70ZwmKxtpHgg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Jens Axboe <axboe@kernel.dk>, 
 Jan Kara <jack@suse.cz>, Edward Adam Davis <eadavis@qq.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204-submit-mtd-devname-retry-v1-v3-1-fdde839e3d32@gmail.com>
References: <20261204-submit-mtd-devname-retry-v1-v3-1-fdde839e3d32@gmail.com>
Subject: Re: [PATCH v3] mtd: leave the device type unset when naming fails
Message-Id: <179681338094.2394714.5938616101833342563.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024948_800413_E67BB19C 
X-CRM114-Status: UNSURE (   8.59  )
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

T24gRnJpLCAwNCBEZWMgMjAyNiAxNToyODozNiAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gYWRkX210ZF9kZXZpY2UoKSB1c2VzIGRldi50eXBlIHRvIHJlamVjdCBhIHNlY29uZCByZWdp
c3RyYXRpb24gb2YgdGhlCj4gc2FtZSBNVEQuIEl0IHNldHMgdGhhdCBmaWVsZCBiZWZvcmUgZGV2
X3NldF9uYW1lKCksIGJ1dCB0aGUgZmFpbHVyZSBwYXRoCj4gZm9yIHRoZSBuYW1lIGFsbG9jYXRp
b24gbGVhdmVzIGl0IHNldCBldmVuIHRob3VnaCBubyBkZXZpY2Ugd2FzCj4gcmVnaXN0ZXJlZC4g
UmV0cnlpbmcgcmVnaXN0cmF0aW9uIHRoZW4gd2FybnMgYW5kIGZhaWxzIHdpdGggLUVFWElTVC4K
PiAKPiBTZXQgdGhlIHR5cGUgb25seSBhZnRlciBuYW1pbmcgc3VjY2VlZHMuIFRoZSBsYXRlciBy
ZWdpc3RyYXRpb24gZXJyb3IKPiBwYXRocyBhbHJlYWR5IGNsZWFyIGl0IGJlZm9yZSByZWxlYXNp
bmcgdGhlIGRldmljZS4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBtdGQvbmV4dCwgdGhhbmtzIQoK
WzEvMV0gbXRkOiBsZWF2ZSB0aGUgZGV2aWNlIHR5cGUgdW5zZXQgd2hlbiBuYW1pbmcgZmFpbHMK
ICAgICAgY29tbWl0OiA0YjNiMmNmZTgyMmQ1YTNjMmYwMWRmODk5YTQxNzJjMjNhZTIwOTIzCgpQ
YXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJl
CnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5
IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxp
bmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LW10ZC8K
