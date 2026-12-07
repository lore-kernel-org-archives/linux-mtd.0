Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C82606A31D
	for <linux-mtd@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZEYeO1He;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgtE031f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ftQai7iUBQuDb3T6x+uatL+pyPe6ulRNApm1ftHgwEA=; b=ZEYeO1HecuxPbc7KtJj4Hurt+o
	XF6iOPEA3cQVCBFYE98XnsidFlUTJb0v++5ho4ne132nG3i9DDbsaV+ORo8a8C9b4LPjOzATQBSlF
	7tA38AKVPcM1A/TpxUhtrsXNNY7UejgsNywvR0vMFuBbZ6cNrzDWomIf/ol0ZcGfRNUtiXt2Dp3s5
	o4GSibZHj2Dqt60XsGT35KwRcw2cQyqHB4piCXpMvj+wVpc8ZLQrYDUCRxJVm9V3KN2edrBFEXTDZ
	oezfEffxhJRiUtuE2tXaJ617TeYBZtVCrkImArSqZrfx3iPV/t/K7UBM9J5IekS9qMdBNuirgAkIs
	VkWLBEHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaxh-00000006IW9-3Bhq;
	Mon, 07 Dec 2026 15:49:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaxg-00000006IVw-2Iwe
	for linux-mtd@lists.infradead.org;
	Mon, 07 Dec 2026 15:49:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0582840694;
	Mon,  7 Dec 2026 15:49:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1741F0093B;
	Mon,  7 Dec 2026 15:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658547;
	bh=JFiaUpNvDeIvzGPGb/9wpUd5iE1umG3cvOglF6xw9j0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EgtE031fj197E7eRxn+szR2T3Neyy8UZWJ47XMgWMy4qkte02BGSQa+s5AbNZBZfA
	 E8RvcgmWGQ/8OZn5lKpvHQZUjftBlzW5ivjXZLi6pfbxI1QtiC6j1pKDQkm6fuB4nn
	 QFCUOKnTY2T22Nxh7Vqti1sWsGmOLj8lxy9FH+aHfF4xl0yOYGmifw/8h1asxmmVBC
	 Zzj2RCmbw0CbvVy3AqPi3mkPuIrmsGSBOfis1z+hKLmQrKv/jPfWYxJClG24WzHBEm
	 8gcG5XpRmNDuf6um2OcdDGF88Nyxx5a/dAdxKvvhpUZmzCODRHqPDBMHBU22Cloxnm
	 xUWqjWuUqHzPg==
Message-ID: <sashiko-outbox-254389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] mtd: parsers: redboot: avoid NULL dereference for
 an empty FIS table
To: shao.mingyin@zte.com.cn, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org
Cc: linusw@kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
In-Reply-To: <20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
 <20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
Date: Mon, 07 Dec 2026 15:49:07 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiByZWRib290OiBpbmNv
cnJlY3QgRml4ZXMgdHJhaWxlciBjaXRpbmcgMWRhMTc3ZTRjM2Y0Ci0tCgpjb21taXQgZWQwNDgz
YzVhYWZmNjRhZmQ4NjJkMTllODQ4YjMwMWQwMDM5ZTMzMgpBdXRob3I6IFNoYW8gTWluZ3lpbiA8
c2hhby5taW5neWluQHp0ZS5jb20uY24+Cgo+IG10ZDogcGFyc2VyczogcmVkYm9vdDogYXZvaWQg
TlVMTCBkZXJlZmVyZW5jZSBmb3IgYW4gZW1wdHkgRklTIHRhYmxlCj4KPiBXaGVuIENPTkZJR19N
VERfUkVEQk9PVF9QQVJUU19VTkFMTE9DQVRFRCBpcyBlbmFibGVkLAo+IHBhcnNlX3JlZGJvb3Rf
cGFydGl0aW9ucygpIGRlcmVmZXJlbmNlcyB0aGUgaGVhZCBvZiB0aGUgcGFyc2VkIGltYWdlIGxp
c3QKPiB0byBhZGQgdGhlIGxlYWRpbmcgdW5hbGxvY2F0ZWQgcGFydGl0aW9uLiAgVGhlIGxpc3Qg
aXMgZW1wdHkgd2hlbiB0aGUgRklTCj4gZGlyZWN0b3J5IGVudHJ5IGlzIHByZXNlbnQgYnV0IHRo
ZSBmaXJzdCBzbG90IG9mIHRoZSB0YWJsZSBpcyB0aGUKPiAweGZmLDB4ZmYgZW5kLW9mLXRhYmxl
IG1hcmtlciwgc28gZmwgaXMgTlVMTCBhbmQgdGhlIGRlcmVmZXJlbmNlIGZhdWx0cwo+IGR1cmlu
ZyBib290Lgo+Cj4gUmVwb3J0IG5vIHBhcnRpdGlvbnMgZm9yIGFuIGVtcHR5IHRhYmxlIGluc3Rl
YWQgb2YgZGVyZWZlcmVuY2luZyB0aGUKPiBsaXN0Lgo+Cj4gRml4ZXM6IDFkYTE3N2U0YzNmNCAo
IkxpbnV4LTIuNi4xMi1yYzIiKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVk
LW9mZi1ieTogU2hhbyBNaW5neWluIDxzaGFvLm1pbmd5aW5AenRlLmNvbS5jbj4KCltTZXZlcml0
eTogTG93XQpTaG91bGQgdGhlIEZpeGVzIHRhZyBwb2ludCB0byBmMzM2NjVkOTMxZjMgKCJbTVRE
XSBTdXBwb3J0IGNvbWJpbmVkIFJlZEJvb3QKRklTIGRpcmVjdG9yeSBhbmQgY29uZmlndXJhdGlv
biBhcmVhIikgaW5zdGVhZCBvZiAxZGExNzdlNGMzZjQKKCJMaW51eC0yLjYuMTItcmMyIik/CgpJ
biAxZGExNzdlNGMzZjQgKCJMaW51eC0yLjYuMTItcmMyIiksIHRoZSBmaXJzdCBsb29wIGFib3J0
ZWQgb24gYW55IDB4ZmYKZW50cnkgYW5kIHJldHVybmVkIGVhcmx5LCBzbyBmbCBjb3VsZCBuZXZl
ciBiZSBOVUxMIGFmdGVyIGZpbmRpbmcgdGhlIEZJUwpkaXJlY3RvcnkuICBUaGUgMHhmZiwweGZm
IGVuZC1vZi10YWJsZSBicmVhayBpbiB0aGUgc2Vjb25kIGxvb3AgdGhhdCBjYW4KbGVhdmUgZmwg
ZW1wdHkgd2FzIGFkZGVkIGluIHRoYXQgbGF0ZXIgY29tbWl0LgoKLS0gClNhc2hpa28gQUkgcmV2
aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNzIyMzI1ODkyNm9C
NFdRSE9wcUhmeDNPb0Y1RkhDV0B6dGUuY29tLmNuP3BhcnQ9NAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9u
IG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LW10ZC8K
