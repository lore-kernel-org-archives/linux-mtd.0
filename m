Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2868A606A320
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 15:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h/9HmRFM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/D8+KIM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PRZMs62v9VXrWITLPJYrsb/l/Yus5nqksOVfDSXo1R0=; b=h/9HmRFMHzEyj1ZNuQe1pkkbZw
	OX7wRcGKCdxfwp9zy0F4uBqJkMJhVSCGVWeP3PFvYwnbtsgYAjw5hHAVjWy9ERLVOCwmxpEa+Rvuq
	FCkun5zQKXcqp7YzfqMEX8AzwyJQhFKQA3m6a01ugv3fwzgnviQSrbG5F60m6q6iBDseV4WauS+VV
	ymrTdOA1VcuqT6wOWjVrXYokoaca4rMI6it3Y5LswpyHpUgGtXYYOOEumpxtNI7WQH1H0N9DR35RU
	5/CewZSV0/+Nn51VUnXoReQz9Wa56vTEcvnYgR4CleLD/8UXUKnXpXyzK7zViaRflIIE/qaULRaG5
	PL/QxxWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqtC-0000000EB7n-25go;
	Wed, 16 Dec 2026 15:25:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqtA-0000000EB7Z-2ZHP
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 15:25:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B95A7628EE;
	Wed, 16 Dec 2026 15:25:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797434755;
	b=DDyxCMMCcbGVRPvq8bHY1XYhxw8tb8PfR15hr5ebzupRg7VgsjOtJJ7tn75XJgVLjBY9
	 CmFqYXqJGadTKxEZBwUVEQAbf7uE4KT+xFc7x+1Kfdkni0oi4oSXDocSh2GM5984XJz4S
	 kQJ5XDkB4EWM6XPsRtSPpP2kGPwA92+qVXokfYa7aj4Nsia/gqza99XxnyPEoIQCjzqte
	 be068Ip+nc79sGYZiUrnBYLyyJRQBvVnqWoNGcz2KLMr8kf3/EqOze8wiHLSAuj9cSMKl
	 vCpZj0bynaxxPS3WA80esWgr1npl5h5h647OQhaGU3iEKhrleb7b1d9LkoZTSTROAUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z8oYpbmD4njJpEv5Et2mnf2Mu30nODN/yikAlg+3Qc4=;
	b=Lb675cWAdW4+0oqf3hDT0NEUZMB0uz/lWxmdSviJ7Av576JlFAb1GiTK+eSbB9/NLGq9
	 +FPABKIjJBIFxm6Y1h0ENUup7fu+HOqGQA40/kKq/pd4/W68od+0U3HonfeRJlpcrKtbF
	 S4TL0W1Ra0w+aYQ4kw5lAp27dCxrr6+4JnjMzgQVDBHfqbOQiXMNlt2mN9SqjkVjdNzBh
	 ny8uBVG5aBYzczmSEAFeZwaBt6trN7YW0kmbbQN1weEHsMPP7hfih8zGjpQhz3fYjMrGv
	 v3eLLpiruVyn7pB0S1rTRw1QMsFXSP8I3NdbhXRIveRmoyXT1V3q6oloqEjKyKKFgBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAF3A1F01562;
	Wed, 16 Dec 2026 15:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434755;
	bh=z8oYpbmD4njJpEv5Et2mnf2Mu30nODN/yikAlg+3Qc4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a/D8+KIMSkMXs2wKglqDsOcHLn+z84iXsPUZaj70jQN+CsiAMAsYLb8mcxrQUchig
	 mk2eVzwTWYZ8SD6CCyzm6WMXCINNDn+iN+p3kFbPBc13Y6dbcJj39KtqbrE52OSK0r
	 rJf9Q6kkaKX7JJ10vSwkI2BWds/A92YPNeQyTDR75BubiBZlCxl07MBs1sIO0wq5Zb
	 LwYzMIY6guR8W8MaNJgB0625+YJzWNDoGzhC16puOMiVO0iwfc/ikOo+oAgCd4uJCn
	 Xei3Pp4JNao95HX9ehVvbcmdIu9ZAyrjG4muqDKlpBqOMwtPEiF1M3rm5koaEiMixi
	 FqgxyhURTNkcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B37554795;
	Wed, 16 Dec 2026 15:25:54 +0000 (UTC)
