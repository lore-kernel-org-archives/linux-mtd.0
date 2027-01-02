Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508C5606A686
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DJg7SIqR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgXiXzkX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e4HITNAPY+NxR1jE96JdDrFGQUz1uj/psa43EjkyQK0=; b=DJg7SIqR1VKczbkwIPEPs1Gz0/
	9eWlPKASAblI7quuTrErJWduN4AWeh4qN/weJfsA1QjT4+IdatIi2TG2PN158qKvX/BAdY028Pksw
	yIB0PDVisgM0HE34eFSwpYZvcioVfflXRaWDbgWj+8shpy87Yu0Xi0Zy8QWjNIuuJqwWFuYFHdAet
	xWLVozqL2ZbZCvBP4JDQqOEhhRcuMnc6wDafRcq1ox81EwDm7QwWCoM70oXNj19+xL5jsLuUusqGG
	IhpENtZv8/FKzockxJY7bR44bWC6eaWitH+l9PR8vEtIue+3XH/p4c+pzLdQJLKS3fM/ghud7aREC
	5KPYBAhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsd8-00000002Ayo-2S5H;
	Sat, 02 Jan 2027 06:30:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsd7-00000002Ayi-2o2l
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:30:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3FB6601C8;
	Sat,  2 Jan 2027 06:30:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C3B1F000C4;
	Sat,  2 Jan 2027 06:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871416;
	bh=BLw5W1fF9j8WhbFVblvLzbWz1WjtnEOdtUjZyflJnts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OgXiXzkXykJWVIPOCj/hVkq0c2RkU0TjYYYeFuTSIruD7QYxB3/kI0uaIpqT3m60r
	 KJy9FMwK8Icdjkl70wp8ZiJKIqqrts+BKzXnU5qpBvU11SSiHipTLGe11jJf/BT0vF
	 dSzHpN+NVoWVtF8DKVld1tnAEs2if7iE1uq3nwKSGh+KFoG+niUlfGmgpMXfLVbUtT
	 z9uqmFWrBJNU9iI9yoBjRSAh9rs2Q1CR+kaPwfgUcZPZJ+1pudeTFS4aCwtUV4A8Hh
	 1odBqt+1nXjAb+pwRfm80iFiSTfJCeWcch2pzGZY43gY4rXGcS7N2LldQfWGaZjdqe
	 y18yXiQzEbDpg==
Message-ID: <sashiko-outbox-295216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] ubifs: replay: don't miss a dangling branch behind
 other names
To: "Chung-Wei Lan" <zwwe1f@gmail.com>, "Richard Weinberger" <richard@nod.at>
Cc: "Zhihao Cheng" <chengzhihao1@huawei.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Artem Bityutskiy" <dedekind1@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20270102061205.4041-9-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
 <20270102061205.4041-9-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 06:30:15 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gdWJpZnM6IGZhbGxpYmxl
