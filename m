Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F60606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qTe9SOt7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dl2EDzpX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+yCTaOhXQetP68c+5CxUqYBO2/tcXGviv+tdFoLIGzg=; b=qTe9SOt7BD58B7SF5nQGOvspr1
	867VvY+4QhW+XT38tYPYSROsiMziXM2mwQqWh6ltrzbGPZVRi4AtNSH4ZY5hAvGKviCvxRnc104P9
	J97gKaT+aP3hUYysTynDHA1lVbqI/Pta721M/muzVsQgsIo60heu9MT3zHZE2QEOWqg2S06xC9LVc
	sEMB74wdP43hcqGl1ZjM+Nb6J2tlf405/2vDD4KVorT33yCyJfp92FMgTHkpMhww0i26q3GZ/hB17
	D9N2L8AKUV61b3M21nIY5VvXJPL+qmZkTj2pUioBG+DYCyxA7ZExcjly5B3CVRWTVKTYQzciZtS9T
	ydQ3QiMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVt-0000000ARrK-1xYT;
	Tue, 22 Dec 2026 10:54:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVr-0000000ARrD-3SJM
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:54:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DECF660E2C;
	Tue, 22 Dec 2026 10:54:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573061F000D9;
	Tue, 22 Dec 2026 10:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936874;
	bh=colRpuS+i+bDgF4x6LJmJCFj0Ygx/q+IMe+2VK7eiQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dl2EDzpXVf7b4MePKlrovOoto2SV+vxoTc7OnTOT3oWbnKAZNueJl2LbFs4Stbnom
	 LX5MUtBekyXJo9sDMfMupWIzoLU5bKHX4KlhmoO/vL4YSct9Kld/AeZFeUF1raltuK
	 VmcDIpZ1eb/FQG6oG0acQz0Cx47Oo1skEn7xRXKQis68J43V91byZwc3AqbWB9jiF9
	 3zgT29LzVYqE/ylbmEkRh3RoDgeXPRBQLlIKwRML4fyeckZJKHwh8ACKiLTJcF2yDs
	 ToaoSYWzl34Fdwuhbu8ceurMxCU2VFj2MJqLg53vcQGm9VJGcWl3i/PT6pbNG4/4Uy
	 SDfi4AaQs/B4g==
Message-ID: <sashiko-outbox-284172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mtd: rawnand: nuvoton: only check BCH status of
 configured ECC steps
