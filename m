Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D86606A31D
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 13:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/t51LN3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7Onxin5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=st9MSU5hs31hqgmRa2Ch+3FGULqfnce6xDkDiaYM5Ag=; b=x/t51LN3jdTS8gpd5EeNtROd+c
	lv7x/yPJwqlkRjWRwM7pDiSTHaU9+qMz2fSnLqANY6pTfWPtHp/Ll9yaB7QJ6D3GSoPTRUZYCrQ5T
	nC22qroH3UPE4pcjUwFpcV6BiGSnOnXwFW+pR8pTq+thDksU7wt87Lcj3mGk0w66ZA09DazAMVheq
	2MpqDAEdqKYoKl9O/VUjWN4ByzBbOEVj3IgmhT4uK3vKwroBoMF+Vv7jHLg9tvEa5vfY74j8XkNCd
	Xw/oTAUIqwsjW5aHtqKPqDWYJrUG1pxyGCKPwwXB3w6QDJEc+mMGw16LY2MSB8e5UyNnGpdWnTqMu
	sWUFmu+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Da-00000007h1G-3NPZ;
	Mon, 14 Dec 2026 13:35:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Da-00000007h0w-15wO
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 13:35:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4E3D419E1;
	Mon, 14 Dec 2026 13:35:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724571F01566;
	Mon, 14 Dec 2026 13:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255353;
	bh=8IBb5RW9M5DmZzhUa+Hquskma4urTpS890vFONuQsdc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7Onxin5yoPrXrJrtXyPae60TCqaVwerFzQX+3M3X+wCZmgfcoWAZLW9nc/UhHsa9
	 6tiVUxSj0JTaVpY/BTVeEXN7UYZoAUE/P3KgezAo3wFMR0NkbZgQpkQCyi7J/izcF2
	 NXFGxZ+Sjea9Wmba1cv0jP9gWkhlWAOG3UkBXScj+lK8mX+b6Wj/QUu3Z5jMnvFOLP
	 dNfqDFkKj4GWOVE2+SVX5TALKFOUvJigdHLe7x4tfN9eKCW/LouEpgHQJ8pDc68w+I
	 Nu+vJhHiDhgBGTSB4PZWNLJJWainFX4LIrN8npSh2wRdfkk/fyT/AdzdC+CYsZNFCb
	 ODzLg3LDp2XoQ==
Message-ID: <sashiko-outbox-268614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ubifs: stop background thread and timers before freeing
 mount resources
