Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4708E606A32D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 09:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D2xpG66Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9BpNSxA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DttIbbgmdxv/5TLcpoyjRINDryZq5Bc2yivXyT3ERX4=; b=D2xpG66QpuSdwtMpLAulHCwqEM
	zJ7gaq6heg0ae4F2bQP+K6dkLUQZ7cTPj0XvTcbjPGAlCKVNRKrufKVIQGfAFMo5g90QnKYG/EbO0
	JklpWgyoZKlcWBELqSsvAGjCrjIuwQ6gpmlvHLsc9XMOuJwR8lAW3myQwG+4b+jsG069BZUOchUJ9
	vfmnO0g7JUIbmJDq9jTvX3A71gGfLvzLtlw9c9jFgAYrd2BLPiTxSnzaU6P65iXft4ggjotquo6JJ
	FPgrhPwEb81orXdKIbyNCDjcDJBhgzX8k7ewbGqRl3cInyDt73faxvwZf+4tI9aaNNN2e+hV8WWbY
	VNvOZIjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE8W-0000000BQ8S-1ZCm;
	Wed, 09 Dec 2026 09:38:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE8M-0000000BQ6b-0iwl
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 09:38:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4BD745446;
	Wed,  9 Dec 2026 09:38:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD8A1F00936;
	Wed,  9 Dec 2026 09:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809125;
	bh=pzPlYyjABLxlqQjJoW22+oWr8Sg7iCfTNv2JevRD8KA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M9BpNSxAxan5bwusEHrFO5e+bGyVMjPnaSV/JPZekGnzamfHkIgAtVPkN1uYHIz9J
	 L4gYwwlMTeKPuD89hH6YWBE+fPVvZgaMmFEC/pbQJZm6Av4brMARIWN8mwP/7hYuBx
	 CuwX/NxLfsma8/O0v9xYDcbs+h8stRj28Eisu+KfP+ER67J/ZzCkjnTCNVRMEhHDv5
	 Dx/bgEmJh4rjcPOhvvI18ipQD6haiInsUJWKXyfaIq/D5CW5x+P0oHpxHi+OV3em1l
	 UBK20TiT+So9pR4DJRH6sz5yxkRldWpPqvQUqixnowObkRm4FmKXpivzae43IK+puh
	 MPBTRNrmnS3ew==
Message-ID: <sashiko-outbox-258411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] mtd: spi-nor: gigadevice: Add support for
 gd55lb01gf
To: "Teng Wu" <gigadevice2025@gmail.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>
Cc: "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard Weinberger" <richard@nod.at>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, linux-mtd@lists.infradead.org, teng.wu@gigadevice.com
In-Reply-To: <axkT7g5riuHhA6PN@gigadevice>
References: <6377b02c698e42e9b1ffcb92d4d4b367@gmail.com>
 <axkT7g5riuHhA6PN@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:38:44 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBtdGQ6IHNwaS1ub3I6IGdk
