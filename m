Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C41606A31A
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 12:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xbEyTj6O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eI4ZWsHz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JOd8bQ5svnWEVFyaXSCQgrLS2IVND2Fo+14OvozJALQ=; b=xbEyTj6OyoYr309vFMob9Ql51T
	XiDHmT7ltSZBRmNLm8PtnhQpZm4pg0STIXrsQDUP/ZOOMaCHw+8IN56TOx0b4LNxcbKrvXQvQHGYJ
	kCd74RnL6ivRYmmN2/C+7Ul8OsXf6FafZxuToMB7AfGw0ZDLqqc41Pu576qPFhRiHXz96CYkZ7278
	9Rkj6d2FBtwnMCU3Q4e3lqY5zaiU/PehrM6tv0mUz4OAFwViVUufjfIUY8OIqnI9elPggF6lqDh5L
	Kp26fraSr+SBY9hNH4O8zO/bQhWdlqP1mRKLgbObuQiT3AkanctKxg+wlEU9HAYa49N1I7bs08rMb
	8XJH1oQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzYU-00000000eyO-3PXz;
	Fri, 11 Dec 2026 12:16:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzYT-00000000ey4-1Vtb
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 12:16:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C0F0B45352;
	Fri, 11 Dec 2026 12:16:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B11B1F0092B;
	Fri, 11 Dec 2026 12:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991412;
	bh=ogQjjIb5XYwBWvi40E4kTvGt/QOH4KjGbKI/7vscRhA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eI4ZWsHzW5YJZavqS7qs9TK8oXcT8Y0GAmCa3iXIyLJzY3GRKJNnHPQ2Frngp7t6Y
	 M5nS1LnnFshGTPzOMRSzKFs187rRrfBmtgX63KU2CQiotUmk7hPtEmoQu4yK7hErbI
	 kkd7CCUp1yHdcEvAdUXYXM1PNADSfe9cHd4TthXMBMllaUBIRLWunlMMeii8SBCOU4
	 U8XL2UmDjkDBFyv3//AnPS/dD3sWyOmIXJGt+qBC3XNbfr2/c1WZ0oBL5xaP8M4tZh
	 h1kcxnbdmj0AS2UJbK2pX0bCIQqEsRjakltWSmTWIHQumwOay9jqz6enBnSWCD2ZyA
	 n0nQuDyzTB0Eg==
Message-ID: <sashiko-outbox-263357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/13] mtd: spi-nor: winbond: Add support for W25H64RV-Q
To: "Miquel Raynal" <miquel.raynal@bootlin.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Michael
 Walle" <mwalle@kernel.org>, "Takahiro Kuwano" <takahiro.kuwano@infineon.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Steam Lin" <STLin2@winbond.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20261211-winbond-upstreaming-spi-nor-w25h-v1-2-73aedf953359@bootlin.com>
References: <20261211-winbond-upstreaming-spi-nor-w25h-v1-0-73aedf953359@bootlin.com>
 <20261211-winbond-upstreaming-spi-nor-w25h-v1-2-73aedf953359@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:16:51 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIG10ZDogc3BpLW5vcjogd2lu