From: Alan Yeh via B4 Relay <devnull+me.haeimalan.com@kernel.org>
Date: Wed, 16 Dec 2026 23:25:52 +0800
Subject: [PATCH v2] mtd: spinand: foresee: add support for F35UQA512M
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-f35uqa512m-v2-1-66eb4f44d35a@haeimalan.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22NQQ6CQAxFr0K6dgytGYmuvIdhUUqRGgGdAaIh3
 F3ArcuXvP/+BFGDaYRzMkHQ0aJ17QK0S0Bqbm/qrFwYKKUjEnpXHfzwYo/UuIIoFaYsxSqDZfA
 MWtl7i13zH8ehuKv0a2E1aot9Fz7b24ir9zc8okPnS8kYRU6C/lKzWsMPbvfSNZDP8/wFe2DQY
 roAAAA=
X-Change-ID: 20261215-f35uqa512m-b220ca2701f7
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alan Yeh <me@haeimalan.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2069; i=me@haeimalan.com;
 s=default; h=from:subject:message-id;
 bh=0Z0OdDtaWh6kBmUColYF396MrEI31hVW5v/61v6dw4Q=;
 b=owGbwMvMwCX2VAkCGE+rJTFkK61tNJ13O3prGNu3WukM3bBj3tazXX8suTG/8HPPcYFO+ZmCp
 zomsjCIcTFYiimyeEm+CL78/+d+Ts+pr2HmsDKBDJEWaWAAAhYGvtzEvFIjHSM9U21DPUMjHQMd
 YwYuTgGYar1Whn/6TBqc6Qet7a4m/GCKrX9T/ejmPSntJ0nqJva8Sx3/9Oow/A8Me/W0gn96gVT
 hm/sbeU/E3k6xm1513fxBQYzuUZX5fXwA
X-Developer-Key: i=me@haeimalan.com; a=openpgp;
 fpr=4A19E853D3FFF9BF094995EBE522222222222222
X-Endpoint-Received: by B4 Relay for me@haeimalan.com/default with
 auth_id=1883