To: "Fang Xieyan" <fangxy@xiaopeng.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, "Lin Qiaojie" <linqj@xiaopeng.com>
In-Reply-To: <20261222104338.96842-1-fangxy@xiaopeng.com>
References: <20261222104338.96842-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:54:33 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogY29tbWl0IG1l
c3NhZ2UgbWlzY2hhcmFjdGVyaXplcyBtYTM1X25maV9lY2NfY2hlY2soKSBidWcKICBmaXgKLSBb
TG93XSBtdGQ6IG1pc3NpbmcgRml4ZXMgdHJhaWxlciBmb3IgbWEzNV9uZmlfZWNjX2NoZWNrKCkg
YnVnIGZpeAotLQoKY29tbWl0IDhiNWJhMzc2MjhjNzc1NTc0ODhmOTY4NTg1ZmJiMjZjYWNmZTA2
OWMKQXV0aG9yOiBGYW5nIFhpZXlhbiA8ZmFuZ3h5QHhpYW9wZW5nLmNvbT4KCj4gbXRkOiByYXdu
YW5kOiBudXZvdG9uOiBvbmx5IGNoZWNrIEJDSCBzdGF0dXMgb2YgY29uZmlndXJlZCBFQ0Mgc3Rl
cHMKPgo+IFRoZSBOQU5ERUNDRVN4IHJlZ2lzdGVycyBob2xkIGZvdXIgOC1iaXQgc3RhdHVzIGZp
ZWxkcyBlYWNoLCBvbmUgcGVyCj4gRUNDIHN0ZXAuICBUaGUgbnVtYmVyIG9mIHJlZ2lzdGVycyBl
eGFtaW5lZCAobnZ0bmFuZC0+ZWNjc3RhdHVzKSBjb21lcwo+IGZyb20gY2hpcC0+ZWNjLnN0ZXBz
LCBzbyBhIDIgS2lCIHBhZ2Ugd2l0aCAxMDI0LWJ5dGUgc2VjdG9ycyBnaXZlcwo+IHN0ZXBzID0g
MiBhbmQgYSBzaW5nbGUgcmVnaXN0ZXIuICBPbmx5IHR3byBvZiBpdHMgZm91ciBzdGF0dXMgZmll
bGRzCj4gdGhlbiBiZWxvbmcgdG8gY29uZmlndXJlZCBFQ0Mgc3RlcHMsIGJ1dCB0aGUgaW5uZXIg
bG9vcCBpbgo+IG1hMzVfbmZpX2VjY19jaGVjaygpIGV4YW1pbmVzIGFsbCBmb3VyIGZpZWxkcyB1
bmNvbmRpdGlvbmFsbHkuCj4KPiBTdG9wIHRoZSBpbm5lciBsb29wIG9uY2UgaiAqIDQgKyBpIHJl
YWNoZXMgY2hpcC0+ZWNjLnN0ZXBzLiAgVGhpcwo+IHNraXBzIHRoZSB1bnVzZWQgc3RhdHVzIGZp
ZWxkcyBhbmQgaXMgYSBzbWFsbCBwZXJmb3JtYW5jZSBpbXByb3ZlbWVudAo+IGZvciB0aGlzIHVu
Y29tbW9uIGNvbmZpZ3VyYXRpb24uCgpbU2V2ZXJpdHk6IE1lZGl1bV0KSXMgdGhpcyBjb21taXQg
bWVzc2FnZSBhY2N1cmF0ZSBpbiBkZXNjcmliaW5nIHRoZSBjaGFuZ2UgYXMgYSBzbWFsbApwZXJm
b3JtYW5jZSBpbXByb3ZlbWVudCByYXRoZXIgdGhhbiBhIGJ1ZyBmaXg/CgpPbiBjbGVhbiByZWFk
cyAoc3RhdHVzID09IDApLCBtYTM1X25maV9lY2NfY2hlY2soKSBhbHJlYWR5IHNraXBzIHRoZQpp
bm5lciBsb29wIHZpYSAiaWYgKCFzdGF0dXMpIGNvbnRpbnVlOyIsIHNvIHRoZSBhZGRlZCBicmVh
ayBpcyBuZXZlcgpyZWFjaGVkIG9uIHRoZSBlcnJvci1mcmVlIHBhdGguCgpXaGVuIGNoaXAtPmVj
Yy5zdGVwcyBpcyAyIGFuZCBib3RoIGNvbmZpZ3VyZWQgc3RlcHMgaGF2ZSBjb3JyZWN0YWJsZQpl
cnJvcnMsIHRoZSBwcmV2aW91cyBsb29wIGNvbnRpbnVlZCB0byBpID0gMiB3aGVyZSBhbiB1bnVz
ZWQgMHgwMCBzdGF0dXMKZmllbGQgZW50ZXJlZCB0aGUgZWxzZSBicmFuY2ggYW5kIGZhbHNlbHkg
cmV0dXJuZWQgLUVCQURNU0cuICBEZXNjcmliaW5nCnRoaXMgYXMgYSBidWcgZml4IHdvdWxkIGFs
c28gbWFrZSBpdHMgc3RhYmxlLWJhY2twb3J0IHJlbGV2YW5jZSBjbGVhci4KCj4gUmV2aWV3ZWQt
Ynk6IExpbiBRaWFvamllIDxsaW5xakB4aWFvcGVuZy5jb20+Cj4gU2lnbmVkLW9mZi1ieTogRmFu
ZyBYaWV5YW4gPGZhbmd4eUB4aWFvcGVuZy5jb20+CgpbU2V2ZXJpdHk6IExvd10KU2luY2UgdGhp
cyBmaXhlcyB0aGUgdW5ib3VuZGVkIGlubmVyIGxvb3AgaW4gbWEzNV9uZmlfZWNjX2NoZWNrKCks
IHNob3VsZAppdCBpbmNsdWRlIGEgRml4ZXMgdGFnPwoKICBGaXhlczogNWFiYjVkNDE0ZDU1ICgi
bXRkOiByYXduYW5kOiBudXZvdG9uOiBhZGQgbmV3IGRyaXZlciBmb3IgdGhlIE51dm90b24gTUEz
NSBTb0MiKQoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIyMjEwNDMzOC45Njg0Mi0xLWZhbmd4eUB4aWFvcGVuZy5jb20/cGFydD0x
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
