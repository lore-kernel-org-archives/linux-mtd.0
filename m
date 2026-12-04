Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDF3606A332
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 08:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z4MtlMb6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSyIMRA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6AM/s6/WfWDstpojDe9rslJuYWhV144sC5tfxkZRyCk=; b=z4MtlMb6OsslMdLL80Lq7RkY1S
	uaGHwYbyMAkzn/XYi8xB1g2ntF6UlV2f0xgPJRz2TYZqSv9TSjkdPyhvEVgiULKQZ37kakuu5DVo8
	YqUx7BhGICi+jznbkie0xML+67u6Ly37XKpmGR6OfApNNn9sOts/fkt5ikMdl9KePxObSreMrLUu/
	Cf8Z9oIH0m4Ng5rSi7ExhHouQm2Go1qIWW07j+tqoaTGKgZB3UY4SNwDguxQj87twOURUFRLlPSYI
	64WAZrlAWC3n2wpjPx//SFAxX7ihepK0vgAVZhYd2KcRkGyvPEqRyFX/u9QY0Xl6+DtOMGUr62Ob/
	bm06qK0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOFu-0000000H2lH-4A8Y;
	Fri, 04 Dec 2026 08:02:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOFr-0000000H2kk-0DPa
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 08:02:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DCCF6053C;
	Fri,  4 Dec 2026 08:02:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B221F000C2;
	Fri,  4 Dec 2026 08:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371373;
	bh=z/Ss7bedgS6LDVgMQXzD3YzSKgTJtGdpFBFmpMz+LLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QSyIMRA6NO3STmi8UK9jFxD85xeBiIj8/zn8rnXLV3eCHwFylvI6lyvmjKihjzb5h
	 AztZ0v6+r2vwad6F9wfcF21GPBJ9SltL0ZuEl5+vkb+EAalhLZescNhbEPSq74UfnQ
	 izZ8zMdXFL6SXSzr7aPCQdFaF/VSG79bNtRS1znStSLxl1FxTaFvFZgpMQXj5xS6E+
	 gIapMMEUN0qd67kanJcfC2CgyM1FwCQ33uGcaMUXX8x/vJ8pNSk/d3OOLt7gN1AdfW
	 QaP0G5tSVBGLU9DavU6e/ML4JQ/6o4Ys9I/trQYsWg1Oehjo3/bP9bpTakJwSXLBEV
	 rhHn5do36imGw==
