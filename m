Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C756606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 09:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w3P0CG9r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVgafwhC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PVxfHXj9jbIzmH5KjjU2qKaAbisd1+o8+MSMH4JFQqc=; b=w3P0CG9rVkCZtIhlp1Klb3PJER
	f9EQ6AzChaKFA/gNqUVnLrxesCdQSGpBLQErIjJDyIBHrUNT/vrt2SU01TBBeiwpMyKdM3/6CfC55
	gvKZDFugvRbXz6posN992pQbnOnUeIrvXhv5ala5owTG/9m8Gk8Jqzj/JlDKBFkAn10qljXvjfz/g
	UF+NRRKkt4OKcHvQdV83w/ok6xRfGSK2UHWxUfjjnJtV3DYjVX1AQ+BDIZoh6J8g1UUzLfdFYJdyH
	13+NsN1ODwkQ1yqk6a9462cNsqXia3y5BbO8OaIETK5VXycnz7pTXo4LDWa2kAGBWk4L6aGZzYlQ/
	WPM56Q7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPlA-0000000HOKa-02Sz;
	Fri, 04 Dec 2026 09:39:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPl9-0000000HOKF-0XUU
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 09:39:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4D9043528;
	Fri,  4 Dec 2026 09:39:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AD3E1F000C2;
	Fri,  4 Dec 2026 09:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377158;
	bh=aX+VdAhGA7OPMBkaZxMvVfXLV8lR+Q+1nZvNcdk/+LI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVgafwhC+HHcaLvpv+3JMwGe/3qYDGPJkl51tp+I9+f+LTrM7p+fEY0KWDkLnToFG
	 CpjoOdjtb5y6+1K/ED1k9+JhLlWlwd3Xn6h5OVIQSCA9YgpMHOuGOB8B9ZRgTF1xIt
	 8XLzvkFG9nci9kA3WY6839qKrWmkAGguyGSQuvK81oyts3ixgncfuxtPbtlcbbpZsD
	 AQaE1EDCA8ZAilgbfM+niCOfn31KPX1R7U4oy2QGaRE74b6S/aD+LFitpaHHnD9w74
	 CWBn6mK5zlHChk+SVtGh0U69gRmjT2St/jWPHuwQG+fwcz7wWbdWUDyHqEL6T/yb33
	 Q3p4LviNaNG8A==
Message-ID: <sashiko-outbox-249530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] mtd: mtdchar: use mtd_alloc_buf() for the
 read/write bounce buffers
To: "Ping Li" <leeonion.muyu@gmail.com>, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com
Cc: tudor.ambarus@linaro.org, kyungmin.park@samsung.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261204091640.444442-4-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
 <20261204091640.444442-4-leeonion.muyu@gmail.com>
