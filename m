Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9A4606A31D
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LtuHayWo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HntoDmtv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DO4WSpx6vF9keWsZEQT58tRMS894dkDSmA0O2e3xzRU=; b=LtuHayWoNGAeSk+hRV2S+m1LoB
	7vy2JAl5SPOzoSoepHjq6qTYakTe6NfUDEiVYmKw7jwAkp+JTVLuzA2cUbVhxLTHBBlSVfLQihETe
	S+kgD3aIhNE9CAXYxn2zOcBS0ao5EQ68DROFC7SpooZOjWE4RMhLoUsSVStfieuUoNFdb+xrYAVXi
	MfYmvSu2oCzxWzf/HsjEpcHh37duACZQ8fmzzAPdVQsjn1SEP5ciDc6nSNbx6Kd2L+d75FdCDqFhQ
	kGaV7//szHCZnMJd1hfOsry7LXG1xZ5UnB8giMgp4ll+GEi0Nc78X9p0Gy9Xf8rJAKD3MLUuxnfiA
	15u3Rt6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNmK-00000009t5k-1VZh;
	Tue, 15 Dec 2026 08:20:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNmI-00000009t5Y-3Cr0
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:20:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 85705419A0;
	Tue, 15 Dec 2026 08:20:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424AC1F00936;
	Tue, 15 Dec 2026 08:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322854;
	bh=mxMxXDOGTaIpJttSdbgLtkzYBjojcglxf61adUPfOSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HntoDmtvUPKPJ7fQZI91fcdMkmCVs2AfFrZLueW/0eqOlXWDZk1eq+0/p391lN62c
	 Ezimv1YuXBgHXkcR6IhBfPLDTYwNgzJEzN6cCkZN186nl24uXbLfD1QjQwJoWU+GMx
	 tedntkm6MDJPy8T9TxiSjf5+mopmjCgwMdK0cYRJ99E18pSTIO/dK2fmDkztwCZm7H
	 O77nSa9cdDQczWCPKs2abJx6+N4A436Ya2cVwv43oUqjR6uvruZAuDU7EaqBdGTKxH
	 kPPdSIeadiOjtSpu2lR35c6alHMQ+90+gjLIcvhaBtO/8GyiQBAEd6LveHI4jNEWjh
	 H2Y4u1Jt+Uswg==
Message-ID: <sashiko-outbox-270190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ubifs: cancel write-buffer timers before stopping
 background thread
To: "Ziheng Wei" <zihengw03@163.com>, "Richard Weinberger" <richard@nod.at>, "Zhihao
 Cheng" <chengzhihao1@huawei.com>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261215080850.363967-1-zihengw03@163.com>
References: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
 <20261215080850.363967-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:20:53 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gdWJpZnM6IHJlZHVuZGFudCBv
