Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7924606A695
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 15:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cXx2/FZH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+v8D0Th
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2HeHBmYOdjFsKLwOSs4sX+dY7O5EP3HSgPdD3WL8yhs=; b=cXx2/FZHKBi/V3KQ2E1SMTFwVn
	08JOEENWmLIuE5kTSA/BgQT6GKAyWICeiiZR7OAZD2o5xiPYHETxY2XSYpQorjatuvFOF5iCjCb1C
	JO+LQvjSv1armzeomY/5/F43W8HfuQ+dB1eNGGPVpdXH8u5SYNe7vEXWRsUUVTkJwV6Ph0yn+Gz61
	LrKmFVeH3WcBQxT+fQbDw4rOnPsX511DnEG3O9MdeAB+o4PpljQUaSMqXOKXtohk8gdHSM3Vv1MmU
	Xe/Hj94XR4IKC824R6UnZi9qYitnW8RAHdMkPOtcgo5qvH4gWSuOTWn0i6n05lgM08PhP3GF+8C7s
	zA/xthEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaP3-000000068bq-0lzF;
	Mon, 07 Dec 2026 15:13:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaP2-000000068bj-06hE
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 15:13:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1CAAA61D7E;
	Mon,  7 Dec 2026 15:13:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C841F00A10;
	Mon,  7 Dec 2026 15:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656398;
	bh=TuMkjGhr9ER66XO0N0iwSKvLRm/Gu2rbH982nEZGFp8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=V+v8D0ThnpbGumq37kLnPxalNAtIWxEU5R7CJCHAkKX2lCCwxdvMHbISYXqXS5ZFr
	 1377+rb+e83JI1iN2pZhMUoQveKi4JJQd4RAg6ZVitnaeNRSjUYmcydgq8EiZ82kiV
	 zPzdzx5d6Qp8zBKChrLUna6d9FHDo3Uz0uQ3t4TztyermP7VBlBFrxwUIwsaRABO1F
	 qsrXEkDy8gzZV4pXt5T+x3DxRc8+XF93bsjM40TXJB+EOHIcD5f1Wj7jysFb726XEw
	 3b/Qu51IM9YT6Kbghlr/WrUEElCiSB24N3a9zRhCTmml/WwIoq/kDM8NN+Cl3bzPls
	 ljP2IOOPqcnaQ==
Message-ID: <sashiko-outbox-254326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/10] mtd: nand: qpic_common: Clear and validate
 last_cmd_desc before submission
To: "Lee Jones" <lee@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Gabor
 Juhos" <j4g8y7@gmail.com>, "Kees Cook" <kees+treewide@kernel.org>, "Abhishek
 Sahu" <absahu@codeaurora.org>, linux-mtd@lists.infradead.org
In-Reply-To: <20261207133948.3527519-7-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
 <20261207133948.3527519-7-lee@kernel.org>
