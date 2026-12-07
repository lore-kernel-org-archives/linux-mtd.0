Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14124606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 15:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=omYarTsc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdbFo6bC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4QBDex5dLQAEdawVl5pNicMUFlOWtvCd0thBoq/iLpA=; b=omYarTsc83NLEvS9OiX6AaFYRN
	JuV0weZLZ36EZReDN0djV7PhYL4wmcLFUVsw9wUFl184WjHOHNIuVef+tydWg8rZSDVdXr9kzqZL8
	IMdSrIEcX3nPJjZh0CCLJXlP6W5NrgZ1DAaMAO7th3tETfWxRKSo2/ljiYtoQymKfG0dvzjk2jkBo
	9y5r2u4gHIgl28RVbY3ntejT/oPbax1Aq/Y609ElcJ4gRfi6EpZi8nVd1aXOxHw4Qs2rIHiGOXzTm
	Qj1UATk8mVW5eNJFScGm3B6mmj3ir9bKLWap6X3VV7n2OPDbDt6w4BZGavA1BZPPDnHQXCX0njgRX
	y60Wyd+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab2W-00000006Jk9-38be;
	Mon, 07 Dec 2026 15:54:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab2V-00000006Jjz-1UxY
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 15:54:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 06C214363A;
	Mon,  7 Dec 2026 15:54:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867791F0093B;
	Mon,  7 Dec 2026 15:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658846;
	bh=PnhibgoOzLWMhsx8en3zwIdwso9Styd+Q8hCxnwHlLU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bdbFo6bC6INfwdb1E/m3+f2oO1AJ2kxLyK8EgeXhghDHwKn3yKMNB4HWRwZJy9ST5
	 GkZ6Fbm9+vu0j89KipqyVZQlCdRxhEfYJ5nUR+NFCT+uvghTwBmqubQurOPtRzcFPG
	 kar65xomzSpwUCQzGDWdEqQQD2V4gYun7RmTr+zByaFBYF1/CCAGLK0TqeKrFNSIlg
	 jmaaspdJztnp7HmbkrftaYDiLAEq6SUsDVYyNudAI2oI5v+z/WJ0HkutrlY+BNNdu8
	 nnPisnnYcNQYWAu7QXUK8vnUvdVlVVXuvLcn+c5l+SsIsoefY5Lh7D7SmABb63lwbU
	 oEt3qOPK3zmCg==
Message-ID: <sashiko-outbox-254403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] mtd: rawnand: fsmc: Reinitialise completion and
 sync DMA on timeout
To: "Lee Jones" <lee@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Vipin
 Kumar" <vipin.kumar@st.com>, "Viresh Kumar" <vireshk@kernel.org>, "Artem
 Bityutskiy" <artem.bityutskiy@linux.intel.com>, "David Woodhouse" <David.Woodhouse@intel.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261207133948.3527519-10-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
 <20261207133948.3527519-10-lee@kernel.org>
