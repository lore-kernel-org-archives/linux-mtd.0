Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7303606A32F
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RYJAV1it;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PM7Ty5NS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yza9TdIbzdhAgu4s81AAlZ+x4MfhrO3XUSxp8Ep793Q=; b=RYJAV1it0ixB1ADQ0MCARZGKDY
	LFRW2IWpLw92E+AT6dh9ukL3M7ERBr59ibDezphucqqyCsPdwV6oM1OXl41k3JAxx9qpvY2pdKutH
	O9j4Go8DXuu0NhLGTqhd8OwUIHvTjg8P+QQZAMzZ4elU7We6kMJ0mS3ZeTleGeHDCK+0u3MlHJ7R6
	VFYa/TxCvSXyD7E4WUdR1PdB5nN/xFnmJJTGceazAvZeBH7Pxp+dEUNhWhJF9dt/3luhT7J7LKRij
	G9AXHk4EyyiPhGcmdCi8qHRQnGvIb5MK6Xb6vf6UMdByFlQkPi/tOXkkVdHafc+7KvZgOoFsNpyM3
	6h4BzSkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevpa-00000004zwY-34yl;
	Sat, 19 Dec 2026 14:54:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevpZ-00000004zvB-1qpO
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:54:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 085B343810;
	Sat, 19 Dec 2026 14:54:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA3F1F000D9;
	Sat, 19 Dec 2026 14:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692080;
	bh=GamTLP/raWxlidIP5/dNNXXFpg4W/mxWuYPE3514JVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PM7Ty5NSs2qC7SUpJLVdq2PRfop7w9EwzMQfZQPOfb7U1Gf0zfrXhKiexH7m2P3qL
	 LhuJjFsJ6XDqgum3AJGGHl41My4jeMdH8E2NRkpwF9R0IOIy3HHuwb4C4JNpIG3hsA
	 mgfMhIvi2nj/4LcESpNPymDiw2/KovVma5EeKpf5jVDi2IAOv/lIvE8AW4PsYm/F24
	 9SjvV5CN5oXcLJLESpvz3moD1Dri1M1Sog9/dsBoVTq8f1jMVfS3EzuHHBm/bzTYHw
	 AlTN4orB+CCc+joLQutRwNO/z0ySk2fXv2cHo8risRiDRqZjcvO6idzDmWl6UIJcZK
	 0poNeWlMvE4kw==
Message-ID: <sashiko-outbox-279552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 1/7] mtd: rawnand: allow explicit monolithic page
 I/O without ECC
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Arseniy
 Krasnov" <AVKrasnov@sberdevices.ru>, "Thomas Gleixner" <tglx@inhell4.tec.linutronix.de>, "David
 Woodhouse" <dwmw2@infradead.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Philipp
 Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261219-b4-cs7542-nand-v16-1-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
 <20261219-b4-cs7542-nand-v16-1-76c5fac6bae5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 14:54:39 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiByYXduYW5kOiBtaXNz
aW5nIEZpeGVzIHRhZyBpbgogIG5hbmRfbW9ub2xpdGhpY19yZWFkX3BhZ2VfcmF3KCkKLS0KCmNv
bW1pdCBkNTlhMjE4YTg2MmZiYjc0OTU1MDQ0YmZiYzExNGI2MjNlNWI3MTNmCkF1dGhvcjogRmls
IER1bnNreSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+Cgo+IG10ZDogcmF3bmFuZDogYWxsb3cg
ZXhwbGljaXQgbW9ub2xpdGhpYyBwYWdlIEkvTyB3aXRob3V0IEVDQwo+Cj4gU29tZSBjb250cm9s
bGVycyBuZWVkIGEgY29tYmluZWQgZGF0YSBhbmQgT09CIG9wZXJhdGlvbiBldmVuIHdoZW4KPiBF
Q0MgaXMgZGlzYWJsZWQuIExldCB0aG9zZSBjb250cm9sbGVycyByZXF1ZXN0IHRoZSBzdGFuZGFy
ZAo+IG1vbm9saXRoaWMgaGVscGVycyBmb3Igbm9ybWFsIHBhZ2UgSS9PLiBVc2UgdGhlIHNhbWUg
ZnVuY3Rpb25zCj4gZm9yIHJhdyBhbmQgbm9ybWFsIGFjY2VzcyBpbiB0aGlzIG1vZGUuCj4KPiBB
IHJhdyBjYWxsYmFjayBhbG9uZSBkb2VzIG5vdCBpbXBseSBzdXBwb3J0IGZvciBjb21iaW5lZCB0
cmFuc2ZlcnMKPiBpbiBldmVyeSBjb25maWd1cmF0aW9uLiBMZWF2ZSBleGlzdGluZyBjb250cm9s
bGVycyB0aGF0IG9ubHkgc2V0Cj4gcmF3IGNhbGxiYWNrcyBvbiB0aGVpciBjdXJyZW50IHBhdGgu
IFdoZW4gcmVhZGluZyBkaXJlY3RseSBpbnRvCj4gdGhlIGRlc3RpbmF0aW9uIGJ1ZmZlciwgc2tp
cCB0aGUgcmVkdW5kYW50IGNvcHkuCj4KPiBTaWduZWQtb2ZmLWJ5OiBGaWwgRHVuc2t5IDxmaWxp
cHAuZHVuc2t5QGdtYWlsLmNvbT4KCltTZXZlcml0eTogTG93XQpUaGUgY2hhbmdlIGluIG5hbmRf
bW9ub2xpdGhpY19yZWFkX3BhZ2VfcmF3KCkgZml4ZXMgYSBwcmUtZXhpc3RpbmcKb3ZlcmxhcHBp
bmcgbWVtY3B5KGJ1ZiwgYnVmLCBtdGQtPndyaXRlc2l6ZSkgd2hlbiBvb2JfcmVxdWlyZWQgaXMg
MCBhbmQKYnVmICE9IGNoaXAtPmRhdGFfYnVmLCB3aGlsZSB0aGUgbmFuZF9zY2FuX3RhaWwoKSBj
aGFuZ2UgYWRkcyBuZXcKb3B0LWluIGJlaGF2aW9yIGZvciBOQU5EX0VDQ19FTkdJTkVfVFlQRV9O
T05FLgoKU2hvdWxkIHRoZSBuYW5kX21vbm9saXRoaWNfcmVhZF9wYWdlX3JhdygpIGZpeCBiZSBz
cGxpdCBpbnRvIGl0cyBvd24KcGF0Y2ggc28gaXQgY2FuIGJlIGJhY2twb3J0ZWQgdG8gc3RhYmxl
IHRyZWVzLCBvciBhdCBsZWFzdCBjYXJyeToKCiAgRml4ZXM6IDY1OGJlYjY2Mzk2MCAoIm10ZDog
cmF3bmFuZDogRXhwb3NlIG1vbm9saXRoaWMgcmVhZC93cml0ZV9wYWdlX3JhdygpIGhlbHBlcnMi
KQoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIxOS1iNC1jczc1NDItbmFuZC12MTYtMC03NmM1ZmFjNmJhZTVAZ21haWwuY29tP3Bh
cnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
