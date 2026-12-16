Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB7D606A31F
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 10:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q/YSFyoa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GU8lSASJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TXERAOi70V0xXjXkn1wjqx0E1KyHJIGxnFqlSQHEXV4=; b=Q/YSFyoanilBPc3qYt+zBCwmOs
	z6fCQfWBQcLHdSNn1QJuYL2vWB5J8585HpND2RgU/Z0VnSuky8x/cKhpzHk0wtTS/aZ/NVIE07fpC
	dw4vtWujdBxVTHLRNMMyWcsIiFj4AWUByGilNxr1UrINN5ewwJeGuxaUFla2LoqFfBgErCagSESF9
	7P6P4bR66X6tFkdWjuoKiful9cVyWctrkzA8uwoq/6oivvayRmYVQOliKdcIovO8LiOvYLcq8hx4m
	GEGQYM9RW2LIZkb7AWt2bqcPbBqqzb9XSj1Uu2Vgel4c/HDu5T27IF9p3MJG+oKy2XRsIUnFWBEYA
	oeOgla0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlxf-0000000DKDu-3Q7f;
	Wed, 16 Dec 2026 10:10:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlxe-0000000DKDo-3SKW
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 10:10:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01BA2625CC;
	Wed, 16 Dec 2026 10:10:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233AE1F00936;
	Wed, 16 Dec 2026 10:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415813;
	bh=op258YFelsnSFuncH6iFonn/8LT4nxxMyOAJnQU75vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GU8lSASJlMIwSTPByq5qhY+dRV4XqvrYYPdxr6oaAK0CErdRD4gw0FlGODKQLy9K0
	 fvsmQbPOmc5R/we9fVLEw7IwMU4N9d/ri0OPqUTeg6IZW6L3othpbLyJj6cHwALAZm
	 msgKeM4rtVyscPHjpCflwxZDYjFZdoTYcJ97e/lLCJKbNAoJUaZVzu8LbPWXdMizdz
	 /UMwLVBU6BPSKi/x1eu0EgYCqFU10U6lL4bpFFvu0eR1j9fvQdX9m+SOV2UgHfLlKK
	 dlbGogyeSLxxGNRhyf36PpK5M4VBrqQMbmI9lWvpNQiR9bjsZCi7sELJ47NLtT//6f
	 Z7HgHM6ROODTA==
Message-ID: <sashiko-outbox-272712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] mtd: rawnand: cadence: Fix DMA device
 dereference when DMA is disabled
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Niravkumar L Rabara" <niravkumarlaxmidas.rabara@altera.com>, "Piotr
 Sroka" <piotrs@cadence.com>, "Jacky Huang" <ychuang3@nuvoton.com>, "Shan-Chun
 Hung" <schung@nuvoton.com>, "Hui-Ping Chen" <hpchen0nvt@gmail.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Lee Jones" <lee@kernel.org>, linux-mtd@lists.infradead.org, "kernel
 test robot" <lkp@intel.com>, "Dan Carpenter" <error27@gmail.com>
In-Reply-To: <20261216-perso-upstreaming-rawnand-fixes-v5-1-bf3743f7ce32@bootlin.com>
References: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
 <20261216-perso-upstreaming-rawnand-fixes-v5-1-bf3743f7ce32@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:10:12 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiByYXduYW5kOiBjYWRl
bmNlOiBGaXhlcyB0YWcgY2l0ZXMgNWM1NmJmMjE0YWY4IGluc3RlYWQgb2YKICBkNzZkMjJiNTA5
NmMKLS0KCmNvbW1pdCBhM2YzYTdkMGU0MzZmM2E3MzY0MWY2ZmVmMDQ1OWY4NzlkOTc4NmYxCkF1
dGhvcjogTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4KCj4gbXRkOiBy
YXduYW5kOiBjYWRlbmNlOiBGaXggRE1BIGRldmljZSBkZXJlZmVyZW5jZSB3aGVuIERNQSBpcyBk
aXNhYmxlZAo+Cj4gTW92ZSB0aGUgRE1BIHJlc291cmNlIG1hcHBpbmcgaW50byB0aGUgaGFzX2Rt
YSBicmFuY2ggYW5kIG9ubHkgdW5tYXAgdGhlCj4gcmVzb3VyY2Ugd2hlbiBhIERNQSBjaGFubmVs
IHdhcyBhY3R1YWxseSBhY3F1aXJlZC4KPgo+IEZpeGVzOiA1YzU2YmYyMTRhZjggKCJtdGQ6IHJh
d25hbmQ6IGNhZGVuY2U6IGZpeCBETUEgZGV2aWNlIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSIp
Cj4gUmVwb3J0ZWQtYnk6IGtlcm5lbCB0ZXN0IHJvYm90IDxsa3BAaW50ZWwuY29tPgo+IENsb3Nl
czogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwMzI1MjMzOS5mUXpJNm9jOC1sa3BA
aW50ZWwuY29tLwo+IFJlcG9ydGVkLWJ5OiBEYW4gQ2FycGVudGVyIDxlcnJvcjI3QGdtYWlsLmNv
bT4KPiBDbG9zZXM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MDkwMTA3NTguM044
dFlaZEctbGtwQGludGVsLmNvbS8KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNpZ25l
ZC1vZmYtYnk6IE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+CgpbU2V2
ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBGaXhlcyB0YWcgY2l0ZSBkNzZkMjJiNTA5NmMgKCJtdGQ6
IHJhd25hbmQ6IGNhZGVuY2U6IHVzZQpkbWFfbWFwX3Jlc291cmNlIGZvciBzZG1hIGFkZHJlc3Mi
KSBpbnN0ZWFkIG9mIDVjNTZiZjIxNGFmOCAoIm10ZDogcmF3bmFuZDoKY2FkZW5jZTogZml4IERN
QSBkZXZpY2UgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlIik/CgpUaGUgY2l0ZWQgY29tbWl0IG9u
bHkgbW92ZWQgdGhlIGRtYV9kZXYgYXNzaWdubWVudCBiZWxvdyB0aGUgaGFzX2RtYSBibG9jayBh
cwphbiBpbmNvbXBsZXRlIGZpeDsgdGhlIHVuZ3VhcmRlZCBjZG5zX2N0cmwtPmRtYWMgZGVyZWZl
cmVuY2UgYW5kIERNQSByZXNvdXJjZQptYXBwaW5nIHdlcmUgb3JpZ2luYWxseSBpbnRyb2R1Y2Vk
IGJ5IGQ3NmQyMmI1MDk2YyAoIm10ZDogcmF3bmFuZDogY2FkZW5jZToKdXNlIGRtYV9tYXBfcmVz
b3VyY2UgZm9yIHNkbWEgYWRkcmVzcyIpLgoKQ2l0aW5nIHRoZSBmb2xsb3ctdXAgZml4IGNhbiBj
YXVzZSBzdGFibGUgdHJhY2tpbmcgdG8gbWlzcyB0cmVlcyB0aGF0IG9ubHkKcGlja2VkIHRoZSBv
cmlnaW5hbCBjb21taXQ6CgogIEZpeGVzOiBkNzZkMjJiNTA5NmMgKCJtdGQ6IHJhd25hbmQ6IGNh
ZGVuY2U6IHVzZSBkbWFfbWFwX3Jlc291cmNlIGZvciBzZG1hIGFkZHJlc3MiKQoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNi1w
ZXJzby11cHN0cmVhbWluZy1yYXduYW5kLWZpeGVzLXY1LTAtYmYzNzQzZjdjZTMyQGJvb3RsaW4u
Y29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
