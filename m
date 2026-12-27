Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE89E606A31A
	for <linux-mtd@archiver.kernel.org>; Sun, 27 Dec 2026 10:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LiiN8Km1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkCYRwY3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XMFHh2d0xGEwYK7nNdP+zgqr1VzcEFZglEjgTNIirQg=; b=LiiN8Km1PuLHVfgSQMttGcqPEY
	SCco2uZ2O09ovRRN8PT0m24nFqiJ8AevAdaN4ccYmfQCQO53h5NFD9COC8+dUJTBRGw/YajZfRWpm
	6UxUoumHNTtzJ1zKbFMliM/VBhTGvXKtwfgMsC9TpGK2OO8jyj+LLNKT4yrSwhP85ShoLaeL1Hf+k
	NOYT0h2R/qPjsfWcoURKH1h8VdBe5nlyGIAZSiOC5XWGGUz/sDfthVw1gtCnPP4LL/XiT6bBxkG/6
	qnljou5FtQsA+LEalQ/9mMGvJ8eIxiJaorae4hSXqTcOQA56C/4TLNz5YJvqwLhWVMweD3BIRWPad
	C7WguOiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhl3m-00000000aIG-0MQd;
	Sun, 27 Dec 2026 10:01:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhl3k-00000000aHb-2KKf
	for linux-mtd@lists.infradead.org;
	Sun, 27 Dec 2026 10:01:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 98AEA605EA;
	Sun, 27 Dec 2026 10:00:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6162C1F000D9;
	Sun, 27 Dec 2026 10:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365659;
	bh=I8gtYmBdFzbJZdUgEU9XMz4fpbexoQJa0zG62wJWE9c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PkCYRwY3vq7fyaZF7pxrNRM7XzE8Evc0trPn96C6zQ12K1xs+wkhIBTlaRWrFAlKL
	 WsLNtyB4ojd31CccWhilT2YFYq50Nlvsd+y04nerK81V9RE75w5gAojRVjSNNxby5Z
	 qNJWbz5GvInOL54hJIgRz8AYDLd/avJn2TnmgsWpmtl3RBLr2xqc8qWLVMsXxQtAVX
	 482NHYe7hPnJKYD6Tp5nR80cGqOxGTnDxQQti8H0n9LiyXqV5C+KY/Ul17YVLJlhSA
	 P7lP6C8J0NeMAAwspbBCaZMXawPTSLYx3YXjHs34Z44dfNn/PfRtkBAGQPuqv+qinX
	 WYcghtcOETV3w==
Message-ID: <sashiko-outbox-289515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ubi: fix out-of-range pread()/pwrite() in volume cdev
To: "Ziheng Wei" <zihengw03@163.com>, "Richard Weinberger" <richard@nod.at>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "Zhihao Cheng" <chengzhihao1@huawei.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261227095120.1925434-1-zihengw03@163.com>
References: <20261227095120.1925434-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 10:00:55 +0000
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gdWJpOiB2b2xfY2Rldl9k
aXJlY3Rfd3JpdGUoKSByZXR1cm5zIDAgaW5zdGVhZCBvZiAtRU5PU1BDIGF0CiAgb3IgcGFzdCBF
T0YKLS0KCmNvbW1pdCA3YmNlNTY0YWQxMTZiOGNjNzQ3ZGRiNmE1MjEzMjg0MzU1YmJlYmI4CkF1
dGhvcjogWmloZW5nIFdlaSA8emloZW5ndzAzQDE2My5jb20+Cgp1Ymk6IGZpeCBvdXQtb2YtcmFu
Z2UgcHJlYWQoKS9wd3JpdGUoKSBpbiB2b2x1bWUgY2RldgoKVGhpcyBjb21taXQgY2hlY2tzICpv
ZmZwID49IHZvbC0+dXNlZF9ieXRlcyBhbmQgcmV3cml0ZXMgdGhlIGxlbmd0aApjbGFtcGluZyBp
biB2b2xfY2Rldl9yZWFkKCkgYW5kIHZvbF9jZGV2X2RpcmVjdF93cml0ZSgpIHRvIGF2b2lkIHNp
emVfdAp1bmRlcmZsb3cgb24gb3V0LW9mLXJhbmdlIHByZWFkKCkvcHdyaXRlKCkgY2FsbHMuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC91YmkvY2Rldi5jIGIvZHJpdmVycy9tdGQvdWJpL2Nk
ZXYuYwo+IGluZGV4IDhkZDAwNWVmMzc2YmYuLjY5Y2RhMjljODY5NDkgMTAwNjQ0Cj4gLS0tIGEv
ZHJpdmVycy9tdGQvdWJpL2NkZXYuYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3ViaS9jZGV2LmMKClsg
Li4uIF0KCj4gQEAgLTI2NCwxMyArMjY0LDE2IEBAIHN0YXRpYyBzc2l6ZV90IHZvbF9jZGV2X2Rp
cmVjdF93cml0ZShzdHJ1Y3QgZmlsZSAqZmlsZSwgY29uc3QgY2hhciBfX3VzZXIgKmJ1ZiwKPiAg
CWlmICh2b2wtPnZvbF90eXBlID09IFVCSV9TVEFUSUNfVk9MVU1FKQo+ICAJCXJldHVybiAtRVJP
RlM7Cj4gIAo+ICsJaWYgKCpvZmZwID49IHZvbC0+dXNlZF9ieXRlcyB8fCBjb3VudCA9PSAwKQo+
ICsJCXJldHVybiAwOwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCB2b2xfY2Rldl9kaXJlY3Rf
d3JpdGUoKSByZXR1cm4gLUVOT1NQQyBpbnN0ZWFkIG9mIDAgZm9yIG5vbi16ZXJvCndyaXRlcyB3
aGVuICpvZmZwID49IHZvbC0+dXNlZF9ieXRlcz8KCkZpeGVkLXNpemUgc3RvcmFnZSB3cml0ZSBw
YXRocyBzdWNoIGFzIG10ZGNoYXJfd3JpdGUoKSBhbmQKYmxrZGV2X3dyaXRlX2l0ZXIoKSByZXR1
cm4gMCBvbmx5IGZvciBjb3VudCA9PSAwLCBhbmQgLUVOT1NQQyBhdCBvciBwYXN0CnRoZSBlbmQg
b2YgdGhlIGRldmljZS4gIFJldHVybmluZyAwIGZvciBhIG5vbi16ZXJvIHdyaXRlIGNhbiBjYXVz
ZQp1c2Vyc3BhY2Ugd3JpdGUgbG9vcHMgY2hlY2tpbmcgcmV0IDwgMCB0byBzcGluIHdpdGhvdXQg
bWFraW5nIHByb2dyZXNzLgoKUmV0dXJuaW5nIDAgd2hlbiBjb3VudCA9PSAwIGFuZCAtRU5PU1BD
IHdoZW4gKm9mZnAgPj0gdm9sLT51c2VkX2J5dGVzCndvdWxkIG1hdGNoIHN0YW5kYXJkIHdyaXRl
IHNlbWFudGljcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2
LyMvcGF0Y2hzZXQvMjAyNjEyMjcwOTUxMjAuMTkyNTQzNC0xLXppaGVuZ3cwM0AxNjMuY29tP3Bh
cnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