Date: Mon, 07 Dec 2026 15:13:18 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBuYW5kOiBxcGlj
X2NvbW1vbjogbGVhayBvZiBCQU0gZGVzY3JpcHRvcnMgaW4KICBxY29tX3N1Ym1pdF9kZXNjcygp
Ci0tCgpjb21taXQgY2Y4Y2U4YWJmOTM0MzYzYjU2OTlkZDlhNWIyY2QxNTk5YTU4ZmEzZApBdXRo
b3I6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+CgptdGQ6IG5hbmQ6IHFwaWNfY29tbW9uOiBD
bGVhciBhbmQgdmFsaWRhdGUgbGFzdF9jbWRfZGVzYyBiZWZvcmUgc3VibWlzc2lvbgoKVGhpcyBj
b21taXQgY2xlYXJzIGJhbV90eG4tPmxhc3RfY21kX2Rlc2MgaW4gcWNvbV9jbGVhcl9iYW1fdHJh
bnNhY3Rpb24oKQphbmQgY2hlY2tzIHRoYXQgaXQgaXMgbm9uLU5VTEwgYmVmb3JlIHN1Ym1pdHRp
bmcgZGVzY3JpcHRvcnMgaW4KcWNvbV9zdWJtaXRfZGVzY3MoKS4KCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvbXRkL25hbmQvcXBpY19jb21tb24uYyBiL2RyaXZlcnMvbXRkL25hbmQvcXBpY19jb21t
b24uYwo+IGluZGV4IDcyNzk2ZDYxMmQ1MTcuLjE5YWNjNjBjMmQ0ODggMTAwNjQ0Cj4gLS0tIGEv
ZHJpdmVycy9tdGQvbmFuZC9xcGljX2NvbW1vbi5jCj4gKysrIGIvZHJpdmVycy9tdGQvbmFuZC9x
cGljX2NvbW1vbi5jCgpbIC4uLiBdCgo+IEBAIC01NzgsNiArNTc5LDExIEBAIGludCBxY29tX3N1
Ym1pdF9kZXNjcyhzdHJ1Y3QgcWNvbV9uYW5kX2NvbnRyb2xsZXIgKm5hbmRjKQo+ICAJCQlpZiAo
cmV0KQo+ICAJCQkJZ290byBlcnJfdW5tYXBfZnJlZV9kZXNjOwo+ICAJCX0KPiArCj4gKwkJaWYg
KCFiYW1fdHhuLT5sYXN0X2NtZF9kZXNjKSB7Cj4gKwkJCXJldCA9IC1FSU5WQUw7Cj4gKwkJCWdv
dG8gZXJyX3VubWFwX2ZyZWVfZGVzYzsKPiArCQl9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyB0
aGlzIGVycm9yIHBhdGggbGVhayBwcmVwYXJlZCBCQU0gRE1BIGRlc2NyaXB0b3JzCihzdHJ1Y3Qg
YmFtX2FzeW5jX2Rlc2MpPwoKQnkgdGhlIHRpbWUgYmFtX3R4bi0+bGFzdF9jbWRfZGVzYyBpcyBj
aGVja2VkLCBxY29tX3N1Ym1pdF9kZXNjcygpIG1heQphbHJlYWR5IGhhdmUgcHJlcGFyZWQgcnhf
Y2hhbiBvciB0eF9jaGFuIGRlc2NyaXB0b3JzLiAgSW4KcWNvbV9zcGlfcmVhZF9sYXN0X2N3KCks
IGEgZmFpbGVkIE5BTkRfRVhFQ19DTUQgcHJlcGFyYXRpb24gbGVhdmVzCmxhc3RfY21kX2Rlc2Mg
TlVMTCB3aGlsZSByeF9zZ2xfcG9zIHN0aWxsIGFkdmFuY2VzLCBoaXR0aW5nIHRoaXMganVtcC4K
CmVycl91bm1hcF9mcmVlX2Rlc2MgdW5tYXBzIHRoZSBzY2F0dGVybGlzdHMgYW5kIGZyZWVzIGRl
c2NfaW5mbyB3aXRob3V0CnRlcm1pbmF0aW5nIHRoZSBCQU0gY2hhbm5lbHMuICBCZWNhdXNlIGJh
bV9wcmVwX3NsYXZlX3NnKCkgcHV0cyBlYWNoCmFsbG9jYXRlZCBiYW1fYXN5bmNfZGVzYyBvbiB2
Yy0+ZGVzY19hbGxvY2F0ZWQgdmlhIHZjaGFuX3R4X3ByZXAoKSwKdW5zdWJtaXR0ZWQgZGVzY3Jp
cHRvcnMgc3RheSBsZWFrZWQgdW50aWwgYSB0aW1lb3V0IG9yIGNoYW5uZWwgdGVhcmRvd24uCgpT
aG91bGQgdGhlIEJBTSBlcnJvciBwYXRoIGNhbGwgZG1hZW5naW5lX3Rlcm1pbmF0ZV9zeW5jKCkg
b24gdHhfY2hhbiwKcnhfY2hhbiwgYW5kIGNtZF9jaGFuIGJlZm9yZSB1bm1hcHBpbmcgYW5kIGZy
ZWVpbmcgZGVzY19saXN0PwoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNzEzMzk0OC4zNTI3NTE5LTEtbGVlQGtlcm5lbC5vcmc/
cGFydD02CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
