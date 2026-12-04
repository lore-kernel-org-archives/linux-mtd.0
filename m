Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D172606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f06pbDhP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjDpDE50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E7+88dnbpc34sdPlSFy+XnW5BYjsUsu9f4qt2l4lUsI=; b=f06pbDhPLoYaT4prIMbf6aRw4e
	HL5hCl8WFJT99vl5XtQiAhG2Byn5p2X155V+yEn05wZneVnnMdlgYBASgc3it7ZMjnINNCT2os5Wy
	ZOLjAy2WC4jniFY4ynzcPAVibV90lcXBtEB2nRUPkwZkCkeUy1mtVzCjk85ht5wX+nyYNmo924UBf
	IAHVi5CWtpTQDV5S5X2sg5ZH3jD1lOF1psh/bnQ9MRq0/50b0Fk65hgzdMyszGjC9Q0iRnsFwMQLI
	aZZUVsdK7X7hEVbCOkubwqMhktBQZmQSIbju7g+4BjUmrc3q6SbmTQK1FMTWO8ez8BL6cemz4Od/O
	WFquhHfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPku-0000000HOFu-3ceQ;
	Fri, 04 Dec 2026 09:39:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPku-0000000HOFZ-0Klf
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:39:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 26DBC611EB;
	Fri,  4 Dec 2026 09:39:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AA0C1F000CE;
	Fri,  4 Dec 2026 09:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377142;
	bh=EVdgB5/Goxt/85IvDl04u7xK6vyyk9UE2ZXUdsnkTAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PjDpDE50Tw8yL6ClPfkH/s0ScYHrZOAo7wwyDI+cFoJVQobysa4Ya48JCjsEb4MK4
	 f+ALq5JUDsiFszGdubIpWhhI/dFpnBlwWoq3XAuyRi7IkPlSppGmI+l7bcFR3oIv+s
	 LjLtL4g8r2kLswUojkbydPvLKdEuQp1bzs5dSVl6jDoGjFPwWa6ocIIPL7edMf3GSV
	 H5z+INYtBX6FKGjXeoGN+XGCQCbQadmcBroTppbHV87me4BVrno9reoM8vVlcmqYU1
	 A35iqAjx3jD9Q4iGRywU1NI54VqJwh+9w7NLiuyFY+CFkz2cIjKyNedKOP0lf1KUR7
	 n60ZwdMt3fdUw==
Message-ID: <sashiko-outbox-249529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] mtd: core: add per-device bounce buffer
 allocation helper
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261204091640.444442-2-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
 <20261204091640.444442-2-leeonion.muyu@gmail.com>