X3Jlc29sdmVfY29sbGlzaW9uKCkgc2tpcHMgdmFsaWQgeGVudHMgaW4KICB1Ymlmc190bmNfbmV4
dF9lbnQoKQotLQoKY29tbWl0IGY4Njk5MjYxYmE1Mjg4NWRjZTg0ZGFiOWZhMmU0OTBmZjdjMDQz
YTcKQXV0aG9yOiBDaHVuZy1XZWkgTGFuIDx6d3dlMWZAZ21haWwuY29tPgoKdWJpZnM6IHJlcGxh
eTogZG9uJ3QgbWlzcyBhIGRhbmdsaW5nIGJyYW5jaCBiZWhpbmQgb3RoZXIgbmFtZXMKClRoaXMg
Y29tbWl0IHVwZGF0ZXMgZmFsbGlibGVfcmVzb2x2ZV9jb2xsaXNpb24oKSB0byBrZWVwIHNjYW5u
aW5nIHJpZ2h0CnBhc3QgTkFNRV9HUkVBVEVSIGVudHJpZXMgd2hlbiBhZGRpbmcgaXMgMCwgc28g
YSB0cmFpbGluZyBkYW5nbGluZyBicmFuY2gKd2l0aCB0aGUgc2FtZSBoYXNoIGtleSBpcyBub3Qg
bWlzc2VkIGR1cmluZyByZXBsYXkuCgo+IGRpZmYgLS1naXQgYS9mcy91Ymlmcy90bmMuYyBiL2Zz
L3ViaWZzL3RuYy5jCj4gaW5kZXggMmE5ODMwY2RiMWU0Mi4uMTM4MGRiNWM2NjM5YyAxMDA2NDQK
PiAtLS0gYS9mcy91Ymlmcy90bmMuYwo+ICsrKyBiL2ZzL3ViaWZzL3RuYy5jCj4gQEAgLTEwMDks
OCArMTAwOSwxMiBAQCBzdGF0aWMgaW50IGZhbGxpYmxlX3Jlc29sdmVfY29sbGlzaW9uKHN0cnVj
dCB1Ymlmc19pbmZvICpjLAo+ICAJCQllcnIgPSBmYWxsaWJsZV9tYXRjaGVzX25hbWUoYywgJnpu
b2RlLT56YnJhbmNoW25uXSwgbm0pOwo+ICAJCQlpZiAoZXJyIDwgMCkKPiAgCQkJCXJldHVybiBl
cnI7Cj4gLQkJCWlmIChlcnIgPT0gTkFNRV9HUkVBVEVSKQo+IC0JCQkJYnJlYWs7Cj4gKwkJCWlm
IChlcnIgPT0gTkFNRV9HUkVBVEVSKSB7Cj4gKwkJCQlpZiAoYWRkaW5nKQo+ICsJCQkJCWJyZWFr
Owo+ICsJCQkJLyogQSBkYW5nbGluZyBicmFuY2ggbWF5IGJlIGJlaGluZCB0aGlzIG9uZSAqLwo+
ICsJCQkJY29udGludWU7Cj4gKwkJCX0KPiAgCQkJKnpuID0gem5vZGU7Cj4gIAkJCSpuID0gbm47
Cj4gIAkJCWlmIChlcnIgPT0gTkFNRV9NQVRDSEVTKQoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiB0
aGlzIGNhdXNlIHViaWZzX3RuY19uZXh0X2VudCgpIHRvIHNraXAgdmFsaWQgY29sbGlkaW5nIGVu
dHJpZXMgd2hlbgp3YWxraW5nIHhhdHRycyBkdXJpbmcgcmVwbGF5PwoKdWJpZnNfdG5jX25leHRf
ZW50KCkgYWxzbyBjYWxscyBmYWxsaWJsZV9yZXNvbHZlX2NvbGxpc2lvbigpIHdpdGggYWRkaW5n
CnNldCB0byAwIHdoZW4gYy0+cmVwbGF5aW5nIGlzIHNldCwgdGhlbiBhZHZhbmNlcyBmcm9tICgq
em4sICpuKSB3aXRoCnRuY19uZXh0KCkuICBDb250aW51aW5nIHBhc3QgTkFNRV9HUkVBVEVSIGxl
dHMgaXQgbWF0Y2ggYSB0cmFpbGluZwpkYW5nbGluZyBicmFuY2ggYW5kIG1vdmUgdGhlIGN1cnNv
ciBwYXN0IHZhbGlkIGVudHJpZXMuCgpEdXJpbmcgcmVwbGF5LCB1Ymlmc190bmNfcmVtb3ZlX2lu
bygpIHdhbGtzIHhhdHRycyB3aXRoCnViaWZzX3RuY19uZXh0X2VudCgpIGFuZCBkZWxldGVzIGVh
Y2ggY29sbGlkaW5nIGVudHJ5IG1pZC1sb29wLiAgV2l0aApjb2xsaWRpbmcgeGF0dHJzIFthLCBi
LCBjLCBEXSB3aGVyZSBEIGlzIGEgZGFuZ2xpbmcgYnJhbmNoLCByZW1vdmluZyBiCmxlYXZlcyBb
YSwgYywgRF0sIGFuZCB0aGUgbmV4dCBjYWxsIHNlYXJjaGVzIGZvciB0aGUgYWJzZW50IGIuCgpJ
ZiB1Ymlmc19sb29rdXBfbGV2ZWwwKCkgbGFuZHMgb24gYSwgdGhlIHJpZ2h0IHNjYW4gbm93IHNr
aXBzIGMsIG1hdGNoZXMKRCwgYW5kIHRuY19uZXh0KCkganVtcHMgcGFzdCB0aGUgaGFzaCBrZXkg
d2l0aG91dCB2aXNpdGluZyBjLgp1Ymlmc190bmNfcmVtb3ZlX2lubygpIHRoZW4gcmVtb3ZlcyBj
J3MgeGVudCBrZXkgYXQgdGhlIGVuZCB3aXRob3V0CnJlbW92aW5nIGMncyB4YXR0ciBpbm9kZSwg
bGVha2luZyB0aGF0IGlub2RlIGFuZCBpdHMgZGF0YSBvbiBmbGFzaC4KCkRpc3Rpbmd1aXNoaW5n
IGRhbmdsaW5nLWJyYW5jaCBkZWxldGlvbiBjYWxsZXJzIGZyb20gdWJpZnNfdG5jX25leHRfZW50
KCkKd291bGQgYXZvaWQgYWR2YW5jaW5nIHRoZSBpdGVyYXRpb24gY3Vyc29yIHBhc3QgdmFsaWQg
ZW50cmllcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMv
cGF0Y2hzZXQvMjAyNzAxMDIwNjEyMDUuNDA0MS0xLXp3d2UxZkBnbWFpbC5jb20/cGFydD04Cgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGlu
dXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
