Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7F4606A31A
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vruVomjf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmuu9T9F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P5svxKjH8zKF4Npp/eu6EsalzzSZZml2X3BntT/kfCg=; b=vruVomjfUHOolP6oYxPWJybQUJ
	5dhkVjF78R/1igS1mZZDMeAIi1Ce28Q7cM+cTCGzsoyLGY9Q4NbnFiz3Ov+KS67cyw7Ed6rTnwwhY
	dIGJPMxk56YSi+f7nRDG51OlLz4TrNvNSVPnGC6m8MP62wyWmvfoYvXmbqE7w8Tgue3xV4CuYDk4x
	2Pg0WInUFY35A6gVHSZoF5R5qtvEvSxECi5NVdeOpEsqs8Tk+2gsD+Rym0ScpjVMA2D03K+bzp+5Y
	Dvc/kLQCRWZua6tcrpuM78X/cJb7baRP4L0nhXa0AVP8/zxEvfJ1LXiwQoIFROT0Qmm4xLUdOWdUA
	9wGpK4jQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwt6-0000000AMh8-3y32;
	Tue, 22 Dec 2026 10:14:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwt5-0000000AMgy-28sB
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:14:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E179340929;
	Tue, 22 Dec 2026 10:14:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 871871F000DA;
	Tue, 22 Dec 2026 10:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934470;
	bh=tpb26bHtZjehbZQgzqqlo/ouNeXdDcTDnjvX6q3WYWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dmuu9T9FeseTas+ufu0AwxsKT9lD1aCaD8kB2hPWRq/R+gvXwc4YQjB83MFpRWbCp
	 vF9t5hnfmEvhTmL24GK1WHtvea9lw9GLnZ/r3mjMANm76rbVi13adsBP6DxTg1JmEy
	 U76DNFSToAHxBIXHrYnatN2DtLeefLlXmCODGNKJ6zauUR23OjNsTKyZiSgarK5DTs
	 LwyIikePtaYM4S4omT8yn3h8l6H2V+/bd3OH1FUVqyk/XtDGIUNwmrpplw3y76Olvk
	 CFK2++P4/pabDtOb4i1BhlXHrigTB1/3pTB8K9Kd/k5PdbXb6z8UVVg+6dF1E7EHXJ
	 nBKein013aOJA==
Message-ID: <sashiko-outbox-284121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mtd: rawnand: nuvoton: reject invalid BCH error
 addresses
To: "Fang Xieyan" <fangxy@xiaopeng.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, "Liu Chao" <liuc63@xiaopeng.com>
In-Reply-To: <20261222100116.76262-3-fangxy@xiaopeng.com>
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
 <20261222100116.76262-3-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:14:30 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiBudXZvdG9uOiBt
