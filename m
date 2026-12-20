Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA97E606A31A
	for <linux-mtd@archiver.kernel.org>; Sun, 20 Dec 2026 13:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R4n5ZD2+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzK9iDuD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vdgMfFvFcN5gtBwEHz/4eC7h/1hQwzbjAYF8fOkIeaw=; b=R4n5ZD2+pX+0fftQJbnzJ0wtH2
	c/0MKsQ66cObT4f6p8h4d3nzLDnCIqG7FsXulCzMHGBTD8McRNns33OTj9qMpoA+0YvB1/lp3aoEk
	IOG7yfee+cpPlizRV0AN6kxReK2G91TqSMsYPyGm+9UiXWH2KybICOfRsvEbS9MbMP8OD4tt05OTa
	L3gD/gO/xHVw//NQ582OFfh7CP8Iph9rvBV4bXkvuKRAIQaKYZAdqJFf9U1He9f5U4vv1jZ+GEYYi
	8LR1GcPW0+k8Ue88+zQLrid3ezaMASN8X3L6m7lFRTUwi+lKQdvFtXZdK3dlpd4Qatj8PIG63vdh4
	6jUArOJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGk4-00000006DFC-47pE;
	Sun, 20 Dec 2026 13:14:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGk4-00000006DF5-0vgH
	for linux-mtd@lists.infradead.org;
	Sun, 20 Dec 2026 13:14:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 847FE600F5;
	Sun, 20 Dec 2026 13:14:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF691F000D9;
	Sun, 20 Dec 2026 13:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772463;
	bh=8L286d5e9S+5aZ4QS006E0bwl0XRbva7nG0WhQ5BbEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OzK9iDuDFOGUU6OztdqCJcAFjtCJUpprYyxhR0dYKhI/xKsUmIdk+lERHyvbuPCcy
	 7CZECXhXK/9fCBBz9eUjk5JaehhnzTAn2m2Hm5iUvdeAb1XqHEN1ugdhsZmjg87FRm
	 9n7XzZw8UzyOJzQhljjKNrAPJt4MrzTukY1SXQHxb+cSflpyElL0rJEerzjVdiwkkR
	 AAL43/WwHS5g13y9gvsHEiw3P/fAmzq4x8CyjAOBiifnAFaInxqjWVXuBB6L5VXxkc
	 x0zzOq1pjvECzY3rBROrQ9M3Nazcka91Ez9Xf7/4gZGBi1FRl4HmuLsPjZ7XvIkXW1
	 W8BoWa6j5JnAw==
Message-ID: <sashiko-outbox-280363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
To: "Ziheng Wei" <zihengw03@163.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261220130422.209542-1-zihengw03@163.com>
References: <20261220093324.183232-1-zihengw03@163.com>
 <20261220130422.209542-1-zihengw03@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:14:22 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiByYXduYW5kOiBz