cGVuLWNvZGVkIGhydGltZXJfY2FuY2VsKCkgbG9vcCBpbgogIHViaWZzX3B1dF9zdXBlcigpCi0t
Cgpjb21taXQgNzVhODA2YzZiYTI4NjgyYWNmNzMwNmM5YzIyNzQyMWY5YjY1Yjk4OApBdXRob3I6
IFppaGVuZyBXZWkgPHppaGVuZ3cwM0AxNjMuY29tPgoKdWJpZnM6IGNhbmNlbCB3cml0ZS1idWZm
ZXIgdGltZXJzIGJlZm9yZSBzdG9wcGluZyBiYWNrZ3JvdW5kIHRocmVhZAoKVGhpcyBjb21taXQg
ZXh0cmFjdHMgdWJpZnNfY2FuY2VsX3didWZfdGltZXJzKCkgYW5kIGNhbGxzIGl0IGJlZm9yZQpz
dG9wcGluZyB0aGUgYmFja2dyb3VuZCB0aHJlYWQgaW4gbW91bnRfdWJpZnMoKSwgdWJpZnNfdW1v
dW50KCksIGFuZAp1Ymlmc19yZW1vdW50X3J3KCkgc28gYXJtZWQgd3JpdGUtYnVmZmVyIHRpbWVy
cyBhcmUgY2FuY2VsZWQgYmVmb3JlCnRlYXJpbmcgZG93biBtb3VudCBzdGF0ZS4KCj4gZGlmZiAt
LWdpdCBhL2ZzL3ViaWZzL3N1cGVyLmMgYi9mcy91Ymlmcy9zdXBlci5jCj4gaW5kZXggZDBjOWEw
OTk4OGJjNy4uYjZlNjJiY2FlZjZhMiAxMDA2NDQKPiAtLS0gYS9mcy91Ymlmcy9zdXBlci5jCj4g
KysrIGIvZnMvdWJpZnMvc3VwZXIuYwoKWyAuLi4gXQoKPiBAQCAtMTY2OSw2ICsxNjc0LDcgQEAg
c3RhdGljIHZvaWQgdWJpZnNfdW1vdW50KHN0cnVjdCB1Ymlmc19pbmZvICpjKQo+ICAJbGlzdF9k
ZWwoJmMtPmluZm9zX2xpc3QpOwo+ICAJc3Bpbl91bmxvY2soJnViaWZzX2luZm9zX2xvY2spOwo+
ICAKPiArCXViaWZzX2NhbmNlbF93YnVmX3RpbWVycyhjKTsKPiAgCWlmIChjLT5iZ3QpCj4gIAkJ
a3RocmVhZF9zdG9wKGMtPmJndCk7CgpbU2V2ZXJpdHk6IExvd10KQ2FuIHRoZSBvcGVuLWNvZGVk
IGhydGltZXJfY2FuY2VsKCkgbG9vcCBpbiB1Ymlmc19wdXRfc3VwZXIoKSBiZSByZW1vdmVkCm5v
dyB0aGF0IHViaWZzX3Vtb3VudCgpIGNhbGxzIHViaWZzX2NhbmNlbF93YnVmX3RpbWVycyhjKT8K
CmZzL3ViaWZzL3N1cGVyLmM6dWJpZnNfcHV0X3N1cGVyKCkgewoJLi4uCgkJfSBlbHNlIHsKCQkJ
Zm9yIChpID0gMDsgaSA8IGMtPmpoZWFkX2NudDsgaSsrKQoJCQkJLyogTWFrZSBzdXJlIHdyaXRl
LWJ1ZmZlciB0aW1lcnMgYXJlIGNhbmNlbGVkICovCgkJCQlocnRpbWVyX2NhbmNlbCgmYy0+amhl
YWRzW2ldLndidWYudGltZXIpOwoJCX0KCX0KCgl1Ymlmc191bW91bnQoYyk7CgkuLi4KfQoKSW4g
dWJpZnNfcHV0X3N1cGVyKCksIHRoYXQgbG9vcCBydW5zIGFmdGVyIGt0aHJlYWRfc3RvcChjLT5i
Z3QpIGFuZApieXBhc3NlcyB3YnVmLT5pb19tdXRleCBhbmQgY2FuY2VsX3didWZfdGltZXJfbm9s
b2NrKCksIHJpZ2h0IGJlZm9yZQp1Ymlmc191bW91bnQoYykgY2FuY2VscyB0aGUgdGltZXJzIGFn
YWluLgoKQ2FsbGluZyB1Ymlmc19jYW5jZWxfd2J1Zl90aW1lcnMoYykgYmVmb3JlIGt0aHJlYWRf
c3RvcChjLT5iZ3QpIGluCnViaWZzX3B1dF9zdXBlcigpIGFuZCBkcm9wcGluZyB0aGUgcmVkdW5k
YW50IGVsc2UgYnJhbmNoIHdvdWxkIHJlbW92ZSB0aGUKZHVwbGljYXRpb24gYW5kIGtlZXAgdGhl
IHRpbWVyLWJlZm9yZS1iZ3QgdGVhcmRvd24gb3JkZXIgY29uc2lzdGVudC4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTUwODA4
NTAuMzYzOTY3LTEtemloZW5ndzAzQDE2My5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24g
bWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtbXRkLwo=
