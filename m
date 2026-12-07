Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F50D606A31F
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 14:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Um1cACLM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RvlVtoDt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rqVSp5hOhJJO2LQS6cp5PTzHSzgmM6CHYPFCi9bHXGM=; b=Um1cACLMANqChfml7VOB9p3cn5
	xfWZT/UvttY4lGgNLGgcunDIp8dceoFJwzW6UEKx+mlZHyKORGRt2marZ08A6C71CvBM12f2wNRx5
	o7rQeXOHKI38IzKhHxDVxMMbeJ/m/pfQFRBh9qAMyu4FziQ3eEBLiSXHrFGTJFXdUKNNhya2h/eWS
	Wwt5MmW9PhJ8qCkAZsecJ/KP/jMx16FV8yY7s50Z4FshH4HqempripiMH/xmVXhEkF5nOj074s9td
	sTY7siXokezI/z12JSsPpUM8IvWXrQkVraG7iV9CWrhWzBZihyffA/tNB7nSAox46ocbsUBwR3zBt
	wVr3cnvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZJR-00000005tc3-2bPd;
	Mon, 07 Dec 2026 14:03:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZJQ-00000005tbo-3VLZ
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 14:03:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1987D6010D;
	Mon,  7 Dec 2026 14:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857DC1F00936;
	Mon,  7 Dec 2026 14:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652207;
	bh=im4olbSwvOAQUgrwoHXgg26lOM3zk6w3Zp5Nu7Sg0cY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RvlVtoDtPA65pGbSClMtSsX/mf+ankOtvOlj927FXBcWmPJ1G9D8PRBZsM+dQ7VIS
	 n9LywSjCB+EvzTqiQAA7VLkhZvM+TeYgY5QnulYVuq79aizWNJlWLq0ta5qcBPgdD8
	 q4koSe/1ckHEyvcghju41LFZT4vt1YCBEN2U9VnzdmIM/zQhDOq22GU+98dhzRzlrw
	 gNfth9pwaqJ1mRAYYHEGAFVCncdIBLuL4yNtW5VDBYailvNOLKPlOQuLR0JP4SWpSw
	 ILIn0zXXbJiPONLeVo7PfoosBuZOpSXUvv4vh8G3mlbNoRjFUAWAR1SjW1OBvZMqi7
	 XMXVK6HZV3K+Q==
Message-ID: <sashiko-outbox-254194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register
 offset in jz4725b_correct()
To: "Lee Jones" <lee@kernel.org>, "Harvey Hunt" <harveyhuntnexus@gmail.com>, "Paul
 Cercueil" <paul@crapouillou.net>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261207133948.3527519-2-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
 <20261207133948.3527519-2-lee@kernel.org>
