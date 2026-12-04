Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEAE606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gf4Ydx3B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CN1ZQjlg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dtwmZ4EZLHn5GhM8xxPBk38vWaP7inz9aWW9UdBTz7s=; b=gf4Ydx3BlnEc7/+YON4JIhdHKC
	pZQJ63JrJuN26ZJHKISkH92HYOke7ilE0bVq8TPOqTM1EfsVxRUj0uHMdQbJvboHr1etol2GGd4gg
	MjADTJwywC4QCzqPMatkBeAvhArU+4GAFnF2rhBSYGSxbs4c4zEQm9xUvq5Mabk5MG6aoZjKiV7Cl
	l0Lgp+Nzdla2WNPka1CdqDODsa6Y2esTU+HSFCd/AQ2YpJ7MwgX+mnuITYPAaKu7vfkcET93ARa6b
	3mr2gx8x4kxI2jsu5xpMSM0iItJJAyysuIHdnh4PviXZN+glVitkMW0yj82aqfxfpvtt9tdhMC/s8
	2lnNI24g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPY3-0000000HM2C-3xdp;
	Fri, 04 Dec 2026 09:25:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPY3-0000000HM1N-06fF
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:25:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2849460229;
	Fri,  4 Dec 2026 09:25:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE261F000CE;
	Fri,  4 Dec 2026 09:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796376345;
	bh=QJxzCyq0gXV01nWYNvu1pp+U1VEYQAydbNg47jiA8jU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CN1ZQjlgIDv2BiR0OytC38UVMcTa9fU1TKiYN5fWzJuGUSX89he5l8f/JEQrqylC0
	 Z1SwdBZcF61i2nU4s/Kr0JIuaSNHzCoxShj+4JcpFOITzXXHt5Mz3J2qDx6XaTNl9U
	 //rHw2PzgVtQgVXdpJYHzhiEZ34oM4N2IhErwnuLPKyXhbBI9zOj369XTqvgvEdMBa
	 X6UbpYz9NyqtBW45q83U/0ZUzEzbd9pLeNCotBlItskMWSmG4bPMrlK0OEsBOxZUbT
	 IFsPmNQstITi5K17Qv9zJx9pmAWMcue6MVEz53Grh7DGz0eC6c9P63VEhc0RgJwYIX
	 1GVRHaXiSRBNw==
Message-ID: <sashiko-outbox-249502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] mtd: mtdchar: clamp bounce buffer size to the
 remaining transfer
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261204091640.444442-3-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
 <20261204091640.444442-3-leeonion.muyu@gmail.com>
Date: Fri, 04 Dec 2026 09:25:45 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIG10ZDogbXRkY2hhcjogRml4
ZXMgdGFnIGNpdGVzIDFkYTE3N2U0YzNmNCBpbnN0ZWFkIG9mCiAgM2U0NWNmNWU4NWE0Ci0gW0xv
d10gbXRkOiBtdGRjaGFyOiBjb21taXQgbWVzc2FnZSBpbmFjY3VyYXRlbHkgY2xhaW1zIHZtYWxs
b2Mgc3BhY2UKICB3YXN0ZQotLQoKY29tbWl0IDJjZWJmZjVmMWVhOTg1ZGRkNzE4MGViODI3MWJm
NGFhMWQ1ZDc1YjAKQXV0aG9yOiBQaW5nIExpIDxsZWVvbmlvbi5tdXl1QGdtYWlsLmNvbT4KCj4g
bXRkOiBtdGRjaGFyOiBjbGFtcCBib3VuY2UgYnVmZmVyIHNpemUgdG8gdGhlIHJlbWFpbmluZyB0
cmFuc2Zlcgo+Cj4gbXRkY2hhcl9yZWFkKCkgYW5kIG10ZGNoYXJfd3JpdGUoKSBpbml0aWFsaXpl
IHRoZSBib3VuY2UgYnVmZmVyCj4gc2l6ZSB3aXRoIHRoZSByYXcgY291bnQgZnJvbSB1c2Vyc3Bh
Y2UsIHRoZW4gY2xhbXAgY291bnQgdG8gd2hhdAo+IGFjdHVhbGx5IHJlbWFpbnMgaW4gdGhlIGRl
dmljZS4gIFRoZSBib3VuY2UgYnVmZmVyIHRoZXJlZm9yZSBnZXRzCj4gYWxsb2NhdGVkIHdpdGgg
dGhlIHVuY2xhbXBlZCBzaXplOiBhIHJlYWQoKSBvZiBhIGZldyBNaUIgbmVhciB0aGUKPiBlbmQg
b2YgYSBzbWFsbCBkZXZpY2UgYWxsb2NhdGVzIGEgZmV3IE1pQiBvZiBib3VuY2UgYnVmZmVyIHRv
Cj4gY2Fycnkgb25seSBhIGZldyBLaUIsIHdoaWNoIHdhc3RlcyBtZW1vcnkgYW5kIHZtYWxsb2Mg
c3BhY2UgYW5kCj4gbWF5IGV2ZW4gZmFpbCB3aXRoIC1FTk9NRU0gZm9yIGEgdHJpdmlhbGx5IHNt
YWxsIHRyYW5zZmVyLgoKW1NldmVyaXR5OiBMb3ddCklzIHRoZSBtZW50aW9uIG9mIHZtYWxsb2Mg
c3BhY2UgYWNjdXJhdGUgaGVyZT8gIEJvdGggbXRkY2hhcl9yZWFkKCkgYW5kCm10ZGNoYXJfd3Jp
dGUoKSBzdGlsbCBhbGxvY2F0ZSB2aWEgbXRkX2ttYWxsb2NfdXBfdG8oKSwgd2hpY2ggb25seSBj
YWxscwprbWFsbG9jKCkgYW5kIG5ldmVyIHVzZXMgdm1hbGxvYyBzcGFjZS4KCj4gU2V0IHRoZSBi
b3VuY2UgYnVmZmVyIHNpemUgYWZ0ZXIgY291bnQgaGFzIGJlZW4gY2xhbXBlZC4KPgo+IEZpeGVz
OiAxZGExNzdlNGMzZjQgKCJMaW51eC0yLjYuMTItcmMyIikKPiBDYzogc3RhYmxlQHZnZXIua2Vy
bmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IFBpbmcgTGkgPGxlZW9uaW9uLm11eXVAZ21haWwuY29t
PgoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGlzIEZpeGVzIHRhZyBwb2ludCB0byAzZTQ1Y2Y1
ZTg1YTQgKCJtdGQ6IG10ZGNoYXI6IHJldHJ5IGxhcmdlCmJ1ZmZlciBhbGxvY2F0aW9ucyIpIGlu
c3RlYWQ/ICBQcmlvciB0byB0aGF0IGNvbW1pdCwgbXRkX3JlYWQoKSBhbmQKbXRkX3dyaXRlKCkg
Y2xhbXBlZCBjb3VudCBiZWZvcmUgYWxsb2NhdGluZyBrYnVmOyBpbml0aWFsaXppbmcgc2l6ZSBm
cm9tCnRoZSB1bmNsYW1wZWQgY291bnQgd2FzIGludHJvZHVjZWQgd2hlbiBzd2l0Y2hpbmcgdG8g
bXRkX2ttYWxsb2NfdXBfdG8oKS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDQwOTE2NDAuNDQ0NDQyLTEtbGVlb25pb24ubXV5
dUBnbWFpbC5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
