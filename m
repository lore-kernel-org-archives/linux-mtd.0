Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D85F606A31A
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 02:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pCoGTcRV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lodllF9z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2jiCYe/lY3P6p7DPfMbgiTPTn2iOc5w+DtyVD73p6Tg=; b=pCoGTcRVajgk7nLCBF2A6Nk3ZH
	w1mGJmimdrvF7kRNnLtczRg/j8OO0AlZ8yoLPdREq3HCpPd6JYY3KbMHk+lN5NP5Ox7AEfaPvw1G/
	pF8faKXbLrS7+KP27dgcvE2ZZqmKuZ+e6lLfxc5OxaNAQTxEve3IYzZqMy8U3yPEDc7ETbcQdBPHU
	43OqOSRxPe/GkLRmI5bN1CAutvwyW61Kfd9bVp3Uf/oSU0Ugie+gYJnTTx1C6UhPz2T7mKCHp5ua7
	988tRx9NP8l3tTySgKi+MPQJvPtHEoIQJxoqecfdTm7cPZvl41zdIqBd64yMzXGWDah1Tfoq3DmHl
	cOynw0EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDrE-00000006M6m-1T19;
	Tue, 01 Dec 2026 02:44:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDrB-00000006M6R-3ip7
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 02:44:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE22561E0E;
	Tue,  1 Dec 2026 02:44:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A781F000C1;
	Tue,  1 Dec 2026 02:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093076;
	bh=Aq6mZG0MsxEmxQ/blR+OztLPIu0ft0GDfLCVdGnNQfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lodllF9z3k4E0dn4UNoJcp2yRj6JlVkdoNdoC4/ZonlgQr46+soMlzhMBqA8PuLbb
	 5DAJNW+tXoCybHXJVempusMuDlj40JmZrqWSWsMfDithuGgBpZnx8ZiUY1FVHEYZyq
	 fmRSaVj3BEa43nbobJ3JRdccokVJHejph09xEplbr9H/P3LZWlXycxkCF1cZ45gk6d
	 1ofY/H+1Pw4pc3uSFC1TAW9Xjd2CWPEiaAojF/ppjZShPb1ekOaFcCPjOweqyArWJA
	 giRz6CAiq/4m2N3s6xBmcWnxyOa6JBxKZw20CzbJ8RWB83yFByMHyZZiubKa33qjGi
	 AQ77FnZ6QEF+g==
Message-ID: <sashiko-outbox-242390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] mtd: spinand: support FS35ND01G-S1Y2 with external
 ECC
To: "Pengji Li" <wjjsn@qq.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org
Cc: "Richard Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Daniel
 Palmer" <daniel@0x0f.com>