Date: Fri, 04 Dec 2026 09:39:17 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogbXRkY2hhcjog
bXRkX2FsbG9jX2J1ZigpIGRyb3BzIGxvdy1tZW1vcnkgYmFja29mZiBhbmQKICB3YXJucyBvbiBm
YWlsdXJlCi0gW01lZGl1bV0gbXRkOiBtdGRjaGFyOiBtdGRfYWxsb2NfYnVmKCkgY2FwcyBib3Vu
Y2UgYnVmZmVyIGF0CiAgS01BTExPQ19NQVhfU0laRQotLQoKY29tbWl0IDlhNGU4MTFkNzk1MWM4
ZGZmZDY2YzYzMGQzNmEzYjIwNGM2NDllYWYKQXV0aG9yOiBQaW5nIExpIDxsZWVvbmlvbi5tdXl1
QGdtYWlsLmNvbT4KCm10ZDogbXRkY2hhcjogdXNlIG10ZF9hbGxvY19idWYoKSBmb3IgdGhlIHJl
YWQvd3JpdGUgYm91bmNlIGJ1ZmZlcnMKClRoaXMgY29tbWl0IHN3aXRjaGVzIG10ZGNoYXJfcmVh
ZCgpIGFuZCBtdGRjaGFyX3dyaXRlKCkgZnJvbQptdGRfa21hbGxvY191cF90bygpL2tmcmVlKCkg
dG8gbXRkX2FsbG9jX2J1ZigpL210ZF9mcmVlX2J1ZigpIGFuZCB1cGRhdGVzCnRoZSBjb21tZW50
IGFib3ZlIG10ZGNoYXJfcmVhZCgpLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbXRkY2hh
ci5jIGIvZHJpdmVycy9tdGQvbXRkY2hhci5jCj4gaW5kZXggMmI2ZTcwODY0YmZiYi4uMDQ3NTQw
ZTI0YjAxYyAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9tdGRjaGFyLmMKPiArKysgYi9kcml2
ZXJzL210ZC9tdGRjaGFyLmMKClsgLi4uIF0KCj4gQEAgLTE0OSw3ICsxNDksNyBAQCBzdGF0aWMg
c3NpemVfdCBtdGRjaGFyX3JlYWQoc3RydWN0IGZpbGUgKmZpbGUsIGNoYXIgX191c2VyICpidWYs
IHNpemVfdCBjb3VudCwKPiAgCQlyZXR1cm4gMDsKPiAgCj4gIAlzaXplID0gY291bnQ7Cj4gLQlr
YnVmID0gbXRkX2ttYWxsb2NfdXBfdG8obXRkLCAmc2l6ZSk7Cj4gKwlrYnVmID0gbXRkX2FsbG9j
X2J1ZihtdGQsICZzaXplKTsKPiAgCWlmICgha2J1ZikKPiAgCQlyZXR1cm4gLUVOT01FTTsKCltT
ZXZlcml0eTogTWVkaXVtXQpDYW4gc3dpdGNoaW5nIG10ZGNoYXJfcmVhZCgpIGFuZCBtdGRjaGFy
X3dyaXRlKCkgdG8gbXRkX2FsbG9jX2J1ZigpCnJlZ3Jlc3MgcmVhZCgpIGFuZCB3cml0ZSgpIHVu
ZGVyIG1lbW9yeSBwcmVzc3VyZSBmb3IgZHJpdmVycyB3aXRoCmFsbG93c192bWFsbG9jX2J1ZnMg
c2V0PwoKVW5saWtlIG10ZF9rbWFsbG9jX3VwX3RvKCksIG10ZF9hbGxvY19idWYoKSBtYWtlcyBh
IHNpbmdsZQprdm1hbGxvYygqc2l6ZSwgR0ZQX0tFUk5FTCB8IF9fR0ZQX05PUkVUUlkpIGNhbGwg
d2l0aG91dCBzaXplIGJhY2tvZmYuCkluIG1lbWFsbG9jX2FwcGx5X2dmcF9zY29wZSgpLCBfX0dG
UF9OT1JFVFJZIGRpc2FibGVzIHJlY2xhaW0gZm9yIHZtYWxsb2MKcGFnZSB0YWJsZXMsIGNhdXNp
bmcgLUVOT01FTSBldmVuIHVuZGVyIG1vZGVyYXRlIG1lbW9yeSBwcmVzc3VyZS4KCkJlY2F1c2Ug
bXRkX2FsbG9jX2J1ZigpIG9taXRzIF9fR0ZQX05PV0FSTiwgdGhvc2UgZmFpbHVyZXMgYWxzbyBl
bWl0Cndhcm5fYWxsb2MoKSBzdGFjayB0cmFjZXMgdG8gZG1lc2cgZnJvbSBvcmRpbmFyeSB1c2Vy
c3BhY2UgSS9PLiAgRmFsbGluZwpiYWNrIHRvIHNtYWxsZXIgY2h1bmtzIHdpdGggX19HRlBfTk9X
QVJOIG9uIGxhcmdlIGF0dGVtcHRzIHdvdWxkIGtlZXAKbG93LW1lbW9yeSB0cmFuc2ZlcnMgd29y
a2luZyBjbGVhbmx5LgoKW1NldmVyaXR5OiBNZWRpdW1dCklzIEtNQUxMT0NfTUFYX1NJWkUgYW4g
YXBwcm9wcmlhdGUgdXBwZXIgYm91bmQgZm9yIHRoZSBib3VuY2UgYnVmZmVyCmFsbG9jYXRlZCBo
ZXJlIGFuZCBpbiBtdGRjaGFyX3dyaXRlKCk/CgptdGRfYWxsb2NfYnVmKCkgY2xhbXBzICpzaXpl
IHRvIEtNQUxMT0NfTUFYX1NJWkUsIHdoaWNoIHNjYWxlcyB3aXRoIHBhZ2UKc2l6ZSBhbmQgQVJD
SF9GT1JDRV9NQVhfT1JERVI6IG9uIGFybTY0IHdpdGggMTYgS2lCIG9yIDY0IEtpQiBwYWdlcywg
aXQKcmVhY2hlcyAzMiBNaUIgb3IgNTEyIE1pQi4KCkEgZnVsbC1kZXZpY2Ugb3IgZnVsbC1wYXJ0
aXRpb24gcmVhZCgpL3dyaXRlKCkgb24gYSA2NCBNaUIgZmxhc2ggdGhlbgpyZXF1ZXN0cyAzMiBN
aUIgdG8gNjQgTWlCIG9mIHZtYWxsb2MgbWVtb3J5IGluIG9uZSBzaG90LCBpbmNyZWFzaW5nIHZt
YXAKb3ZlcmhlYWQgYW5kIF9fR0ZQX05PUkVUUlkgYWxsb2NhdGlvbiBmYWlsdXJlcy4gIEEgZml4
ZWQgY2VpbGluZyAoc3VjaCBhcwptdGQtPmVyYXNlc2l6ZSwgYXMgaW4gbXRkY2hhcl9yZWFkX2lv
Y3RsKCkpIHdvdWxkIGF2b2lkIHRoaXMgc2NhbGluZy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDQwOTE2NDAuNDQ0NDQyLTEt
bGVlb25pb24ubXV5dUBnbWFpbC5jb20/cGFydD0zCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGlu
ZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
bXRkLwo=