dGFjayBkZHJidWYgRE1BLW1hcHBlZCBieSBDYWRlbmNlIE5BTkQgaW4KICBOVi1ERFIgbW9kZQot
LQoKY29tbWl0IDBlZTQ3YzUxNTBiOTkzMmE5NDJmOWMwN2Q1ZGFkZDgwZjkwY2Q1ZDQKQXV0aG9y
OiBaaWhlbmcgV2VpIDx6aWhlbmd3MDNAMTYzLmNvbT4KCm10ZDogcmF3bmFuZDogdG9zaGliYTog
aGFuZGxlIE5WLUREUiBpbiBCRU5BTkQgRUNDIHN0YXR1cyByZWFkCgpUaGlzIHBhdGNoIHVwZGF0
ZXMgdG9zaGliYV9uYW5kX2JlbmFuZF9yZWFkX2VjY3N0YXR1c19vcCgpIHRvIHVzZQpOQU5EX0NP
TU1PTl9USU1JTkdfTlMoKSBmb3IgdEFETF9taW4gYW5kIHRvIHJlYWQgMiAqIGNoaXAtPmVjYy5z
dGVwcyBieXRlcwppbnRvIGEgdGVtcG9yYXJ5IGJ1ZmZlciB3aGVuIE5WLUREUiBpcyBhY3RpdmUs
IGNvcHlpbmcgZXZlcnkgZXZlbiBieXRlIGJhY2sKaW50byBlY2Nfc3RhdHVzW10uCgo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9uYW5kX3Rvc2hpYmEuYyBiL2RyaXZlcnMvbXRk
L25hbmQvcmF3L25hbmRfdG9zaGliYS5jCj4gaW5kZXggMzIwNjJiMjZhMWY2Yy4uODUxOTAwMzAz
MmJlYSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9uYW5kX3Rvc2hpYmEuYwo+
ICsrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L25hbmRfdG9zaGliYS5jCj4gQEAgLTMyLDE2ICsz
MiwzNCBAQCBzdGF0aWMgaW50IHRvc2hpYmFfbmFuZF9iZW5hbmRfcmVhZF9lY2NzdGF0dXNfb3Ao
c3RydWN0IG5hbmRfY2hpcCAqY2hpcCwKPiAgCXU4ICplY2Nfc3RhdHVzID0gYnVmOwo+ICAKPiAg
CWlmIChuYW5kX2hhc19leGVjX29wKGNoaXApKSB7Cj4gLQkJY29uc3Qgc3RydWN0IG5hbmRfc2Ry
X3RpbWluZ3MgKnNkciA9Cj4gLQkJCW5hbmRfZ2V0X3Nkcl90aW1pbmdzKG5hbmRfZ2V0X2ludGVy
ZmFjZV9jb25maWcoY2hpcCkpOwo+ICsJCWNvbnN0IHN0cnVjdCBuYW5kX2ludGVyZmFjZV9jb25m
aWcgKmNvbmYgPQo+ICsJCQluYW5kX2dldF9pbnRlcmZhY2VfY29uZmlnKGNoaXApOwo+ICsJCXU4
IGRkcmJ1ZltUT1NISUJBX05BTkRfTUFYX0VDQ19TVEVQUyAqIDJdOwo+ICAJCXN0cnVjdCBuYW5k
X29wX2luc3RyIGluc3Ryc1tdID0gewo+ICAJCQlOQU5EX09QX0NNRChUT1NISUJBX05BTkRfQ01E
X0VDQ19TVEFUVVNfUkVBRCwKPiAtCQkJCSAgICBQU0VDX1RPX05TRUMoc2RyLT50QURMX21pbikp
LAo+ICsJCQkJICAgIE5BTkRfQ09NTU9OX1RJTUlOR19OUyhjb25mLCB0QURMX21pbikpLAo+ICAJ
CQlOQU5EX09QXzhCSVRfREFUQV9JTihjaGlwLT5lY2Muc3RlcHMsIGVjY19zdGF0dXMsIDApLAo+
ICAJCX07Cj4gIAkJc3RydWN0IG5hbmRfb3BlcmF0aW9uIG9wID0gTkFORF9PUEVSQVRJT04oY2hp
cC0+Y3VyX2NzLCBpbnN0cnMpOwo+ICsJCXVuc2lnbmVkIGludCBpOwo+ICsJCWludCByZXQ7Cj4g
IAo+IC0JCXJldHVybiBuYW5kX2V4ZWNfb3AoY2hpcCwgJm9wKTsKPiArCQlpZiAoY2hpcC0+ZWNj
LnN0ZXBzID4gVE9TSElCQV9OQU5EX01BWF9FQ0NfU1RFUFMpCj4gKwkJCXJldHVybiAtRU9QTk9U
U1VQUDsKPiArCj4gKwkJLyogRUNDIHN0YXR1cyBieXRlcyBhcmUgcmVjZWl2ZWQgdHdpY2UgaW4g
TlYtRERSIG1vZGUgKi8KPiArCQlpZiAobmFuZF9pbnRlcmZhY2VfaXNfbnZkZHIoY29uZikpIHsK
PiArCQkJaW5zdHJzWzFdLmN0eC5kYXRhLmxlbiAqPSAyOwo+ICsJCQlpbnN0cnNbMV0uY3R4LmRh
dGEuYnVmLmluID0gZGRyYnVmOwo+ICsJCX0KPiArCj4gKwkJcmV0ID0gbmFuZF9leGVjX29wKGNo
aXAsICZvcCk7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHBhc3NpbmcgdGhlIHN0YWNrLWFsbG9j
YXRlZCBkZHJidWYgdG8gbmFuZF9leGVjX29wKCkgcmVzdWx0IGluIGEgRE1BCm1hcHBpbmcgb24g
dGhlIGtlcm5lbCBzdGFjaz8KCkluIGNhZGVuY2UtbmFuZC1jb250cm9sbGVyLmMsIGNhZGVuY2Vf
bmFuZF9yZWFkX2J1ZigpIGNoZWNrcwpjYWRlbmNlX25hbmRfZG1hX2J1Zl9vaygpIGFuZCBjYWxs
cyBjYWRlbmNlX25hbmRfc2xhdmVfZG1hX3RyYW5zZmVyKCksCndoaWNoIHBhc3NlcyBidWYgdG8g
ZG1hX21hcF9zaW5nbGUoLi4uLCBETUFfRlJPTV9ERVZJQ0UpLgpjYWRlbmNlX25hbmRfZG1hX2J1
Zl9vaygpIG9taXRzICFvYmplY3RfaXNfb25fc3RhY2soYnVmKS4KCkRvdWJsaW5nIGxlbiBpbiBO
Vi1ERFIgbW9kZSBtYWtlcyBhIDJLQi1wYWdlIHJlYWQgOCBieXRlcywgbWF0Y2hpbmcKRE1BX0RB
VEFfU0laRV9BTElHTi4gIE9uIGtlcm5lbHMgd2l0aG91dCBDT05GSUdfVk1BUF9TVEFDSywKdmly
dF9hZGRyX3ZhbGlkKGRkcmJ1ZikgaXMgdHJ1ZSwgc28gRE1BLW1hcHBpbmcgZGRyYnVmIHRyaWdn
ZXJzCkNPTkZJR19ETUFfQVBJX0RFQlVHIHdhcm5pbmdzIGFuZCByaXNrcyBjb3JydXB0aW5nIGFk
amFjZW50IHN0YWNrIGRhdGEuCgpBbGxvY2F0aW5nIGRkcmJ1ZiBvbiB0aGUgaGVhcCAoYXMgaW4g
bmFuZF9yZWFkaWRfb3AoKSBhbmQKbmFuZF9yZWFkX2RhdGFfb3AoKSkgYXZvaWRzIHBhc3Npbmcg
YSBzdGFjayBidWZmZXIgdG8gbmFuZF9leGVjX29wKCksIGFuZApjYWRlbmNlX25hbmRfZG1hX2J1
Zl9vaygpIHNob3VsZCBhbHNvIGNoZWNrICFvYmplY3RfaXNfb25fc3RhY2soYnVmKS4KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MjAxMzA0MjIuMjA5NTQyLTEtemloZW5ndzAzQDE2My5jb20/cGFydD0xCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1
c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtbXRkLwo=