In-Reply-To: <tencent_3C5C30A7964DFBBF3EA5CD0136AB5ECDB20A@qq.com>
References: <tencent_3C5C30A7964DFBBF3EA5CD0136AB5ECDB20A@qq.com>
Date: Tue, 01 Dec 2026 02:44:35 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGluYW5kOiBmb3Jl
c2VlOiBkdXBsaWNhdGUgd3JpdGUvdXBkYXRlIGNhY2hlIHZhcmlhbnRzIGZvcgogIEZTMzVORDAx
RwotLQoKY29tbWl0IGU2NGQxYzk4MjVhMmFmNWQ0MTJmYTVjYjc0NjJhZjQ4M2UwNjcyZTEKQXV0
aG9yOiBQZW5namkgTGkgPHdqanNuQHFxLmNvbT4KCm10ZDogc3BpbmFuZDogc3VwcG9ydCBGUzM1
TkQwMUctUzFZMiB3aXRoIGV4dGVybmFsIEVDQwoKVGhpcyBjb21taXQgYWRkcyBhIFNQSU5BTkRf
Tk9fT05fRElFX0VDQyBmbGFnIHRvIHJlamVjdCBvbi1kaWUgRUNDCmluaXRpYWxpemF0aW9uIHdo
ZW4gdW5zdXBwb3J0ZWQgYW5kIGFkZHMgc3VwcG9ydCBmb3IgdGhlIEZPUkVTRUUKRlMzNU5EMDFH
LVMxWTIgU1BJIE5BTkQgZmxhc2ggdXNpbmcgZXh0ZXJuYWwgRUNDLgoKTGluazogaHR0cHM6Ly9s
b3JlLmtlcm5lbC5vcmcvbGludXgtbXRkLzIwMjEwODExMDg0OTI0LjUyMjkzLTEtZGFuaWVsQDB4
MGYuY29tLwoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9zcGkvZm9yZXNlZS5jIGIv
ZHJpdmVycy9tdGQvbmFuZC9zcGkvZm9yZXNlZS5jCj4gaW5kZXggNWZmMTgzMTYwOTJjZC4uOTBl
ZGRhZGU2YjQ3YSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3NwaS9mb3Jlc2VlLmMK
PiArKysgYi9kcml2ZXJzL210ZC9uYW5kL3NwaS9mb3Jlc2VlLmMKPiBAQCAtOTQsNiArOTQsMjEg
QEAgc3RhdGljIGludCBmMzVzcWIwMDJnX2VjY19nZXRfc3RhdHVzKHN0cnVjdCBzcGluYW5kX2Rl
dmljZSAqc3BpbmFuZCwgdTggc3RhdHVzKQo+ICAJcmV0dXJuIC1FSU5WQUw7Cj4gIH0KPiAgCj4g
K3N0YXRpYyBTUElOQU5EX09QX1ZBUklBTlRTKGZzMzVuZDAxZ19yZWFkX2NhY2hlX3ZhcmlhbnRz
LAo+ICsJCVNQSU5BTkRfUEFHRV9SRUFEX0ZST01fQ0FDSEVfMVNfNFNfNFNfT1AoMCwgMiwgTlVM
TCwgMCwgMCksCj4gKwkJU1BJTkFORF9QQUdFX1JFQURfRlJPTV9DQUNIRV8xU18xU180U19PUCgw
LCAxLCBOVUxMLCAwLCAwKSwKPiArCQlTUElOQU5EX1BBR0VfUkVBRF9GUk9NX0NBQ0hFXzFTXzJT
XzJTX09QKDAsIDEsIE5VTEwsIDAsIDApLAo+ICsJCVNQSU5BTkRfUEFHRV9SRUFEX0ZST01fQ0FD
SEVfMVNfMVNfMlNfT1AoMCwgMSwgTlVMTCwgMCwgMCksCj4gKwkJU1BJTkFORF9QQUdFX1JFQURf
RlJPTV9DQUNIRV8xU18xU18xU19PUCgwLCAxLCBOVUxMLCAwLCAwKSk7Cj4gKwo+ICtzdGF0aWMg
U1BJTkFORF9PUF9WQVJJQU5UUyhmczM1bmQwMWdfd3JpdGVfY2FjaGVfdmFyaWFudHMsCj4gKwkJ
U1BJTkFORF9QUk9HX0xPQURfMVNfMVNfNFNfT1AodHJ1ZSwgMCwgTlVMTCwgMCksCj4gKwkJU1BJ
TkFORF9QUk9HX0xPQURfMVNfMVNfMVNfT1AodHJ1ZSwgMCwgTlVMTCwgMCkpOwo+ICsKPiArc3Rh
dGljIFNQSU5BTkRfT1BfVkFSSUFOVFMoZnMzNW5kMDFnX3VwZGF0ZV9jYWNoZV92YXJpYW50cywK
PiArCQlTUElOQU5EX1BST0dfTE9BRF8xU18xU180U19PUChmYWxzZSwgMCwgTlVMTCwgMCksCj4g
KwkJU1BJTkFORF9QUk9HX0xPQURfMVNfMVNfMVNfT1AoZmFsc2UsIDAsIE5VTEwsIDApKTsKCltT
ZXZlcml0eTogTG93XQpUaGlzIGlzbid0IGEgYnVnLCBidXQgZnMzNW5kMDFnX3dyaXRlX2NhY2hl
X3ZhcmlhbnRzIGFuZApmczM1bmQwMWdfdXBkYXRlX2NhY2hlX3ZhcmlhbnRzIGFyZSBpZGVudGlj
YWwgdG8gd3JpdGVfY2FjaGVfdmFyaWFudHMgYW5kCnVwZGF0ZV9jYWNoZV92YXJpYW50cyBhbHJl
YWR5IGRlZmluZWQgYXQgdGhlIHRvcCBvZiB0aGlzIGZpbGUuICBDb3VsZCB0aGUKRlMzNU5EMDFH
LVMxWTIgZW50cnkgcmV1c2Ugd3JpdGVfY2FjaGVfdmFyaWFudHMgYW5kIHVwZGF0ZV9jYWNoZV92
YXJpYW50cwpkaXJlY3RseT8KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvdGVuY2VudF8zQzVDMzBBNzk2NERGQkJGM0VBNUNEMDEzNkFCNUVD
REIyMEFAcXEuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