Date: Mon, 07 Dec 2026 15:54:05 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiByYXduYW5kOiBmc21j
OiBwYXRjaGVkIGRtYV94ZmVyKCkgcGF0aCBpcyB1bnJlYWNoYWJsZSBkZWFkCiAgY29kZQotLQoK
Y29tbWl0IGYyMDkwOTI5ZTYzN2E0NmRmZTc4ZmFmYzFjODNkOWI3NDYyYTI2MWIKQXV0aG9yOiBM
ZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgoKbXRkOiByYXduYW5kOiBmc21jOiBSZWluaXRpYWxp
c2UgY29tcGxldGlvbiBhbmQgc3luYyBETUEgb24gdGltZW91dAoKVGhpcyBjb21taXQgcmVpbml0
aWFsaXNlcyBob3N0LT5kbWFfYWNjZXNzX2NvbXBsZXRlIGJlZm9yZSBwcmVwYXJpbmcgZWFjaApE
TUEgdHJhbnNmZXIgaW4gZG1hX3hmZXIoKSBhbmQgcmVwbGFjZXMgZG1hZW5naW5lX3Rlcm1pbmF0
ZV9hbGwoKSB3aXRoCmRtYWVuZ2luZV90ZXJtaW5hdGVfc3luYygpIG9uIHRpbWVvdXQuCgo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9mc21jX25hbmQuYyBiL2RyaXZlcnMvbXRk
L25hbmQvcmF3L2ZzbWNfbmFuZC5jCj4gaW5kZXggMzFkYjIzNTkzZmYyYS4uNGQ1OGVkN2FkODA5
ZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9mc21jX25hbmQuYwo+ICsrKyBi
L2RyaXZlcnMvbXRkL25hbmQvcmF3L2ZzbWNfbmFuZC5jCj4gQEAgLTUxNCw2ICs1MTQsOCBAQCBz
dGF0aWMgaW50IGRtYV94ZmVyKHN0cnVjdCBmc21jX25hbmRfZGF0YSAqaG9zdCwgdm9pZCAqYnVm
ZmVyLCBpbnQgbGVuLAo+ICAJCWRtYV9kc3QgPSBkbWFfYWRkcjsKPiAgCX0KPiAgCj4gKwlyZWlu
aXRfY29tcGxldGlvbigmaG9zdC0+ZG1hX2FjY2Vzc19jb21wbGV0ZSk7Cj4gKwo+ICAJdHggPSBk
bWFlbmdpbmVfcHJlcF9kbWFfbWVtY3B5KGNoYW4sIGRtYV9kc3QsIGRtYV9zcmMsIGxlbiwgZmxh
Z3MpOwo+ICAJaWYgKCF0eCkgewo+ICAJCWRldl9lcnIoaG9zdC0+ZGV2LCAiZGV2aWNlX3ByZXBf
ZG1hX21lbWNweSBlcnJvclxuIik7Cj4gQEAgLTUzNyw3ICs1MzksNyBAQCBzdGF0aWMgaW50IGRt
YV94ZmVyKHN0cnVjdCBmc21jX25hbmRfZGF0YSAqaG9zdCwgdm9pZCAqYnVmZmVyLCBpbnQgbGVu
LAo+ICAJd2FpdF9mb3JfY29tcGxldGlvbl90aW1lb3V0KCZob3N0LT5kbWFfYWNjZXNzX2NvbXBs
ZXRlLAo+ICAJCQkJICAgIG1zZWNzX3RvX2ppZmZpZXMoMzAwMCkpOwo+ICAJaWYgKHRpbWVfbGVm
dCA9PSAwKSB7Cj4gLQkJZG1hZW5naW5lX3Rlcm1pbmF0ZV9hbGwoY2hhbik7Cj4gKwkJZG1hZW5n
aW5lX3Rlcm1pbmF0ZV9zeW5jKGNoYW4pOwo+ICAJCWRldl9lcnIoaG9zdC0+ZGV2LCAid2FpdF9m
b3JfY29tcGxldGlvbl90aW1lb3V0XG4iKTsKPiAgCQlyZXQgPSAtRVRJTUVET1VUOwo+ICAJCWdv
dG8gdW5tYXBfZG1hOwoKW1NldmVyaXR5OiBMb3ddCkNhbiBkbWFfeGZlcigpIGV2ZXIgYmUgcmVh
Y2hlZCBhdCBydW50aW1lPwoKZnNtY19uYW5kX3Byb2JlKCkgemVyby1pbml0aWFsaXplcyBob3N0
IHdpdGggZGV2bV9remFsbG9jX29iaigpLCBsZWF2aW5nCmhvc3QtPm1vZGUgYXQgMC4gIE5vdGhp
bmcgaW4gZHJpdmVycy9tdGQvbmFuZC9yYXcvZnNtY19uYW5kLmMgYXNzaWducwpob3N0LT5tb2Rl
IHNpbmNlIGNvbW1pdCBhMWIxZTFkNWJkZmUgKCJtdGQ6IG5hbmQ6IGZzbWM6IGZpbmFsbHkgcmVt
b3ZlCmZzbWNfbmFuZF9wbGF0Zm9ybV9kYXRhIikuCgpCZWNhdXNlIFVTRV9ETUFfQUNDRVNTIGlz
IDEsIGV2ZXJ5IGhvc3QtPm1vZGUgPT0gVVNFX0RNQV9BQ0NFU1MgY2hlY2sgaW4KZnNtY19uYW5k
X3Byb2JlKCkgYW5kIGZzbWNfZXhlY19vcCgpIGlzIGFsd2F5cyBmYWxzZS4gIERNQSBjaGFubmVs
cyBhcmUKbmV2ZXIgcmVxdWVzdGVkIGFuZCBkbWFfeGZlcigpIGlzIHVucmVhY2hhYmxlIGRlYWQg
Y29kZS4KClNpbmNlIHRoaXMgdGltZW91dCBjYW5ub3QgaGFwcGVuIGF0IHJ1bnRpbWUsIENjOiBz
dGFibGVAdmdlci5rZXJuZWwub3JnCnNlZW1zIHVud2FycmFudGVkLiAgVW5sZXNzIERNQSBzdXBw
b3J0IGlzIGdvaW5nIHRvIGJlIHdpcmVkIHVwIGFuZCB0ZXN0ZWQsCnJlbW92aW5nIHRoZSBkZWFk
IERNQSBwYXRoIHdvdWxkIGJlIGNsZWFuZXIgdGhhbiBwYXRjaGluZyBpdC4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDcxMzM5
NDguMzUyNzUxOS0xLWxlZUBrZXJuZWwub3JnP3BhcnQ9OQoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LW10ZC8K