Date: Mon, 07 Dec 2026 14:03:27 +0000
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
bm8gbmV3IGlzc3VlcwppbiB0aGlzIHBhdGNoLCBidXQgbm90aWNlZCAxIHJlbGF0ZWQgcHJlLWV4
aXN0aW5nIGlzc3VlIGl0IGRvZXMgbm90CmludHJvZHVjZToKLSBbSGlnaF0gbXRkOiByYXduYW5k
OiBpbmdlbmljOiBqejQ3MjViX2NvcnJlY3QoKSByZXR1cm5zIDAgaW5zdGVhZCBvZgogIGJpdGZs
aXAgY291bnQgWzFdCi0tCgpjb21taXQgZjU2MjhjZWEyNjQ4MDExMTkzMjY5NzQ1OWEwYjY1YTk4
NDU2ZWM5YQpBdXRob3I6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+CgptdGQ6IHJhd25hbmQ6
IGluZ2VuaWM6IEZpeCBCQ0hfQkhFUlJuIHJlZ2lzdGVyIG9mZnNldCBpbiBqejQ3MjViX2NvcnJl
Y3QoKQoKVGhpcyBjb21taXQgZml4ZXMgdGhlIEJDSF9CSEVSUm4gcmVnaXN0ZXIgb2Zmc2V0IGNh
bGN1bGF0aW9uIGluCmp6NDcyNWJfY29ycmVjdCgpIHNvIHRoYXQgZXZlbiBpdGVyYXRpb25zIGFk
dmFuY2UgYnkgNCBieXRlcyBwZXIgcmVnaXN0ZXIKcGFpciBpbnN0ZWFkIG9mIDguCgo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9pbmdlbmljL2p6NDcyNWJfYmNoLmMgYi9kcml2
ZXJzL210ZC9uYW5kL3Jhdy9pbmdlbmljL2p6NDcyNWJfYmNoLmMKPiBpbmRleCBmMmUwNDhlZmU5
MWM4Li43ZTBlNGM5YzQzYjA0IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L2lu
Z2VuaWMvano0NzI1Yl9iY2guYwo+ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L2luZ2VuaWMv
ano0NzI1Yl9iY2guYwo+IEBAIC0yNTUsNyArMjU1LDcgQEAgc3RhdGljIGludCBqejQ3MjViX2Nv
cnJlY3Qoc3RydWN0IGluZ2VuaWNfZWNjICpiY2gsCj4gIAkJaWYgKGkgJiAxKSB7Cj4gIAkJCWJp
dCA9IChyZWcgJiBCQ0hfQkhFUlJfSU5ERVgxX01BU0spID4+IEJDSF9CSEVSUl9JTkRFWDFfU0hJ
RlQ7Cj4gIAkJfSBlbHNlIHsKPiAtCQkJcmVnID0gcmVhZGwoYmNoLT5iYXNlICsgQkNIX0JIRVJS
MCArIChpICogNCkpOwo+ICsJCQlyZWcgPSByZWFkbChiY2gtPmJhc2UgKyBCQ0hfQkhFUlIwICsg
KGkgLyAyKSAqIDQpOwo+ICAJCQliaXQgPSAocmVnICYgQkNIX0JIRVJSX0lOREVYMF9NQVNLKSA+
PiBCQ0hfQkhFUlJfSU5ERVgwX1NISUZUOwo+ICAJCX0KCltTZXZlcml0eTogSGlnaF0KVGhpcyBw
cm9ibGVtIHdhc24ndCBpbnRyb2R1Y2VkIGJ5IHRoaXMgcGF0Y2gsIGJ1dCBkb2VzIGp6NDcyNWJf
Y29ycmVjdCgpClsxXSByZXR1cm4gMCBpbnN0ZWFkIG9mIHRoZSBudW1iZXIgb2YgY29ycmVjdGVk
IGJpdGZsaXBzPwoKQWZ0ZXIgdGhlIGNvcnJlY3Rpb24gbG9vcCwgano0NzI1Yl9jb3JyZWN0KCkg
cmV0dXJucyByZXQsIHdoaWNoIHN0YXlzIDAKZnJvbSBqejQ3MjViX2JjaF93YWl0X2NvbXBsZXRl
KCkgaW5zdGVhZCBvZiBiZWluZyBzZXQgdG8gZXJyb3JzLgoKQmVjYXVzZSBuYW5kX3JlYWRfcGFn
ZV9od2VjYygpICh2aWEgaW5nZW5pY19lY2NfY29ycmVjdCgpKSByZWxpZXMgb24gdGhpcwpyZXR1
cm4gdmFsdWUsIG10ZC0+ZWNjX3N0YXRzLmNvcnJlY3RlZCBhbmQgbWF4X2JpdGZsaXBzIGFyZSBu
ZXZlciB1cGRhdGVkLApwcmV2ZW50aW5nIE1URCBmcm9tIHJldHVybmluZyAtRVVDTEVBTiBhbmQg
c3RvcHBpbmcgVUJJIGZyb20gc2NydWJiaW5nCmRlZ3JhZGluZyBlcmFzZWJsb2NrcyBiZWZvcmUg
dW5jb3JyZWN0YWJsZSBjb3JydXB0aW9uIG9jY3Vycy4KClsxXSBodHRwczovL3Nhc2hpa28uZGV2
LyMvYnVnL2xpbnV4LTVkYzI4MDhmLWZkZTgtNDljNi1iYjlkLWM0YTU2NjFlYzExZQoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIw
NzEzMzk0OC4zNTI3NTE5LTEtbGVlQGtlcm5lbC5vcmc/cGFydD0xCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Np
b24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtbXRkLwo=