Ym9uZDogU3BhbnNpb24gczI1ZmwwNjRrIHNoYWRvd3MgVzI1SDY0UlYtUQogIEpFREVDIElECi0t
Cgpjb21taXQgYjIzZDNhNzVhN2RkYzEzYWI0Yjg4YTA4ZWU5OWFkNGQ3ZjdlYmJmZQpBdXRob3I6
IE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+CgptdGQ6IHNwaS1ub3I6
IHdpbmJvbmQ6IEFkZCBzdXBwb3J0IGZvciBXMjVINjRSVi1RCgpUaGlzIGNvbW1pdCBkb2N1bWVu
dHMgVzI1SDY0UlYtUSBuZXh0IHRvIHRoZSBleGlzdGluZyBXMjVRNjRKVi1RL04gYW5kClcyNVE2
NFJWLVEvTiBlbnRyeSBpbiB3aW5ib25kX25vcl9wYXJ0c1tdIHVuZGVyIEpFREVDIElEIDB4ZWYg
MHg0MCAweDE3LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvc3BpLW5vci93aW5ib25kLmMg
Yi9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYwo+IGluZGV4IGRmMWQ0YzdhOTVmNmMuLjE5
MTBjOGZhZjQzYTUgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9tdGQvc3BpLW5vci93aW5ib25kLmMK
PiArKysgYi9kcml2ZXJzL210ZC9zcGktbm9yL3dpbmJvbmQuYwo+IEBAIC0zMzMsNyArMzMzLDcg
QEAgc3RhdGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZvIHdpbmJvbmRfbm9yX3BhcnRzW10gPSB7
Cj4gIAkJLm5vX3NmZHBfZmxhZ3MgPSBTRUNUXzRLLAo+ICAJCS5mbGFncyA9IFNQSV9OT1JfUVVB
RF9QUCB8IFNQSV9OT1JfSEFTX0xPQ0sgfCBTUElfTk9SX0hBU19UQiB8IFNQSV9OT1JfSEFTX0NN
UCwKPiAgCX0sIHsKPiAtCQkvKiBXMjVRNjRKVi1RL04sIFcyNVE2NFJWLVEvTiAqLwo+ICsJCS8q
IFcyNVE2NEpWLVEvTiwgVzI1UTY0UlYtUS9OLCBXMjVINjRSVi1RICovCj4gIAkJLmlkID0gU05P
Ul9JRCgweGVmLCAweDQwLCAweDE3KSwKPiAgCQkubmFtZSA9ICJ3MjVxNjQiLAo+ICAJCS5zaXpl
ID0gU1pfOE0sCgpbU2V2ZXJpdHk6IEhpZ2hdCkNhbiB0aGlzIFcyNUg2NFJWLVEgZW50cnkgZXZl
ciBiZSByZWFjaGVkIGR1cmluZyBwcm9iaW5nPwoKSW4gZHJpdmVycy9tdGQvc3BpLW5vci9jb3Jl
LmMsIHNwaV9ub3JfbWF0Y2hfaWQoKSBzY2FucyBtYW51ZmFjdHVyZXJzW10gaW4Kb3JkZXIsIHdo
ZXJlIHNwaV9ub3Jfc3BhbnNpb24gcHJlY2VkZXMgc3BpX25vcl93aW5ib25kLiAgQmVjYXVzZQpz
cGFuc2lvbl9ub3JfcGFydHNbXSBkZWZpbmVzIHMyNWZsMDY0ayB3aXRoIEpFREVDIElEIDB4ZWYg
MHg0MCAweDE3LCBldmVyeQpwcm9iZSBiaW5kcyBXMjVINjRSVi1RIHRvIHMyNWZsMDY0ayBhbmQg
c2V0cyBub3ItPm1hbnVmYWN0dXJlciB0byBTcGFuc2lvbi4KCkV2ZW4gaWYgYSBib2FyZCByZXF1
ZXN0cyB3MjVxNjQgYnkgbmFtZSwgc3BpX25vcl9nZXRfZmxhc2hfaW5mbygpIHN0aWxsCnJ1bnMg
c3BpX25vcl9kZXRlY3QoKSBhbmQgb3ZlcndyaXRlcyBpbmZvIHdpdGggdGhlIFNwYW5zaW9uIG1h
dGNoLgoKQmVjYXVzZSBub3ItPm1hbnVmYWN0dXJlciBpcyBzcGlfbm9yX3NwYW5zaW9uLCB3aW5i
b25kX2ZpeHVwc1tdIG5ldmVyIHJ1bnMKYW5kIHdpbmJvbmRfbm9yX2VjY19jb25maWd1cmF0aW9u
X2ZpeHVwcyBpcyBza2lwcGVkLiAgVGhhdCBsZWF2ZXMgd3JpdGVzaXplCmF0IDEsIFNOT1JfRl9F
Q0MgdW5zZXQsIGFuZCBNVERfQklUX1dSSVRFQUJMRSBlbmFibGVkIGluCnNwaV9ub3Jfc2V0X210
ZF9pbmZvKCksIGFsbG93aW5nIHVuYWxpZ25lZCB3cml0ZXMgdG8gZGlzYWJsZSBvbi1jaGlwIEVD
Qy4KClNvZnR3YXJlIGxvY2tpbmcgYW5kIHF1YWQgcGFnZSBwcm9ncmFtIGFyZSBhbHNvIGxvc3Qg
YmVjYXVzZSBzMjVmbDA2NGsgaGFzCm5vIGZsYWdzIHNldCwgYW5kIHdpbmJvbmRfbm9yX2xhdGVf
aW5pdCgpIGFuZCB3aW5ib25kX25vcl9wYXJ0bmFtZV9maXh1cHMKYXJlIGJ5cGFzc2VkLgoKLS0g
ClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2
MTIxMS13aW5ib25kLXVwc3RyZWFtaW5nLXNwaS1ub3ItdzI1aC12MS0wLTczYWVkZjk1MzM1OUBi
b290bGluLmNvbT9wYXJ0PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
