Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EE8606A31A
	for <linux-mtd@archiver.kernel.org>; Sat, 12 Dec 2026 06:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zu6d/v3F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWslQLUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rMWW7jpfwlHmWvmEv+taI3TTVBn5UAQuGlJq7yHx9Yw=; b=zu6d/v3FIegPNgq6yOvwoAn+Yp
	l6jqdKP41ELbLgCpPiJscoIs6yVU4ghuhEQ1zTknAneXaYCAivDmoQ3C7ZmUjvwBXxV14vCnrGcD2
	cgD4ZGI+M1DDha7ar+935QAyfx8ByGk65xRENedabWASvyEoa4CH2Gsrqd8WtJ+YTMYjGXiGcg5dt
	IxNRWNNl4Fsz6wAl2WmbMcNjNjX3A8cO7LvSwumLKzEmDPt12ULWi9q069RromPF4sHz/y5V+Gp9Z
	x82a72RzqpVpMD4kyVWca/xPbWkzEtwgchkxJbUfnnDVViCYCajTLrhS77ZJltTzyMpBBtLbjcIVl
	fzH9uvNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcH11-00000002cFD-0hae;
	Sat, 12 Dec 2026 06:55:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcH0z-00000002cF7-1P3Z
	for linux-mtd@lists.infradead.org;
	Sat, 12 Dec 2026 06:55:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93FA160624;
	Sat, 12 Dec 2026 06:55:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37231F00936;
	Sat, 12 Dec 2026 06:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058528;
	bh=R8HrjnanEWpnzICA7WllKrD+0aJLdHnMWlDZrZ+0Cx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HWslQLUKTxIOuaKf3kT5LtOM47GnO1edy1PipNDcAzlarHnb8CZuFdkDa+V+9/e2E
	 NmDFOdMjImlglh3RJiRiiBJVXM+Evets3vKMWZEyNT7/DGNUYLnWu/RbCKy+8x+6Pq
	 ZRTDrz8ZlaHURYPoduO3mmEgfkIL+wNwVL1pwtWIpdbEw693NkS+xyMH9/Fsw6MIXU
	 fx8Did0nLqI+h7cTJna86Vo91NOeb+zWzKYOexLoC9URN9M5hbP2SP3goG7UPnKlJ7
	 hjnAQ52TsZrmwQHJSVBpumuvL0IjAThsvlTruCuYh12gDWEhuyHeC9/TX69PFxlTGv
	 JOQVK+n7HnXKA==
Message-ID: <sashiko-outbox-265141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
 <20261212-b4-cs7542-nand-v15-3-178a2b9d060e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 06:55:27 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gbXRkOiByYXduYW5kOiBj