Message-ID: <sashiko-outbox-249358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mtd: spinand: Avoid encoding the plane select bit twice
To: =?utf-8?b?5YWw5rab?= <tao.lan@d-robotics.cc>, miquel.raynal@bootlin.com, linux-mtd@lists.infradead.org
Cc: richard@nod.at, vigneshr@ti.com, broonie@kernel.org, vikrantyadav4802@gmail.com
In-Reply-To: <20261204074839.3822300-1-tao.lan@d-robotics.cc>
References: <20261204074839.3822300-1-tao.lan@d-robotics.cc>
Date: Fri, 04 Dec 2026 08:02:53 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGluYW5kOiB1bnVz
ZWQgcGxhbmUtc2VsZWN0IGZsYWdzIGxlZnQgaW4gc3BpbmFuZC5oIGFuZAogIG1hY3Jvbml4LmMK
LS0KCmNvbW1pdCBkZWU2ZDlkODM3NDcyMDdiZjk0YTAxNzFkZDJlM2U2OWE2NmMyMGRlCkF1dGhv
cjogdGFvLmxhbiA8dGFvLmxhbkBkLXJvYm90aWNzLmNjPgoKbXRkOiBzcGluYW5kOiBBdm9pZCBl
bmNvZGluZyB0aGUgcGxhbmUgc2VsZWN0IGJpdCB0d2ljZQoKVGhpcyBjb21taXQgcmVtb3ZlcyB0
aGUgcGxhbmUtc2VsZWN0IGJpdCBlbmNvZGluZyBmcm9tCnNwaW5hbmRfcmVhZF9mcm9tX2NhY2hl
X29wKCkgYW5kIHNwaW5hbmRfd3JpdGVfdG9fY2FjaGVfb3AoKSwgbGVhdmluZwpwbGFuZSBhZGRy
ZXNzaW5nIHNvbGVseSB0byB0aGUgZGlybWFwIGRlc2NyaXB0b3IgYmFzZSBvZmZzZXQgc2V0IGJ5
CnNwaW5hbmRfY3JlYXRlX2Rpcm1hcCgpLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFu
ZC9zcGkvY29yZS5jIGIvZHJpdmVycy9tdGQvbmFuZC9zcGkvY29yZS5jCj4gaW5kZXggZTg4Mzc0
NTI5OWE0ZS4uMTc2ZmQ4YmNmNjg5ZSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Nw
aS9jb3JlLmMKPiArKysgYi9kcml2ZXJzL210ZC9uYW5kL3NwaS9jb3JlLmMKPiBAQCAtNTMxLDkg
KzUzMSw2IEBAIHN0YXRpYyBpbnQgc3BpbmFuZF9yZWFkX2Zyb21fY2FjaGVfb3Aoc3RydWN0IHNw
aW5hbmRfZGV2aWNlICpzcGluYW5kLAo+ICAJZWxzZQo+ICAJCXJkZXNjLT5pbmZvLm9wX3RtcGwt
PmRhdGEuZWNjID0gZmFsc2U7Cj4gIAo+IC0JaWYgKHNwaW5hbmQtPmZsYWdzICYgU1BJTkFORF9I
QVNfUkVBRF9QTEFORV9TRUxFQ1RfQklUKQo+IC0JCWNvbHVtbiB8PSByZXEtPnBvcy5wbGFuZSA8
PCBmbHMobmFuZGRldl9wYWdlX3NpemUobmFuZCkpOwo+IC0KPiAgCXdoaWxlIChuYnl0ZXMpIHsK
PiAgCQlyZXQgPSBzcGlfbWVtX2Rpcm1hcF9yZWFkKHJkZXNjLCBjb2x1bW4sIG5ieXRlcywgYnVm
KTsKPiAgCQlpZiAocmV0IDwgMCkKPiBAQCAtNjI1LDkgKzYyMiw2IEBAIHN0YXRpYyBpbnQgc3Bp
bmFuZF93cml0ZV90b19jYWNoZV9vcChzdHJ1Y3Qgc3BpbmFuZF9kZXZpY2UgKnNwaW5hbmQsCj4g
IAllbHNlCj4gIAkJd2Rlc2MtPmluZm8ub3BfdG1wbC0+ZGF0YS5lY2MgPSBmYWxzZTsKPiAgCj4g
LQlpZiAoc3BpbmFuZC0+ZmxhZ3MgJiBTUElOQU5EX0hBU19QUk9HX1BMQU5FX1NFTEVDVF9CSVQp
Cj4gLQkJY29sdW1uIHw9IHJlcS0+cG9zLnBsYW5lIDw8IGZscyhuYW5kZGV2X3BhZ2Vfc2l6ZShu
YW5kKSk7Cj4gLQo+ICAJd2hpbGUgKG5ieXRlcykgewo+ICAJCXJldCA9IHNwaV9tZW1fZGlybWFw
X3dyaXRlKHdkZXNjLCBjb2x1bW4sIG5ieXRlcywgYnVmKTsKPiAgCQlpZiAocmV0IDwgMCkKCltT
ZXZlcml0eTogTG93XQpTaG91bGQgU1BJTkFORF9IQVNfUkVBRF9QTEFORV9TRUxFQ1RfQklUIGFu
ZCBTUElOQU5EX0hBU19QUk9HX1BMQU5FX1NFTEVDVF9CSVQKYWxzbyBiZSByZW1vdmVkIGZyb20g
aW5jbHVkZS9saW51eC9tdGQvc3BpbmFuZC5oIGFuZApkcml2ZXJzL210ZC9uYW5kL3NwaS9tYWNy
b25peC5jPwoKRGVsZXRpbmcgdGhlc2UgdHdvIGNoZWNrcyByZW1vdmVzIHRoZSBvbmx5IHJlYWRl
cnMgb2YgYm90aCBmbGFncyBpbiB0aGUgdHJlZSwKc2luY2Ugc3BpbmFuZF9jcmVhdGVfZGlybWFw
KCkgYWxyZWFkeSBlbmNvZGVzIHRoZSBwbGFuZSB1bmNvbmRpdGlvbmFsbHkuCkxlYXZpbmcgdGhl
IHVudXNlZCBkZWZpbml0aW9ucyBhbmQgbWFjcm9uaXhfc3BpbmFuZF90YWJsZSBlbnRyaWVzIGJl
aGluZCBtYWtlcwppdCBsb29rIGxpa2UgdGhvc2UgZmxhZ3Mgc3RpbGwgY29udHJvbCBjb2x1bW4g
cGxhbmUgYWRkcmVzc2luZy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hp
a28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDQwNzQ4MzkuMzgyMjMwMC0xLXRhby5sYW5AZC1yb2Jv
dGljcy5jYz9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