YTM1X25maV9jb3JyZWN0KCkgYWNjZXB0cyAzLWJ5dGUgT09CIHJhbmdlIG9uCiAgaW5kZXggPiAw
Ci0tCgpjb21taXQgMTY2MGNhNTFhNzMzOGYwOGFhNmE1MDVlMDQyNmQ2NDdmMTNlYmE5MgpBdXRo
b3I6IEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3BlbmcuY29tPgoKbXRkOiByYXduYW5kOiBudXZv
dG9uOiByZWplY3QgaW52YWxpZCBCQ0ggZXJyb3IgYWRkcmVzc2VzCgpUaGlzIGNvbW1pdCB2YWxp
ZGF0ZXMgQkNIIGVycm9yIGJ5dGUgYWRkcmVzc2VzIGluIG1hMzVfbmZpX2NvcnJlY3QoKQpiZWZv
cmUgYXBwbHlpbmcgY29ycmVjdGlvbnMsIHJldHVybmluZyAtRUJBRE1TRyBmb3IgYWRkcmVzc2Vz
IGluIHRoZQpwYWRkaW5nIGdhcCBvciBwYXN0IHRoZSBlbmQgb2YgdGhlIGNvZGV3b3JkLCBhbmQg
Zml4ZXMgYSBjb21tZW50IG9uIHRoZQpsYXN0IHBhcml0eSBieXRlIG9mZnNldC4KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L251dm90b24tbWEzNWQxLW5hbmQtY29udHJvbGxl
ci5jIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvbnV2b3Rvbi1tYTM1ZDEtbmFuZC1jb250cm9sbGVy
LmMKPiBpbmRleCBhNTI4ZDNiMDMzMWZkLi5mYjY3OWE3NDRjMjVlIDEwMDY0NAo+IC0tLSBhL2Ry
aXZlcnMvbXRkL25hbmQvcmF3L251dm90b24tbWEzNWQxLW5hbmQtY29udHJvbGxlci5jCj4gKysr
IGIvZHJpdmVycy9tdGQvbmFuZC9yYXcvbnV2b3Rvbi1tYTM1ZDEtbmFuZC1jb250cm9sbGVyLmMK
PiBAQCAtMzQzLDYgKzM0MywxNyBAQCBzdGF0aWMgaW50IG1hMzVfbmZpX2NvcnJlY3Qoc3RydWN0
IG5hbmRfY2hpcCAqY2hpcCwgdTggaW5kZXgsCj4gIAkvKiBwb2ludGVyIHRvIGJlZ2luIGFkZHJl
c3Mgb2YgZmllbGQgdGhhdCB3aXRoIGRhdGEgZXJyb3IgKi8KPiAgCWFkZHIgKz0gaW5kZXggKiBj
aGlwLT5lY2Muc2l6ZTsKPiAgCj4gKwkvKiB2YWxpZGF0ZSBhbGwgZXJyb3IgYnl0ZSBhZGRyZXNz
ZXMgYmVmb3JlIGNvcnJlY3RpbmcgKi8KPiArCWZvciAoaSA9IDA7IGkgPCBlcnJfY250OyBpKysp
IHsKPiArCQl1MzIgY29ycmVjdGVkX2luZGV4ID0gdGVtcF9hZGRyW2ldOwo+ICsKPiArCQlpZiAo
Y29ycmVjdGVkX2luZGV4ID49IGNoaXAtPmVjYy5zaXplICsgcGFkZGluZ19sZW4pCj4gKwkJCXJl
dHVybiAtRUJBRE1TRzsKPiArCQlpZiAoY29ycmVjdGVkX2luZGV4ID49IGNoaXAtPmVjYy5zaXpl
ICsgMyAmJgo+ICsJCSAgICBjb3JyZWN0ZWRfaW5kZXggPCBjaGlwLT5lY2Muc2l6ZSArIHBhZGRp
bmdfbGVuIC0gcGFyaXR5X2xlbikKPiArCQkJcmV0dXJuIC1FQkFETVNHOwo+ICsJfQoKW1NldmVy
aXR5OiBNZWRpdW1dClNob3VsZCB0aGUgMy1ieXRlIHJlZHVuZGFuY3kgcmFuZ2UgW2NoaXAtPmVj
Yy5zaXplLCBjaGlwLT5lY2Muc2l6ZSArIDMpCmFsc28gYmUgcmVqZWN0ZWQgd2hlbiBpbmRleCA+
IDA/CgpPbmx5IG9uZSAzLWJ5dGUgcHJvdGVjdGVkIHJlZHVuZGFuY3kgcmVnaW9uIGV4aXN0cyBw
ZXIgcGFnZSB1bmRlcgpQUk9UM0JFTiAoTUEzNV9ORklfUkVHX05BTkRSQTAsIE9PQiBieXRlcyAw
Li4yKS4gIE9uIGEgMiBLaUIgLyA2NC1ieXRlCk9PQiBwYWdlIHdpdGggQkNIIFQ4LCBtYTM1X29v
YmxheW91dF9lY2MoKSBwbGFjZXMgNjAgcGFyaXR5IGJ5dGVzIGFjcm9zcwo0IHN0ZXBzLCBsZWF2
aW5nIG9ubHkgNCBub24tcGFyaXR5IE9PQiBieXRlcyBmb3IgdGhlIGVudGlyZSBwYWdlLgoKQmVj
YXVzZSB0aGUgY29ycmVjdGlvbiBsb29wIGJlbG93IHVuY29uZGl0aW9uYWxseSBYT1JzCk1BMzVf
TkZJX1JFR19OQU5EUkEwIGZvciBbY2hpcC0+ZWNjLnNpemUsIGNoaXAtPmVjYy5zaXplICsgMyks
IGFuCmludmFsaWQgQkNIIGVycm9yIGFkZHJlc3MgaW4gdGhhdCByYW5nZSBvbiBzdGVwIGluZGV4
ID4gMCBwYXNzZXMKdmFsaWRhdGlvbiBhbmQgY29ycnVwdHMgT09CIGJ5dGVzIDAuLjIgaW5zdGVh
ZCBvZiByZXR1cm5pbmcgLUVCQURNU0cuCgpVc2luZyBjaGlwLT5lY2Muc2l6ZSArIChpbmRleCA/
IDAgOiAzKSBhcyB0aGUgbG93ZXIgYm91bmQgb2YgdGhlIHBhZGRpbmcKZ2FwIHdvdWxkIHJlamVj
dCB0aG9zZSBhZGRyZXNzZXMgb24gc3Vic2VxdWVudCBzdGVwcy4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjIxMDAxMTYuNzYy
NjItMS1mYW5neHlAeGlhb3BlbmcuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxp
bmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LW10ZC8K
