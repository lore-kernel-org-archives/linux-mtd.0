Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0D0606A31D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 12:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1RGoHh+F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyrWpW7Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uvpdoN0h7TFbs9fT+r2m/k/yNuKojCBweqtCgZ1hRJE=; b=1RGoHh+FC2NR+6kzEoJzoeUb2I
	9CfI+wDhiu8z6+WlqUNruIGyT5+7XAH3ZCILFP0QHpAhVdwKDbGCXCGtt7+Q70fP9Qxh753Tg39+O
	MNVK8glXs2raZqPE9gsSKnHNNm/xcBXrS0DksTBA9niKpOwgKSeV+OSlvUkz5iwH0mosbM7k2mrbx
	EPJpTKZSZpeQfpf7a4QeH8PlenEGokogfcrDReK28EwqI3gTTpKN6d8slSc9iuH5SarOmaWFng5D5
	rh6nxp1KR24h5L6GvAeceZC2R7RskyHrPG53keWAVYkls1NAVMUuOlmfDosUOkEzfgErE3bwbMmX8
	nUWevITQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoXc-0000000Dn0H-09OP;
	Wed, 16 Dec 2026 12:55:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoXb-0000000Dn0B-0H78
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 12:55:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46D0E627B0;
	Wed, 16 Dec 2026 12:55:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425730;
	b=iId1tcMdo2aCMAsESIEtqinmTl8YAypfsH/gLyxHgLK3bGHouKVt0Fh8uzRR4z/7bet7
	 lbA/38zfi9+g/PQQieVM74yWwSDCdI+Ol3TLJiSiiYMUVwD0RX2Er96fWltl3+QswymR6
	 /WG64oTRi9+bGVILZQ22J1Q3tjwCBmkarerWNLfD7mokj7ay9ksqgzhhf6iq+1yWnijHz
	 rcU3N9Ws/JMPYLmKIrXsdemQPx92rZqnynvBG8tB/aIwY6Q3jeqkF13gLuNHgEg9L0/FA
	 P+Z/1cfguaIDmDWcLTgebzNBoXz6UMzlPvmLD3Lmqb/UzDdzVp2TjQpkUJGMnDn0Pww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425730;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7sNx5ix0dHYw7qDREoHW/kz6fKUM840ZqyhNbUZG3O0=;
	b=gfFXDPk5FtXmR7dJ9HQuIHeUUabnKDQ4ECNmJQIpsBwcGCYxn+sNMHikaalKNDJS01RW
	 OuVPfxoCUXR++3cxdsmVfAwqGsxkzx2dc7+ssm7mtPrpMyV/JHxqEpaX4hsvg7AX2MH5o
	 2ZliskbGjOhEoZaqTh6CeuNi+T0zk3RBuVDaYQoIUIvv4CGxTn9TPvgj/xBqQ/cWaKlHm
	 eRERSJBi0+u45gMeBFNb+U0b6cnzNgkdtyv+hd/g4GcBRlUcKDyvQGoeL5ZhAd/sK2h2d
	 pSDvGazOzBBpzcfpmN7PbTPqzIf7MU0EkB5n8w6hR0Ngcll/hyXg5pTQ9xrbRUp5FHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D7E51F00936;
	Wed, 16 Dec 2026 12:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425729;
	bh=7sNx5ix0dHYw7qDREoHW/kz6fKUM840ZqyhNbUZG3O0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OyrWpW7QMcNeNCS6M4Jp4B8RUfAS1pRUyrpS5TH/Vtw8SJwEaVH6zy0p4g0jAMe54
	 Fh46DZnWJc3kjrX00pxrc4DyIUL8AuJrStw2X4df+a4PhomoATihLz5eztIhBqHr9Z
	 j/0FuQl5QPNVLtgMhnsuP1OxXWW/xy9ohQrZVQ/P2A4V1oQltdln6fkFe9o6k9HAAF
	 YsrGU3UiHyXnc3Bxt9SX1Wvuidlq/n0YhHyev/f4V4pCbonDCh4h+h1UFRXYlnhbZq
	 nXtJQ16wIUtxK6N9FpfYxuq4cncYEz8Xvm1TlsgwF0uo3iNHPki/hWqsx0+WI2kbJK
	 HU6FbdTr8jfLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7C88546BB;
	Wed, 16 Dec 2026 12:55:28 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 15:55:28 +0300
