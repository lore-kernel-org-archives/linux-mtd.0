Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C916D606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 24 Dec 2026 10:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u4YanRwG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZwSD1GC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K8qq4I6fDoIhQiLQEN2XWqq8faX1/t5szm6hW76e7p4=; b=u4YanRwGnw+U05gWXoN4zS1WRs
	2xOnIy4CkOiTQXuzMI1UgFr8/kIRCRm7YoaNnFfU4nhKMDsRIefjm4p9FK2tojr+L7sWdBWJXkX5l
	QCfJsuQuTOS3eZ3n2lwkIEPkbo1WbsSoh+rJGCNb2QXWTm8pDZ2lqT+vc45rv/eUDk8cAvca6EPNE
	qgMS/hdNLAB02UIiMSXt8EYVxguLKKfmQ555FcDZqJwMy5uO/nYlG4ZKZUo9dZDoBaHPpCTMIOwIj
	Yy+RFZKXz3BUcO4TZ3zaf2uKAAQrBgVYrfA6Om7Ij6WMt5bdK5hPIOiK6obvyv3sgXgm2ii8Hpewz
	JULLPMPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfj0-0000000Eqsb-1sne;
	Thu, 24 Dec 2026 10:07:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfiy-0000000EqsM-1adW
	for linux-mtd@lists.infradead.org;
	Thu, 24 Dec 2026 10:07:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 865F360F9C;
	Thu, 24 Dec 2026 10:07:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4F21F000D9;
	Thu, 24 Dec 2026 10:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106823;
	bh=UcLV5FEJwg3aVA9m6ZeY6Vr4m5DE0NiRPgH/aShNwUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AZwSD1GCkSH+qh3Js6sXRD8INbOqu6nXuUjc2poS+VsaTzhhm3DUvdP3K9LNt6BRE
	 m55gIKmUB0DidFzx3i32HbQQxIPs9l5G34mDFBfHrUZuAq9COzpg/zDczZQbrEWSJ9
	 GWHf+ysJnlrT5nVDilj5WiQRoZ7sKMqgPlxup/tHqt5u6gyAnMQ6AFvvYATIyBW1Gl
	 uUi2ggcD/r0675JlOCAbb75R+01Wrj6Hxr+ETbIhne3iK4F0vu3Kzjx4p8+JvaTFGE
	 GAKR4eplcEDzotGgW6sBZZNfIANb/w757Wh9kZqXXekUJe5uWik9T/eCaNcem4lbQQ
	 kPIwZMDQVnTxg==