NTVsYjAxZ2YgU1dQIGlnbm9yZXMgQ01QIGFuZCBvdmVyd3JpdGVzIFNSMgotIFtNZWRpdW1dIG10
ZDogc3BpLW5vcjogdW5tYW5hZ2VkIEJQNCBiaXQgYnJlYWtzIFNXUCBvbiBnZDU1bGIwMWdmCi0g
W0xvd10gbXRkOiBzcGktbm9yOiBnZDU1bGIwMWdmIGVudHJ5IHBsYWNlZCBvdXQgb2YgSkVERUMg
SUQgb3JkZXIKLS0KCmNvbW1pdCA3ZWJlNjhlNmEzYzVmNzJiZDQ0MzM0NjUyMjMxNmViMTRiZWZj
ZTNlCkF1dGhvcjogVGVuZyBXdSA8Z2lnYWRldmljZTIwMjVAZ21haWwuY29tPgoKbXRkOiBzcGkt
bm9yOiBnaWdhZGV2aWNlOiBBZGQgc3VwcG9ydCBmb3IgZ2Q1NWxiMDFnZgoKVGhpcyBjb21taXQg
YWRkcyBhIGZsYXNoX2luZm8gZW50cnkgZm9yIHRoZSBHaWdhRGV2aWNlIEdENTVMQjAxR0YgU1BJ
IE5PUgpmbGFzaCB0byBlbmFibGUgNC1iaXQgQlAgc29mdHdhcmUgd3JpdGUgcHJvdGVjdGlvbiB3
aGlsZSByZWx5aW5nIG9uIFNGRFAKZm9yIHRoZSByZW1haW5pbmcgZmxhc2ggcGFyYW1ldGVycy4K
Ckxpbms6IGh0dHBzOi8vZ2l0aHViLmNvbS9XVC04ODYvREFUQVNIRUVUCgo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Iv
Z2lnYWRldmljZS5jCj4gaW5kZXggOTYyNjk5NzcxM2QwMS4uMTYyMjFiNWE2MTk5ZCAxMDA2NDQK
PiAtLS0gYS9kcml2ZXJzL210ZC9zcGktbm9yL2dpZ2FkZXZpY2UuYwo+ICsrKyBiL2RyaXZlcnMv
bXRkL3NwaS1ub3IvZ2lnYWRldmljZS5jCj4gQEAgLTUwLDYgKzUwLDkgQEAgc3RhdGljIGNvbnN0
IHN0cnVjdCBmbGFzaF9pbmZvIGdpZ2FkZXZpY2Vfbm9yX3BhcnRzW10gPSB7Cj4gIAkJICovCj4g
IAkJLmlkID0gU05PUl9JRCgweGM4LCAweDYwLCAweDFhKSwgLyogZ2QyNWxiNTEybWYgKi8KPiAg
CQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwgU1BJX05PUl80QklUX0JQLAo+ICsJfSwgewo+
ICsJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg2MCwgMHgxYiksIC8qIGdkNTVsYjAxZ2YgKi8KPiAr
CQkuZmxhZ3MgPSBTUElfTk9SX0hBU19MT0NLIHwgU1BJX05PUl80QklUX0JQLAo+ICAJfSwgewo+
ICAJCS5pZCA9IFNOT1JfSUQoMHhjOCwgMHg0MCwgMHgxNiksCj4gIAkJLm5hbWUgPSAiZ2QyNXEz
MiIsCgpbU2V2ZXJpdHk6IEhpZ2hdCkNhbiBlbmFibGluZyBzb2Z0d2FyZSB3cml0ZSBwcm90ZWN0
aW9uIHdpdGhvdXQgcmVzdG9yaW5nIHJlYWRfc3IyIG9yCnNldHRpbmcgU1BJX05PUl9IQVNfQ01Q
IG92ZXJ3cml0ZSBub24tdm9sYXRpbGUgU1IyIGJpdHMgYW5kIGJyZWFrCkNNUC1iYXNlZCBsb2Nr
aW5nPwoKVGhlIGdkNTVsYjAxZ2YgU0ZEUCBlbmNvZGVzIEJGUFRfRFdPUkQxNV9RRVJfU1IyX0JJ
VDFfTk9fMUJfV1IsIHNvCnNwaV9ub3JfcGFyc2VfYmZwdCgpIGNsZWFycyBwYXJhbXMtPm9wY29k
ZXMucmVhZF9zcjIgYW5kIHdyaXRlX3NyMQp3aGlsZSBrZWVwaW5nIDItYnl0ZSB3cml0ZV9zcjFf
YW5kX3NyMiAoMHgwMSkuCgpCZWNhdXNlIHJlYWRfc3IyIGlzIDAsIHNwaV9ub3JfcmVhZF9zcjJf
Y2FyZWZ1bCgpIGZhYnJpY2F0ZXMgU1IyIGFzCjB4MDIgaW4gcXVhZCBtb2RlIG9yIDB4MDAgaW4g
MS1iaXQvMi1iaXQgbW9kZS4gIEV2ZXJ5IFNXUCB1cGRhdGUgdGhlbgp3cml0ZXMgdGhhdCBmYWJy
aWNhdGVkIGJ5dGUgdmlhIHNwaV9ub3Jfd3JpdGVfc3IxX2FuZF9zcjIoKSwgc2lsZW50bHkKb3Zl
cndyaXRpbmcgQ01QLCBTUlAxL1NSTCwgYW5kIG5vbi12b2xhdGlsZSBRRSBvbiBub24tcXVhZCBo
b3N0cy4KCldpdGhvdXQgU1BJX05PUl9IQVNfQ01QLCBsb2NraW5nIHdoaWxlIENNUD0xIGNsZWFy
cyBDTVAgYW5kIHVubG9ja3MKYWxyZWFkeS1wcm90ZWN0ZWQgcmVnaW9ucy4gIFdoZW4gQ01QPTEg
YW5kIEJQMy4uMD0wLCBzcGlfbm9yX3NyX3VubG9jaygpCmFuZCBzcGlfbm9yX3RyeV91bmxvY2tf
YWxsKCkgYWxzbyByZXBvcnQgdGhlIGZsYXNoIGFzIHVubG9ja2VkIGFuZApyZXR1cm4gMCBlYXJs
eSB3aXRob3V0IGNsZWFyaW5nIENNUC4KClJlc3RvcmluZyBwYXJhbXMtPm9wY29kZXMucmVhZF9z
cjIgaW4gYSBmaXh1cCAobGlrZQp3aW5ib25kX25vcl9sYXRlX2luaXQoKSkgYW5kIHNldHRpbmcg
U1BJX05PUl9IQVNfQ01QIHdvdWxkIHByZXNlcnZlIFNSMgphbmQgaGFuZGxlIENNUCBwcm9wZXJs
eS4KCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIGxlYXZpbmcgU1IxIGJpdCA2IChCUDQpIHVubWFu
YWdlZCBicmVhayBsb2NrLCB1bmxvY2ssIGFuZCBzdGF0dXMKcXVlcmllcyB3aGVuZXZlciBCUDQg
aXMgYWxyZWFkeSBzZXQgaW4gbm9uLXZvbGF0aWxlIFNSMT8KCldpdGggb25seSBTUElfTk9SX0hB
U19MT0NLIHwgU1BJX05PUl80QklUX0JQLCBicF9tYXNrIGNvdmVycyBiaXRzIDItNQphbmQgdGJf
bWFzayBpcyAwLiAgSWYgYSBib290bG9hZGVyIGxlYXZlcyBCUDQ9MSB3aXRoIEJQMy4uMD0wLApz
cGlfbm9yX2dldF9sb2NrZWRfcmFuZ2Vfc3IoKSBtYXNrcyBvdXQgYml0IDYgYW5kIHJlcG9ydHMg
MCBieXRlcwpsb2NrZWQsIHNvIHNwaV9ub3Jfc3JfdW5sb2NrKCkgcmV0dXJucyAwIGVhcmx5IHdp
dGhvdXQgd3JpdGluZyBTUjEuCgpXaGVuIFNSMSBpcyB3cml0dGVuLCBzcGlfbm9yX2J1aWxkX3Ny
KCkgcHJlc2VydmVzIGJpdCA2IGZyb20gb2xkX3NyWzBdCmJlY2F1c2UgbmVpdGhlciBtYXNrIGlu
Y2x1ZGVzIGl0LiAgVW5sb2NrcyB0aGVuIGxlYXZlIEJQNCBzdHVjayBhdCAxLAphbmQgbG9ja3Mg
d3JpdGUgYSBjb3JydXB0ZWQgNS1iaXQgQlAgdmFsdWUgd2l0aCBCUDQ9MSB0aGF0IGxvY2tzIHRo
ZQp3cm9uZyByZWdpb24gd2hpbGUgbGVhdmluZyB0aGUgcmVxdWVzdGVkIHJlZ2lvbiB1bnByb3Rl
Y3RlZC4KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhpcyAweGM4IDB4NjAgMHgxYiBlbnRyeSBi
ZSBwbGFjZWQgYWZ0ZXIgMHhjOCAweDYwIDB4MTgKKGdkMjVscTEyOGQpIHRvIHByZXNlcnZlIHRo
ZSBhc2NlbmRpbmcgSkVERUMgSUQgb3JkZXIgb2YKZ2lnYWRldmljZV9ub3JfcGFydHNbXSBlc3Rh
Ymxpc2hlZCBpbiAxZDhlNjRmNDBiMjQgKCJtdGQ6IHNwaS1ub3I6CmdpZ2FkZXZpY2U6IHNvcnQg
Zmxhc2hfaW5mbyBkYXRhYmFzZSIpPwoKSW5zZXJ0aW5nIGl0IGJldHdlZW4gMHhjOCAweDQwIDB4
MTUgYW5kIDB4YzggMHg0MCAweDE2IGFsc28gbGVhdmVzIGl0CnVuZGVyIHRoZSBjb21tZW50IHJl
ZmVycmluZyB0byAidGhlIDMuM1YgcGFydHMgYWJvdmUiLCBldmVuIHRob3VnaCB0aGUKMy4zViBl
bnRyaWVzIGFyZSBiZWxvdyBpdCBpbiB0aGUgdGFibGUuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcg
wrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzYzNzdiMDJjNjk4ZTQyZTliMWZmY2I5
MmQ0ZDRiMzY3QGdtYWlsLmNvbT9wYXJ0PTcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxp
c3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQv
Cg==
