Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CB5606A32F
	for <linux-mtd@archiver.kernel.org>; Sat, 19 Dec 2026 14:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gWBunoif;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRtnS02Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a4+28iSvMDDexvVef49zaMB83K9TlHiRzpP/JDouhFw=; b=gWBunoif/I97Xu+l/aikvFrnwr
	NVdm7XQ1Hz/6TGTS/kskYY34uhgBLj1QfCpleDAezKGkNVubekUulrDiGwx9sOgjYp2QfjQEputfp
	1H5fKdGcEVPpmz2IpO2G0dO8B2AUtQeAigrmerZeYPmcP0Fam6/UEdviKWe61nfpMKNVgR5gfVu4X
	xKvLlfMXJiNEaMhAsxfI3+5RcAE+eztpv/owZV8p84xH4HT4mDAhJw16kBkkBdv41tkPNdTixwpqN
	VXhm+z3VjXZldaS944PXeAuZ6nLSp1FEY8ri9b/pBGeflxjvdqY6pjwmJxrXBsZ3GxyvyFsmP8qIo
	7F9RPwCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevnN-00000004zoS-3xYl;
	Sat, 19 Dec 2026 14:52:25 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xevnM-00000004zoL-3N4p
	for linux-mtd@lists.infradead.org;
	Sat, 19 Dec 2026 14:52:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA63460575;
	Sat, 19 Dec 2026 14:52:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6F31F000D9;
	Sat, 19 Dec 2026 14:52:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691943;
	bh=3HQSaAMzKmuQ3wqw8KA/uMrYXLYnprccw0j5IkJpUbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YRtnS02ZJlo7dChQQQXBqgoczQCT3CufuopVej+sSFBZg4CUAMdRWLHQm2dPGPDrD
	 /iuadTM8WJTshoHMYJIbfMtGem5gjbbvWcB1q079rOyisLUK1cJH0Y5PL9u2H619jz
	 RBIBB01tocoB3cVhJ9abRKejBaGwaFudVBYEe/mEjbo3ktDP/ERPN0QZn/RfRWkiYM
	 t7m2thqs1nYBa4vr4LVi0H45JyrpJtK9Xj1pvLj0SFL8PnIUFpCobhjH6YX4KFl/qn
	 429Q+h9iPYysxzxwohjMY2kC+ON4QK87RsNKneETr+G4l5CR+PNf/sYjYkGoGwMXgw
	 3pOxgzb1Crprw==
Message-ID: <sashiko-outbox-279550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 4/7] mtd: rawnand: stop software ECC on raw read
 failure
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Arseniy
 Krasnov" <AVKrasnov@sberdevices.ru>, "Thomas Gleixner" <tglx@inhell4.tec.linutronix.de>, "David
 Woodhouse" <dwmw2@infradead.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Philipp
 Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261219-b4-cs7542-nand-v16-4-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
 <20261219-b4-cs7542-nand-v16-4-76c5fac6bae5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 14:52:22 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiByYXduYW5kOiB1bmRp
c2Nsb3NlZCBjaGFuZ2UgdG8gY29udF9yZWFkIHdhcm5pbmcgaW4KICBuYW5kX2RvX3JlYWRfb3Bz
KCkKLS0KCmNvbW1pdCBlNWJjYTA2ZWM5NmMxNmRhZGM5MjZjNDZkMTI2ZTdlMmJhNDEzZmRjCkF1
dGhvcjogRmlsIER1bnNreSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+Cgo+IG10ZDogcmF3bmFu
ZDogc3RvcCBzb2Z0d2FyZSBFQ0Mgb24gcmF3IHJlYWQgZmFpbHVyZQo+Cj4gQSBmYWlsZWQgcmF3
IHRyYW5zZmVyIGNhbiBsZWF2ZSBwYXJ0IG9mIHRoZSBkYXRhIG9yIHNwYXJlIGFyZWEKPiB1bmNo
YW5nZWQuIFByb3BhZ2F0ZSBpdHMgZXJyb3IgYmVmb3JlIGNhbGN1bGF0aW5nIEVDQyBvciB1cGRh
dGluZwo+IHRoZSBjb3JyZWN0aW9uIHN0YXRpc3RpY3MuIElmIHRoZSByZWFkIGZhaWxlZCBkdXJp
bmcgYSByZXRyeSwKPiByZXN0b3JlIHRoZSBkZWZhdWx0IHRocmVzaG9sZCBiZWZvcmUgZGVzZWxl
Y3RpbmcgdGhlIHRhcmdldC4KPiBLZWVwIHRoZSBmaXJzdCBlcnJvciBpZiB0aGF0IGNsZWFudXAg
YWxzbyBmYWlscy4KPgo+IEZpeGVzOiA5MDQyNGRlOGQwNjQgKCJbTVREXSBbTkFORF0gVXNlIGVj
Yy5yZWFkL3dyaXRlX3BhZ2VfcmF3IGNvbnNlcXVlbnRseSIpCj4gU2lnbmVkLW9mZi1ieTogRmls
IER1bnNreSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxk
IHRoZSBjb21taXQgbWVzc2FnZSBhbHNvIG1lbnRpb24gdGhlIGNoYW5nZSB0byB0aGUgY29udGlu
dW91cy1yZWFkCndhcm5pbmcgaW4gbmFuZF9kb19yZWFkX29wcygpPwoKVGhlIHBhdGNoIGNoYW5n
ZXMgV0FSTl9PTl9PTkNFKGNoaXAtPmNvbnRfcmVhZC5vbmdvaW5nKSB0byBvbmx5IHdhcm4gd2hl
bgpyZXQgPj0gMCBiZWZvcmUgY2xlYXJpbmcgY2hpcC0+Y29udF9yZWFkLm9uZ29pbmcuICBDb250
aW51b3VzIHJlYWRzIGFyZQplbmFibGVkIGZvciBoYXJkd2FyZSBhbmQgc3luZHJvbWUgRUNDIGlu
IHJhd25hbmRfbGF0ZV9jaGVja19zdXBwb3J0ZWRfb3BzKCkKYXMgd2VsbCwgc28gdGhpcyBhbHRl
cnMgd2FybmluZyBiZWhhdmlvciBiZXlvbmQgc29mdHdhcmUgRUNDLgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxOS1iNC1jczc1
NDItbmFuZC12MTYtMC03NmM1ZmFjNmJhZTVAZ21haWwuY29tP3BhcnQ9NAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNj
dXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LW10ZC8K