X-Original-From: Alan Yeh <me@haeimalan.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: me@haeimalan.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogQWxhbiBZZWggPG1lQGhhZWltYWxhbi5jb20+CgpBZGQgdGhlIEZPUkVTRUUgRjM1VVFB
NTEyTSwgYSA1MTIgTWJpdCAxLjggViBTUEkgTkFORCB1c2VkIGluIHRoZSBYaWFvbWkKQVgzMDAw
RSByb3V0ZXIuIEl0IGlzIGEgc21hbGxlciBGMzVTUUEwMDFHOiAyMDQ4ICsgNjQgYnl0ZSBwYWdl
cywgNjQKcGFnZXMgcGVyIGJsb2NrLCA1MTIgYmxvY2tzIG9mIHdoaWNoIGF0IG1vc3QgMTAgYXJl
IGJhZCwgYW5kIDEtYml0Cm9uLWRpZSBFQ0MgcGVyIHNlY3RvciB3aXRoIHRoZSBzYW1lIHN0YXR1
cyBiaXRzIGFuZCBzcGFyZSBsYXlvdXQuIEl0CnN1cHBvcnRzIHRoZSBzYW1lIHgxLCB4MiBhbmQg
eDQgY2FjaGUgcmVhZCBhbmQgcHJvZ3JhbSBsb2FkIGNvbW1hbmRzLgoKVGhlIGVudHJ5IGFuZCB0
aGlzIGRlc2NyaXB0aW9uIHdlcmUgZHJhZnRlZCB3aXRoIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQK
KENsYXVkZSkuIFRoZSB2YWx1ZXMgd2VyZSBjaGVja2VkIGFnYWluc3QgdGhlIGRhdGFzaGVldCwg
YW5kIHRoZSBJRAphZ2FpbnN0IHRoZSBjaGlwIG9uIHRoZSBib2FyZC4KCkxpbms6IGh0dHBzOi8v
d3d3Lmxjc2MuY29tL2RhdGFzaGVldC9DNTEyNjgyNS5wZGYKU2lnbmVkLW9mZi1ieTogQWxhbiBZ
ZWggPG1lQGhhZWltYWxhbi5jb20+Ci0tLQpDaGFuZ2VzIGluIHYyOgotIFVzZSBteSByZWFsIG5h
bWUgZm9yIGF1dGhvcnNoaXAgYW5kIFNpZ25lZC1vZmYtYnksIGFzIHJlcXVlc3RlZCBieQogIE1p
cXXDqGwuIE5vIGNvZGUgY2hhbmdlcy4KLSBMaW5rIHRvIHYxOiBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9yLzIwMjYxMjE1LWYzNXVxYTUxMm0tdjEtMS01ZGM3YTFjYzljMTVAaGFlaW1hbGFuLmNv
bQotLS0KIGRyaXZlcnMvbXRkL25hbmQvc3BpL2ZvcmVzZWUuYyB8IDEwICsrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQv
bmFuZC9zcGkvZm9yZXNlZS5jIGIvZHJpdmVycy9tdGQvbmFuZC9zcGkvZm9yZXNlZS5jCmluZGV4
IGMxMjU5MTM5NS4uYTM0MmYyZDM3IDEwMDY0NAotLS0gYS9kcml2ZXJzL210ZC9uYW5kL3NwaS9m
b3Jlc2VlLmMKKysrIGIvZHJpdmVycy9tdGQvbmFuZC9zcGkvZm9yZXNlZS5jCkBAIC0xMjMsNiAr
MTIzLDE2IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgc3BpbmFuZF9pbmZvIGZvcmVzZWVfc3BpbmFu
ZF90YWJsZVtdID0gewogCQkgICAgIFNQSU5BTkRfSEFTX1FFX0JJVCwKIAkJICAgICBTUElOQU5E
X0VDQ0lORk8oJmYzNXNxYTAwMmdfb29ibGF5b3V0LAogCQkJCSAgICAgZjM1c3FhMDAyZ19lY2Nf
Z2V0X3N0YXR1cykpLAorCVNQSU5BTkRfSU5GTygiRjM1VVFBNTEyTSIsCisJCSAgICAgU1BJTkFO
RF9JRChTUElOQU5EX1JFQURJRF9NRVRIT0RfT1BDT0RFX0RVTU1ZLCAweDYwLCAweDYwKSwKKwkJ
ICAgICBOQU5EX01FTU9SRygxLCAyMDQ4LCA2NCwgNjQsIDUxMiwgMTAsIDEsIDEsIDEpLAorCQkg
ICAgIE5BTkRfRUNDUkVRKDEsIDUxMiksCisJCSAgICAgU1BJTkFORF9JTkZPX09QX1ZBUklBTlRT
KCZyZWFkX2NhY2hlX3ZhcmlhbnRzLAorCQkJCQkgICAgICAmd3JpdGVfY2FjaGVfdmFyaWFudHMs
CisJCQkJCSAgICAgICZ1cGRhdGVfY2FjaGVfdmFyaWFudHMpLAorCQkgICAgIFNQSU5BTkRfSEFT
X1FFX0JJVCwKKwkJICAgICBTUElOQU5EX0VDQ0lORk8oJmYzNXNxYTAwMmdfb29ibGF5b3V0LAor
CQkJCSAgICAgZjM1c3FhMDAyZ19lY2NfZ2V0X3N0YXR1cykpLAogCVNQSU5BTkRfSU5GTygiRjM1
U1FCMDAyRyIsCiAJCSAgICAgU1BJTkFORF9JRChTUElOQU5EX1JFQURJRF9NRVRIT0RfT1BDT0RF
X0RVTU1ZLCAweDUyLCAweDUyKSwKIAkJICAgICBOQU5EX01FTU9SRygxLCAyMDQ4LCAxMjgsIDY0
LCAyMDQ4LCA0MCwgMSwgMSwgMSksCgotLS0KYmFzZS1jb21taXQ6IDkxZDY3ZTljYjkwN2M4NWFk
MTllMjNiYmI1NjU3ZjQ2NzgzM2M1MzIKY2hhbmdlLWlkOiAyMDI2MTIxNS1mMzV1cWE1MTJtLWIy
MjBjYTI3MDFmNwoKQmVzdCByZWdhcmRzLAotLSAgCkFsYW4gWWVoIDxtZUBoYWVpbWFsYW4uY29t
PgoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