To: "Ziheng Wei" <zihengw03@163.com>, "Richard Weinberger" <richard@nod.at>
Cc: "Zhihao Cheng" <chengzhihao1@huawei.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261214132501.227820-1-zihengw03@163.com>
References: <20261214132501.227820-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 13:35:53 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdWJpZnM6IGR1cGxpY2F0ZSB1
Ymlmc19zdG9wX2JndCgpIGNhbGxzIGFjcm9zcyBtb3VudF91YmlmcygpCiAgZXJyb3IgbGFiZWxz
Ci0tCgpjb21taXQgNjA3ZTBmYjI4M2NlNzA0MTI5NWQ5Y2E0ZTY1NmUwYWJjZWY5MzczYgpBdXRo
b3I6IFppaGVuZyBXZWkgPHppaGVuZ3cwM0AxNjMuY29tPgoKdWJpZnM6IHN0b3AgYmFja2dyb3Vu
ZCB0aHJlYWQgYW5kIHRpbWVycyBiZWZvcmUgZnJlZWluZyBtb3VudCByZXNvdXJjZXMKClRoaXMg
Y29tbWl0IGFkZHMgYSB1Ymlmc19zdG9wX2JndCgpIGhlbHBlciB0byBjYW5jZWwgd3JpdGUtYnVm
ZmVyIHRpbWVycwphbmQgc3RvcCBjLT5iZ3Qgb24gdGhlIG1vdW50X3ViaWZzKCkgZXJyb3IgcGF0
aCwgYW5kIGNhbmNlbHMgd3JpdGUtYnVmZmVyCnRpbWVycyBpbiBmcmVlX3didWZzKCkgYmVmb3Jl
IGZyZWVpbmcgYy0+amhlYWRzLgoKPiBkaWZmIC0tZ2l0IGEvZnMvdWJpZnMvc3VwZXIuYyBiL2Zz
L3ViaWZzL3N1cGVyLmMKPiBpbmRleCAzODk3Mjc4NjgxN2U3Li43ZTEyYjMxMDU5NzE4IDEwMDY0
NAo+IC0tLSBhL2ZzL3ViaWZzL3N1cGVyLmMKPiArKysgYi9mcy91Ymlmcy9zdXBlci5jCgpbIC4u
LiBdCgo+IEBAIC0xNTcwLDE2ICsxNTg1LDE4IEBAIHN0YXRpYyBpbnQgbW91bnRfdWJpZnMoc3Ry
dWN0IHViaWZzX2luZm8gKmMpCj4gIAlsaXN0X2RlbCgmYy0+aW5mb3NfbGlzdCk7Cj4gIAlzcGlu
X3VubG9jaygmdWJpZnNfaW5mb3NfbG9jayk7Cj4gIG91dF9vcnBoYW5zOgo+ICsJdWJpZnNfc3Rv
cF9iZ3QoYyk7Cj4gIAlmcmVlX29ycGhhbnMoYyk7Cj4gIG91dF9qb3VybmFsOgo+ICsJdWJpZnNf
c3RvcF9iZ3QoYyk7Cj4gIAlkZXN0cm95X2pvdXJuYWwoYyk7Cj4gIG91dF9scHQ6Cj4gKwl1Ymlm
c19zdG9wX2JndChjKTsKPiAgCXViaWZzX2xwdF9mcmVlKGMsIDApOwo+ICBvdXRfbWFzdGVyOgo+
ICsJdWJpZnNfc3RvcF9iZ3QoYyk7Cj4gIAlrZnJlZShjLT5tc3Rfbm9kZSk7Cj4gIAlrZnJlZShj
LT5yY3ZyZF9tc3Rfbm9kZSk7Cj4gLQlpZiAoYy0+Ymd0KQo+IC0JCWt0aHJlYWRfc3RvcChjLT5i
Z3QpOwo+ICBvdXRfd2J1ZnM6Cj4gIAlmcmVlX3didWZzKGMpOwo+ICBvdXRfY2J1ZjoKCltTZXZl
cml0eTogTG93XQpEb2VzIG1vdW50X3ViaWZzKCkgbmVlZCB0byBkdXBsaWNhdGUgdWJpZnNfc3Rv
cF9iZ3QoYykgYWNyb3NzIGFsbCBmb3VyCmZhbGwtdGhyb3VnaCBsYWJlbHM/CgpCZWNhdXNlIGVh
Y2ggbGFiZWwgZmFsbHMgdGhyb3VnaCB0byB0aGUgbmV4dCwgYSBmYWlsdXJlIGF0IG91dF9pbmZv
cyBvcgpvdXRfb3JwaGFucyBydW5zIHRoZSBocnRpbWVyX2NhbmNlbCgpIGxvb3AgaW4gdWJpZnNf
c3RvcF9iZ3QoKSBmb3VyIHRpbWVzCmV2ZW4gYWZ0ZXIgYy0+Ymd0IGlzIE5VTEwgKGFuZCBvbiBy
ZWFkLW9ubHkgbW91bnRzIHdoZXJlIGMtPmJndCB3YXMgbmV2ZXIKc3RhcnRlZCksIGJlZm9yZSBm
cmVlX3didWZzKCkgcnVucyBpdCBhIGZpZnRoIHRpbWUuCgpOb25lIG9mIHRoZSBzZXR1cCBzdGVw
cyBiZXR3ZWVuIGt0aHJlYWRfcnVuKCkgYW5kIHViaWZzX21vdW50X29ycGhhbnMoKQphcm0gd3Jp
dGUtYnVmZmVyIHRpbWVycyBvciB3YWtlIGMtPmJndCwgc28gc3RhcnRpbmcgYy0+Ymd0IGFmdGVy
CnViaWZzX21vdW50X29ycGhhbnMoKSB3b3VsZCBsZXQgaXQgYmUgc3RvcHBlZCBvbmNlIG9uIGVy
cm9yIHdpdGhvdXQKcmVwZWF0aW5nIHRoZSBjYWxsIGFjcm9zcyBmb3VyIGxhYmVscy4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTQxMzI1MDEuMjI3ODIwLTEtemloZW5ndzAzQDE2My5jb20/cGFydD0xCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1
c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtbXRkLwo=