Date: Fri, 04 Dec 2026 09:39:02 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogbXRkX2FsbG9j
X2J1ZigpIHVzZXMgYXJjaC1kZXBlbmRlbnQgS01BTExPQ19NQVhfU0laRSBmb3IKICB2bWFsbG9j
IGNhcAotIFtMb3ddIG10ZDogbWlzc2luZyBSZXR1cm46IHNlY3Rpb24gY29sb24gaW4gbXRkX2Fs
bG9jX2J1ZigpIGtlcm5lbC1kb2MKLSBbTG93XSBtdGQ6IG10ZF9hbGxvY19idWYoKSBza2lwcyBt
dGRfa21hbGxvY191cF90bygpIG9uICFDT05GSUdfTU1VCiAga2VybmVscwotLQoKY29tbWl0IGVm
Y2RkNTkwMDJiMWM5ZjQ2OGY1ZjAzOWY4YTVjN2VjZDM3MGUzMTMKQXV0aG9yOiBQaW5nIExpIDxs
ZWVvbmlvbi5tdXl1QGdtYWlsLmNvbT4KCm10ZDogY29yZTogYWRkIHBlci1kZXZpY2UgYm91bmNl
IGJ1ZmZlciBhbGxvY2F0aW9uIGhlbHBlcgoKVGhpcyBjb21taXQgYWRkcyBtdGQtPmFsbG93c192
bWFsbG9jX2J1ZnMgYWxvbmcgd2l0aCBtdGRfYWxsb2NfYnVmKCkgYW5kCm10ZF9mcmVlX2J1Zigp
IHNvIGRyaXZlcnMgdGhhdCBjYW4gaGFuZGxlIHZtYWxsb2MnZCBidWZmZXJzIGNhbiBvcHQgaW50
bwprdm1hbGxvYygpIGluc3RlYWQgb2YgbXRkX2ttYWxsb2NfdXBfdG8oKS4gIFBhcnRpdGlvbnMg
aW5oZXJpdCB0aGUgZmxhZwpmcm9tIHRoZWlyIHBhcmVudC4KCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvbXRkL210ZGNvcmUuYyBiL2RyaXZlcnMvbXRkL210ZGNvcmUuYwo+IGluZGV4IGIxNzBjMzE0
NGNhOGYuLmE5NmViNjk0MDc3NTggMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvbXRkY29yZS5j
Cj4gKysrIGIvZHJpdmVycy9tdGQvbXRkY29yZS5jCj4gQEAgLTI1NjYsNiArMjU2Niw1MSBAQCB2
b2lkICptdGRfa21hbGxvY191cF90byhjb25zdCBzdHJ1Y3QgbXRkX2luZm8gKm10ZCwgc2l6ZV90
ICpzaXplKQo+ICB9Cj4gIEVYUE9SVF9TWU1CT0xfR1BMKG10ZF9rbWFsbG9jX3VwX3RvKTsKPiAg
Cj4gKy8qKgo+ICsgKiBtdGRfYWxsb2NfYnVmIC0gYWxsb2NhdGUgYSBib3VuY2UgYnVmZmVyIGZv
ciBhbiBNVEQgZGV2aWNlCgpbIC4uLiBdCgo+ICsgKiBSZXR1cm5zIGEgcG9pbnRlciB0byB0aGUg
YWxsb2NhdGVkIGJ1ZmZlciBvbiBzdWNjZXNzOyBvdGhlcndpc2UsIE5VTEwuCj4gKyAqLwoKW1Nl
dmVyaXR5OiBMb3ddClNob3VsZCAiUmV0dXJucyIgYmUgIlJldHVybjoiIHdpdGggYSBjb2xvbj8g
IFdpdGhvdXQgdGhlIGNvbG9uLApzY3JpcHRzL2tlcm5lbC1kb2MgLVdhbGwgKFc9MiBidWlsZHMp
IGRvZXMgbm90IHJlY29nbml6ZSB0aGUgcmV0dXJuCnNlY3Rpb24gYW5kIHdhcm5zIHRoYXQgbXRk
X2FsbG9jX2J1ZigpIGhhcyBubyByZXR1cm4gdmFsdWUgZGVzY3JpcHRpb24uCgo+ICt2b2lkICpt
dGRfYWxsb2NfYnVmKGNvbnN0IHN0cnVjdCBtdGRfaW5mbyAqbXRkLCBzaXplX3QgKnNpemUpCj4g
K3sKPiArCWlmICghbXRkLT5hbGxvd3Nfdm1hbGxvY19idWZzKQo+ICsJCXJldHVybiBtdGRfa21h
bGxvY191cF90byhtdGQsIHNpemUpOwo+ICsKPiArCSpzaXplID0gbWluX3Qoc2l6ZV90LCAqc2l6
ZSwgS01BTExPQ19NQVhfU0laRSk7Cj4gKwlyZXR1cm4ga3ZtYWxsb2MoKnNpemUsIEdGUF9LRVJO
RUwgfCBfX0dGUF9OT1JFVFJZKTsKPiArfQoKW1NldmVyaXR5OiBMb3ddClNob3VsZCBtdGRfYWxs
b2NfYnVmKCkgYWxzbyBmYWxsIGJhY2sgdG8gbXRkX2ttYWxsb2NfdXBfdG8oKSB3aGVuCiFJU19F
TkFCTEVEKENPTkZJR19NTVUpPwoKT24gIUNPTkZJR19NTVUga2VybmVscywgX192bWFsbG9jX25v
ZGVfcmFuZ2Vfbm9wcm9mKCkgZGVsZWdhdGVzIHRvCmttYWxsb2Nfbm9wcm9mKCkgd2l0aCBubyBu
b24tY29udGlndW91cyBmYWxsYmFjay4gIEZvciB0cmFuc2ZlcnMgbGFyZ2VyCnRoYW4gUEFHRV9B
TExPQ19DT1NUTFlfT1JERVIsIF9fYWxsb2NfcGFnZXNfc2xvd3BhdGgoKSBzdHJpcHMKX19HRlBf
RElSRUNUX1JFQ0xBSU0gd2hlbiBfX0dGUF9OT1JFVFJZIGlzIHNldC4KCkFzIGEgcmVzdWx0LCBr
dm1hbGxvYygpIGZhaWxzIGltbWVkaWF0ZWx5IHVuZGVyIHBoeXNpY2FsIGZyYWdtZW50YXRpb24K
d2l0aG91dCByZWNsYWltLCBjb21wYWN0aW9uLCBvciBzaHJpbmtpbmcsIHJlZ3Jlc3NpbmcgdHJh
bnNmZXJzIHRoYXQKbXRkX2ttYWxsb2NfdXBfdG8oKSB3b3VsZCBoYXZlIHNlcnZlZCBieSBoYWx2
aW5nIHRoZSBidWZmZXIgc2l6ZS4KCltTZXZlcml0eTogTWVkaXVtXQpJcyBLTUFMTE9DX01BWF9T
SVpFIGEgc2FmZSB1cHBlciBib3VuZCBmb3Igbm9uLXNocmlua2luZyB2bWFsbG9jIGJvdW5jZQpi
dWZmZXJzPwoKS01BTExPQ19NQVhfU0laRSBzY2FsZXMgd2l0aCBwYWdlIHNpemUgYW5kIEFSQ0hf
Rk9SQ0VfTUFYX09SREVSOiBpdCBpcwo0IE1pQiBvbiA0SyBhcm02NCwgMzIgTWlCIG9uIEFSTTY0
XzE2S19QQUdFUywgYW5kIDUxMiBNaUIgb24KQVJNNjRfNjRLX1BBR0VTLiAgVW5saWtlIG10ZF9r
bWFsbG9jX3VwX3RvKCksIG10ZF9hbGxvY19idWYoKSBkb2VzIG5vdApoYWx2ZSB0aGUgc2l6ZSBv
biBmYWlsdXJlLgoKT24gYW4gQVJNNjRfNjRLX1BBR0VTIGJvYXJkIHdpdGggbW9kZXN0IFJBTSAo
c3VjaCBhcyBhIDM4NCBNaUIgUi1DYXIgRDMKRHJhYWsgd2l0aCBhIDY0IE1pQiBSUEMtSUYgSHlw
ZXJGbGFzaCksIGEgbGFyZ2UgcmVhZCBvciB3cml0ZSBjYW4KcmVxdWVzdCB0ZW5zIG9mIE1pQiBp
biBhIHNpbmdsZSB1bnN3YXBwYWJsZSB2bWFsbG9jIGJ1ZmZlciwgZHJpdmluZwpoZWF2eSByZWNs
YWltIG9yIGZhaWxpbmcgd2l0aCAtRU5PTUVNIHdoZXJlIGEgNEsga2VybmVsIHN1Y2NlZWRzLgoK
Q2xhbXBpbmcgKnNpemUgdG8gYSBmaXhlZCBjZWlsaW5nIChvciBtdGQtPmVyYXNlc2l6ZSwgYXMK
bXRkY2hhcl93cml0ZV9pb2N0bCgpIGRvZXMpIHdvdWxkIGtlZXAgYm91bmNlIGJ1ZmZlciBzaXpl
cyBwcmVkaWN0YWJsZQphY3Jvc3MgcGFnZSBzaXplcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDQwOTE2NDAuNDQ0NDQyLTEt
bGVlb25pb24ubXV5dUBnbWFpbC5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGlu
ZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
bXRkLwo=