Subject: [PATCH v2] mtd: core: pin the owner before calling ->_get_device()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-mtd-callbacks-v2-1-da50887a2929@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2ho6xPpY+R+GRTudwigP0yLRE
 P5dwLXLk5x77gSJo3CCSzZB5FGS9N0CuMuAattVrMQvDJij0ahRtYNXZJvGWXokVYTA7oxWO/K
 wbJ6Rg7y33q38cXq5O9OwRlajljT08bMdjnr1/rVHrXJlDJqTPxyL4OlatVaaPfUtlPM8fwG+Y
 nu/vAAAAA==
X-Change-ID: 20261212-mtd-callbacks-3ffeb92a1bcd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Alexander Usyskin <alexander.usyskin@intel.com>, 
 James Hilliard <james.hilliard1@gmail.com>, linux-mtd@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425727; l=2424;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Hg7a8FrNrTuipYiUbenRN3QaSAlyeQoaVCE85W4vV28=;
 b=ko+3bPL1/FJdYPPVnzbYUY3PdKnyaptFRVXdfGhJYYkPDNeiwnzJx2hnwSjg0f355czVbD631
 bDg68gmyi6pBIM1ZkL49YDgXwtFm4b9faSQGX0RNOiVNX7nN9kgJ1iI
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogRmlsIER1bnNreSA8ZmlsaXBwLmR1bnNreUBnbWFpbC5jb20+CgpfX2dldF9tdGRfZGV2
aWNlKCkgY2FsbHMgdGhlIGRyaXZlcidzIC0+X2dldF9kZXZpY2UoKSBiZWZvcmUgdGFraW5nCmEg
cmVmZXJlbmNlIHRvIHRoZSBvd25lciBtb2R1bGUuIElmIHRyeV9tb2R1bGVfZ2V0KCkgdGhlbiBm
YWlscywKaXQgYWxzbyBjYWxscyAtPl9wdXRfZGV2aWNlKCkgd2l0aG91dCBhIG1vZHVsZSByZWZl
cmVuY2UuCgpQaW4gdGhlIG93bmVyIGJlZm9yZSBlbnRlcmluZyB0aGUgZHJpdmVyLiBJZiB0aGUg
Y2FsbGJhY2sgZmFpbHMsCmRyb3AgdGhlIHJlZmVyZW5jZSBhbmQgcmV0dXJuIHRoZSBkcml2ZXIn
cyBlcnJvci4gT24gc3VjY2VzcywKX19wdXRfbXRkX2RldmljZSgpIGFscmVhZHkgZHJvcHMgdGhl
IHJlZmVyZW5jZSBhZnRlciAtPl9wdXRfZGV2aWNlKCkuCgpGaXhlczogNzljNGE1NjI1MDIxICgi
bXRkOiBjYWxsIGV4dGVybmFsIF9nZXQgYW5kIF9wdXQgaW4gcmlnaHQgb3JkZXIiKQpMaW5rOiBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvc2FzaGlrby1vdXRib3gtMjU4NTU2QGtlcm5lbC5v
cmcvCgpTaWduZWQtb2ZmLWJ5OiBGaWwgRHVuc2t5IDxmaWxpcHAuZHVuc2t5QGdtYWlsLmNvbT4K
LS0tClRoaXMgaXMgYmFzZWQgb24gbXRkL25leHQuIENvbW1pdCBlYmUwYzQyZGMxNWEgKCJtdGQ6
IGNvcmU6IGRyb3AKdGhlIG1vZHVsZSByZWZlcmVuY2UgYWZ0ZXIgLT5fcHV0X2RldmljZSgpIikg
YWxyZWFkeSBoYW5kbGVzIHRoZQpwdXQgcGF0aC4KCkkgYnVpbHQgbXRkY29yZS5vIGZvciBBUk0g
YW5kIGNoZWNrZWQgY2FsbGJhY2sgb3JkZXJpbmcsIGVycm9yCnJldHVybnMgYW5kIHJlZmVyZW5j
ZSBjb3VudHMgd2l0aCBhIGhvc3QgdGVzdCB1c2luZyB0aGUgdHdvIGNvcmUKZnVuY3Rpb25zIGFu
ZCBzdHViYmVkIGNhbGxiYWNrcy4gT3BlbkFJIENvZGV4IGhlbHBlZCByZXZpZXcgdGhlCm9yZGVy
aW5nLCBwcmVwYXJlIHRoZSBwYXRjaCBhbmQgcnVuIHRoZSBjaGVja3MuCi0tLQpDaGFuZ2VzIGlu
IHYyOgotIERyb3AgdGhlIFJGQyBwcmVmaXggYW5kIGFkZCB0aGUgRml4ZXMgdGFnIGFzIHJlcXVl
c3RlZCBieSBNaXF1w6hsLgotIEtlZXAgb25seSB0aGUgZ2V0IHBhdGggY2hhbmdlIGZyb20gcGF0
Y2ggMS4KLSBEcm9wIHBhdGNoIDIuIEEgZmFpbGVkIHBhcnRpdGlvbiBsb29rdXAgYWxvbmUgZG9l
cyBub3QgZXN0YWJsaXNoCiAgdGhhdCBpdCBpcyBzYWZlIHRvIGNvbnRpbnVlIHJlbW92aW5nIHRo
ZSBtYXN0ZXIuCi0gTGluayB0byB2MTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYx
MjEyLW10ZC1jYWxsYmFja3MtdjEtMC02NjI2OGQ1NzNmZGNAZ21haWwuY29tLwotLS0KIGRyaXZl
cnMvbXRkL210ZGNvcmUuYyB8IDE0ICsrKysrKystLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNyBp
bnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL210
ZGNvcmUuYyBiL2RyaXZlcnMvbXRkL210ZGNvcmUuYwppbmRleCAwNmZiM2YxMDkxNmMuLjRmMmI4
YzgxYjJmYiAxMDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvbXRkY29yZS5jCisrKyBiL2RyaXZlcnMv
bXRkL210ZGNvcmUuYwpAQCAtMTM0MSwxOSArMTM0MSwxOSBAQCBFWFBPUlRfU1lNQk9MX0dQTChn
ZXRfbXRkX2RldmljZSk7CiBpbnQgX19nZXRfbXRkX2RldmljZShzdHJ1Y3QgbXRkX2luZm8gKm10
ZCkKIHsKIAlzdHJ1Y3QgbXRkX2luZm8gKm1hc3RlciA9IG10ZF9nZXRfbWFzdGVyKG10ZCk7CisJ
c3RydWN0IG1vZHVsZSAqb3duZXIgPSBtYXN0ZXItPm93bmVyOwogCWJvb2wgbWFzdGVyX3JlZiA9
IG10ZCA9PSBtYXN0ZXIgfHwgSVNfRU5BQkxFRChDT05GSUdfTVREX1BBUlRJVElPTkVEX01BU1RF
Uik7CiAJaW50IGVycjsKIAorCWlmICghdHJ5X21vZHVsZV9nZXQob3duZXIpKQorCQlyZXR1cm4g
LUVOT0RFVjsKKwogCWlmIChtYXN0ZXItPl9nZXRfZGV2aWNlKSB7CiAJCWVyciA9IG1hc3Rlci0+
X2dldF9kZXZpY2UobWFzdGVyKTsKLQkJaWYgKGVycikKKwkJaWYgKGVycikgeworCQkJbW9kdWxl
X3B1dChvd25lcik7CiAJCQlyZXR1cm4gZXJyOwotCX0KLQotCWlmICghdHJ5X21vZHVsZV9nZXQo
bWFzdGVyLT5vd25lcikpIHsKLQkJaWYgKG1hc3Rlci0+X3B1dF9kZXZpY2UpCi0JCQltYXN0ZXIt
Pl9wdXRfZGV2aWNlKG1hc3Rlcik7Ci0JCXJldHVybiAtRU5PREVWOworCQl9CiAJfQogCiAJd2hp
bGUgKG10ZCkgewoKLS0tCmJhc2UtY29tbWl0OiA5MjFhZTdiNzg0ZWQzZmZjMjk2MGM2ZDg0YzZm
MDZlODhmMDY4NzgwCmNoYW5nZS1pZDogMjAyNjEyMTItbXRkLWNhbGxiYWNrcy0zZmZlYjkyYTFi
Y2QKCkJlc3QgcmVnYXJkcywKLS0gIApGaWwgRHVuc2t5IDxmaWxpcHAuZHVuc2t5QGdtYWlsLmNv
bT4KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