czc1MnhfbmFuZF9kZXRhY2goKSBmYWlscyB0byBkcmFpbiB1bmxvY2tlZAogIGV4ZWNfb3AoKSBw
YXRocwotLQoKY29tbWl0IGQ4ZTI2NjIzNDE0M2EzNmJlZmM1MjA3YWUzZGQ0ZTc4NTcwM2U0ZDQK
QXV0aG9yOiBGaWwgRHVuc2t5IDxmaWxpcHAuZHVuc2t5QGdtYWlsLmNvbT4KCm10ZDogcmF3bmFu
ZDogQWRkIENvcnRpbmEgQ1M3NTQyIGNvbnRyb2xsZXIgc3VwcG9ydAoKVGhpcyBjb21taXQgYWRk
cyBhIHJhdyBOQU5EIGNvbnRyb2xsZXIgZHJpdmVyIGZvciB0aGUgQ29ydGluYSBDUzc1NDIKdXNp
bmcgcHJvZ3JhbW1lZCBJL08sIHRoZSBOQU5EIG9wZXJhdGlvbiBwYXJzZXIsIGFuZCBvcHRpb25h
bCAyNTYtYnl0ZQpoYXJkd2FyZSBIYW1taW5nIEVDQy4KCkxpbms6IGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL2FsbC9zYXNoaWtvLW91dGJveC0yNTY2MzJAa2VybmVsLm9yZy8KTGluazogaHR0cHM6
Ly9sb3JlLmtlcm5lbC5vcmcvYWxsL3Nhc2hpa28tb3V0Ym94LTI1ODU1NkBrZXJuZWwub3JnLwoK
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvY3M3NTJ4X25hbmQuYyBiL2RyaXZl
cnMvbXRkL25hbmQvcmF3L2NzNzUyeF9uYW5kLmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGlu
ZGV4IDAwMDAwMDAwMDAwMDAuLjY4MmI3MDMzYTY4NDYKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIv
ZHJpdmVycy9tdGQvbmFuZC9yYXcvY3M3NTJ4X25hbmQuYwoKWyAuLi4gXQoKPiArc3RhdGljIGlu
dCBjczc1MnhfbmFuZF9leGVjX29wKHN0cnVjdCBuYW5kX2NoaXAgKmNoaXAsCj4gKwkJCSAgICAg
ICBjb25zdCBzdHJ1Y3QgbmFuZF9vcGVyYXRpb24gKm9wLCBib29sIGNoZWNrX29ubHkpCj4gK3sK
PiArCXN0cnVjdCBjczc1MnhfbmFuZF9ob3N0ICpoID0gdG9faG9zdChjaGlwKTsKPiArCXVuc2ln
bmVkIGludCBpOwo+ICsJaW50IHJldDsKPiArCj4gKwlpZiAoIWNoZWNrX29ubHkgJiYgUkVBRF9P
TkNFKGgtPmRldGFjaGVkKSkKPiArCQlyZXR1cm4gLUVOT0RFVjsKClsgLi4uIF0KCj4gK3N0YXRp
YyB2b2lkIGNzNzUyeF9uYW5kX2RldGFjaChzdHJ1Y3QgY3M3NTJ4X25hbmRfaG9zdCAqaCkKPiAr
ewo+ICsJLyogRHJhaW4gY2hpcCBvcGVyYXRpb25zIGJlZm9yZSBkZXZyZXMgcmVsZWFzZXMgdGhl
IHJlZ2lzdGVycyBhbmQgY2xvY2tzLiAqLwo+ICsJZ3VhcmQobXV0ZXgpKCZoLT5jb250cm9sbGVy
LmxvY2spOwo+ICsJV1JJVEVfT05DRShoLT5kZXRhY2hlZCwgdHJ1ZSk7Cj4gKwkvKiBEaXNjYXJk
IGEgY2FjaGVkIHBhZ2Ugc28gZGV0YWNoZWQgcmVhZGVycyBjYW5ub3QgaGl0IGluIHRoZSBjYWNo
ZS4gKi8KPiArCW5hbmRfZ2V0X2RhdGFfYnVmKCZoLT5jaGlwKTsKPiArfQoKW1NldmVyaXR5OiBN
ZWRpdW1dCkNhbiBjczc1MnhfbmFuZF9kZXRhY2goKSByZXR1cm4gd2hpbGUgYSBjb25jdXJyZW50
IGV4ZWNfb3AoKSBpcyBzdGlsbAphY2Nlc3NpbmcgaC0+aW9iYXNlX2ZsPwoKY3M3NTJ4X25hbmRf
ZGV0YWNoKCkgb25seSBsb2NrcyBoLT5jb250cm9sbGVyLmxvY2ssIHdoaWxlCmNzNzUyeF9uYW5k
X2V4ZWNfb3AoKSBjaGVja3MgaC0+ZGV0YWNoZWQgd2l0aG91dCBob2xkaW5nIGEgZHJpdmVyIGxv
Y2sKYWNyb3NzIGl0cyBNTUlPIHBvbGxpbmcuCgpOb3QgYWxsIHJhdyBOQU5EIGNhbGxlcnMgaG9s
ZCBjb250cm9sbGVyLmxvY2s6Cl9fbWFjcm9uaXhfMzBsZnhnMThhY19yd19vdHAoKSBob2xkcyBu
ZWl0aGVyIGNoaXAtPmxvY2sgbm9yCmNvbnRyb2xsZXIubG9jaywgYW5kIG5hbmRfc3VzcGVuZCgp
IC8gbmFuZF9yZXN1bWUoKSBob2xkIG9ubHkgY2hpcC0+bG9jay4KCkNQVTAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBDUFUxCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBt
dGRjaGFyX3JlYWQoKSAoTVREX0ZJTEVfTU9ERV9PVFBfVVNFUikKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgX19tYWNyb25peF8zMGxmeGcxOGFjX3J3X290cCgpCiAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY3M3NTJ4X25hbmRfZXhlY19vcCgpCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBSRUFEX09OQ0UoaC0+ZGV0YWNoZWQp
ID09IGZhbHNlCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjczc1Mnhf
bmFuZF9waW8oKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb25k
X3Jlc2NoZWQoKQpjczc1MnhfbmFuZF9yZW1vdmUoKQogIGNzNzUyeF9uYW5kX2RldGFjaCgpCiAg
ICBsb2NrKCZoLT5jb250cm9sbGVyLmxvY2spCiAgICBXUklURV9PTkNFKGgtPmRldGFjaGVkLCB0
cnVlKQogICAgdW5sb2NrKCZoLT5jb250cm9sbGVyLmxvY2spCiAgbXRkX2RldmljZV91bnJlZ2lz
dGVyKCkKICBkZXZyZXMgdW5tYXBzIGgtPmlvYmFzZV9mbAogICAgYW5kIGRpc2FibGVzIEFYSSBj
bG9jawogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmbF9yZWFkbCgp
ICA8LS0gdXNlLWFmdGVyLXVubWFwCgpXaGVuIC9kZXYvbXRkWCBpcyBoZWxkIG9wZW4sIG10ZF9k
ZXZpY2VfdW5yZWdpc3RlcigpIHJldHVybnMgd2l0aG91dAp3YWl0aW5nIGZvciBhY3RpdmUgT1RQ
IEkvTywgYWxsb3dpbmcgZGV2cmVzIHRvIHVubWFwIHRoZSByZWdpc3RlcnMgYW5kCmRpc2FibGUg
dGhlIEFYSSBjbG9jayB3aGlsZSBDUFUxIGlzIHN0aWxsIHBvbGxpbmcuICBUaGlzIGNhdXNlcyBh
CnVzZS1hZnRlci11bm1hcCBmYXVsdCBvciBidXMgaGFuZy4KClNlcmlhbGl6aW5nIE1NSU8gYWNj
ZXNzIGluIGNzNzUyeF9uYW5kX2V4ZWNfb3AoKSBhbmQgaGFtbWluZ19jb3JyZWN0KCkKYWdhaW5z
dCBjczc1MnhfbmFuZF9kZXRhY2goKSB3aXRoIGEgZHJpdmVyLW93bmVkIGxvY2sgd291bGQgY2xv
c2UgYm90aApwYXRocy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTItYjQtY3M3NTQyLW5hbmQtdjE1LTAtMTc4YTJiOWQwNjBl
QGdtYWlsLmNvbT9wYXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