Message-ID: <sashiko-outbox-287173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
To: "Ziheng Wei" <zihengw03@163.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261224095619.262635-1-zihengw03@163.com>
References: <20261224095619.262635-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:07:02 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiByYXduYW5kOiBt
aXNzaW5nIGVjYy5zdGVwcyBib3VuZHMgY2hlY2sgb3ZlcmZsb3dzIEJFTkFORAogIHN0YXR1cyBi
dWZmZXJzCi0tCgpjb21taXQgYjJhODdiYzBjYjM2ZjA1YmZmMmM3OGU0YjIzZmYzZjBlNGJmMDli
NwpBdXRob3I6IFppaGVuZyBXZWkgPHppaGVuZ3cwM0AxNjMuY29tPgoKbXRkOiByYXduYW5kOiB0
b3NoaWJhOiBoYW5kbGUgTlYtRERSIGluIEJFTkFORCBFQ0Mgc3RhdHVzIHJlYWQKClRoaXMgY29t
bWl0IHVwZGF0ZXMgdG9zaGliYV9uYW5kX2JlbmFuZF9yZWFkX2VjY3N0YXR1c19vcCgpIHRvIHVz
ZQpOQU5EX0NPTU1PTl9USU1JTkdfTlMoKSBhbmQgaGFuZGxlIGRvdWJsZWQgc3RhdHVzIGJ5dGVz
IGluIE5WLUREUiBtb2RlLgpJdCBhbHNvIHByZS1hbGxvY2F0ZXMgYSAyICogVE9TSElCQV9OQU5E
X01BWF9FQ0NfU1RFUFMgYnVmZmVyIGluCnRvc2hpYmFfbmFuZF9iZW5hbmRfaW5pdCgpIGFuZCBm
cmVlcyBpdCBpbiB0b3NoaWJhX25hbmRfY2xlYW51cCgpLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9tdGQvbmFuZC9yYXcvbmFuZF90b3NoaWJhLmMgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9uYW5k
X3Rvc2hpYmEuYwo+IGluZGV4IDMyMDYyYjI2YTFmNmMuLmU4MmIxNDBjYzQ4NTIgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvbmFuZF90b3NoaWJhLmMKPiArKysgYi9kcml2ZXJz
L210ZC9uYW5kL3Jhdy9uYW5kX3Rvc2hpYmEuYwoKWyAuLi4gXQoKPiBAQCAtMjksMTkgKzMxLDM1
IEBACj4gIHN0YXRpYyBpbnQgdG9zaGliYV9uYW5kX2JlbmFuZF9yZWFkX2VjY3N0YXR1c19vcChz
dHJ1Y3QgbmFuZF9jaGlwICpjaGlwLAo+ICAJCQkJCQkgdTggKmJ1ZikKPiAgewo+IC0JdTggKmVj
Y19zdGF0dXMgPSBidWY7Cj4gKwl1OCAqc3RhdHVzX2J1ZiA9IG5hbmRfZ2V0X21hbnVmYWN0dXJl
cl9kYXRhKGNoaXApOwo+ICAKPiAgCWlmIChuYW5kX2hhc19leGVjX29wKGNoaXApKSB7Cj4gLQkJ
Y29uc3Qgc3RydWN0IG5hbmRfc2RyX3RpbWluZ3MgKnNkciA9Cj4gLQkJCW5hbmRfZ2V0X3Nkcl90
aW1pbmdzKG5hbmRfZ2V0X2ludGVyZmFjZV9jb25maWcoY2hpcCkpOwo+ICsJCWNvbnN0IHN0cnVj
dCBuYW5kX2ludGVyZmFjZV9jb25maWcgKmNvbmYgPQo+ICsJCQluYW5kX2dldF9pbnRlcmZhY2Vf
Y29uZmlnKGNoaXApOwo+ICsJCWJvb2wgbnZkZHIgPSBuYW5kX2ludGVyZmFjZV9pc19udmRkcihj
b25mKTsKPiArCQkvKiBFQ0Mgc3RhdHVzIGJ5dGVzIGFyZSByZWNlaXZlZCB0d2ljZSBpbiBOVi1E
RFIgbW9kZSAqLwo+ICsJCXVuc2lnbmVkIGludCBsZW4gPSBudmRkciA/IGNoaXAtPmVjYy5zdGVw
cyAqIDIgOgo+ICsJCQkJCSAgIGNoaXAtPmVjYy5zdGVwczsKPiAgCQlzdHJ1Y3QgbmFuZF9vcF9p
bnN0ciBpbnN0cnNbXSA9IHsKPiAgCQkJTkFORF9PUF9DTUQoVE9TSElCQV9OQU5EX0NNRF9FQ0Nf
U1RBVFVTX1JFQUQsCj4gLQkJCQkgICAgUFNFQ19UT19OU0VDKHNkci0+dEFETF9taW4pKSwKPiAt
CQkJTkFORF9PUF84QklUX0RBVEFfSU4oY2hpcC0+ZWNjLnN0ZXBzLCBlY2Nfc3RhdHVzLCAwKSwK
PiArCQkJCSAgICBOQU5EX0NPTU1PTl9USU1JTkdfTlMoY29uZiwgdEFETF9taW4pKSwKPiArCQkJ
TkFORF9PUF84QklUX0RBVEFfSU4obGVuLCBzdGF0dXNfYnVmLCAwKSwKPiAgCQl9Owo+ICAJCXN0
cnVjdCBuYW5kX29wZXJhdGlvbiBvcCA9IE5BTkRfT1BFUkFUSU9OKGNoaXAtPmN1cl9jcywgaW5z
dHJzKTsKPiArCQlpbnQgaSwgcmV0Owo+ICsKPiArCQlyZXQgPSBuYW5kX2V4ZWNfb3AoY2hpcCwg
Jm9wKTsKPiArCQlpZiAocmV0KQo+ICsJCQlyZXR1cm4gcmV0Owo+ICsKPiArCQlpZiAobnZkZHIp
IHsKPiArCQkJZm9yIChpID0gMDsgaSA8IGNoaXAtPmVjYy5zdGVwczsgaSsrKQo+ICsJCQkJYnVm
W2ldID0gc3RhdHVzX2J1ZltpICogMl07Cj4gKwkJfSBlbHNlIHsKPiArCQkJbWVtY3B5KGJ1Ziwg
c3RhdHVzX2J1ZiwgY2hpcC0+ZWNjLnN0ZXBzKTsKPiArCQl9Cj4gIAo+IC0JCXJldHVybiBuYW5k
X2V4ZWNfb3AoY2hpcCwgJm9wKTsKPiArCQlyZXR1cm4gMDsKPiAgCX0KPiAgCj4gIAlyZXR1cm4g
LUVOT1RTVVBQOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiB0aGlzIG92ZXJmbG93IHN0YXR1c19i
dWYgYW5kIGJ1ZiB3aGVuIGNoaXAtPmVjYy5zdGVwcyBleGNlZWRzClRPU0hJQkFfTkFORF9NQVhf
RUNDX1NURVBTPwoKdG9zaGliYV9uYW5kX2JlbmFuZF9pbml0KCkgYWxsb2NhdGVzIHN0YXR1c19i
dWYgYXMgYSBmaXhlZCAxNi1ieXRlIGJ1ZmZlcgooMiAqIFRPU0hJQkFfTkFORF9NQVhfRUNDX1NU
RVBTKSBhbmQgc2V0cyBjaGlwLT5lY2Muc2l6ZSB0byA1MTIgd2l0aG91dApjaGVja2luZyBtdGQt
PndyaXRlc2l6ZS4gIEZvciBhIGRldmljZSB3aXRoIGFuIDgxOTItYnl0ZSBwYWdlICh3aGljaApu
YW5kX2RlY29kZV9leHRfaWQoKSBhbGxvd3MpLCBuYW5kX3NjYW5fdGFpbCgpIHNldHMgY2hpcC0+
ZWNjLnN0ZXBzIHRvIDE2LgoKSW4gTlYtRERSIG1vZGUsIGxlbiBiZWNvbWVzIDMyIGFuZCBuYW5k
X2V4ZWNfb3AoKSB3cml0ZXMgcGFzdCB0aGUgMTYtYnl0ZQpoZWFwIGFsbG9jYXRpb24gc3RhdHVz
X2J1ZiwgdGhlbiB0aGUgY29weSBsb29wIHJlYWRzIHBhc3Qgc3RhdHVzX2J1ZiBhbmQKb3ZlcmZs
b3dzIHRoZSA4LWJ5dGUgc3RhY2sgYXJyYXkgZWNjX3N0YXR1cyBpbgp0b3NoaWJhX25hbmRfYmVu
YW5kX2VjY3N0YXR1cygpLgoKQ2hlY2tpbmcgbXRkLT53cml0ZXNpemUgYWdhaW5zdCBUT1NISUJB
X05BTkRfTUFYX0VDQ19TVEVQUyAqIDUxMiBpbgp0b3NoaWJhX25hbmRfYmVuYW5kX2luaXQoKSB3
b3VsZCBwcmV2ZW50IHRoZSBvdmVyZmxvdy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjQwOTU2MTkuMjYyNjM1LTEtemloZW5n
dzAzQDE2My5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
