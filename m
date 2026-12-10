Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37CD606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 21:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HmK5ATLH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjWEpdSi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XPUV7TXD9ihRKxKIhL27a3KgwV+BCo4LvhAwKB44cdk=; b=HmK5ATLHBKncn1qpZuvsU4w9Fe
	H3EgLGyz6loB74QLbgPDymZuGQgktX4sSnJ5om14V2YAyhFk+o6/W/sv8wbd0tjTMHHB3IPdv9cJG
	k4+3iKtQQKGGOT24zjWEecMaITzNjch7cvh2cxF+Zr2o3bZsi0l26ocdNlxH8n1NgMpmrTJP9BTL9
	9lpQU5Rafni+au7MVoHdfnNCzAsMKNNY7ODxp69BKRRIZWZVdQ/QyYMXGjaZbJfZeSSBgn00nr0oR
	QyFdseu9L2lhY8ap5tAfNgsOzpobCwyKkx3muhfBfGOAcHfK8IwLhpdDbRRV7rUZEDkEme6/P8WoI
	30Fk+rcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbleD-0000000GgiA-0edZ;
	Thu, 10 Dec 2026 21:25:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbleB-0000000Gghz-49zZ
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 21:25:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1854A6159A;
	Thu, 10 Dec 2026 21:25:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E451F00936;
	Thu, 10 Dec 2026 21:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937950;
	bh=yS4J2Z/jYvIaObaeoIzUH8vzWl6EcoCWhOvvaZIxVXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EjWEpdSiv+5zRH+Tw0F+o4IGlRAPLPPRASuVx/3Z874o9hwhCTx26a77mbAP6pXHN
	 pAiJRuJmHY35ahkICLmf5Dc3VMrOrb3t+0yhS+mv46NiQU8KRErQaKAIFMlkQwGlgb
	 xR2i6C8yPd4VaHZyJ5yAI5oBbSDhsDw9BrsD86c834DHpFR7pSrSfzcLL3lunRqyYw
	 TSWWScYoE9JOMHjusgdoVjeQn1V2R3wzVSfrpm6ObBGo4kyB+BJwrLBHWSw0bW3Y/W
	 QwnEk+BX/Q7Eg4EORgNEeBU8SO22sMQqw+dfElL1F6bgKZ0Tor+dJS6mW+tSS7ZHaA
	 1NX0KtBPYWiQA==
Message-ID: <sashiko-outbox-262090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dmaengine: bam_dma: move the control-word flag
 into a vendor range
To: "Nickolay Goppen" <setotau@mainlining.org>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-mtd@lists.infradead.org
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-1-16e37f15a672@mainlining.org>
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
 <20261211-qcom-bam-dma-immediate-v3-1-16e37f15a672@mainlining.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:25:50 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZG1hZW5naW5lOiBiYW1fZG1h
OiB1bnVzZWQgbGludXgvYml0cy5oIGluY2x1ZGUgaW4KICBxY29tX2JhbV9kbWEuaAotLQoKY29t
bWl0IDdiODUzZTJhNTljN2FiZTdmNzIwZmEwMjRiNmU1MzZhNGJjOWI5MzAKQXV0aG9yOiBOaWNr
b2xheSBHb3BwZW4gPHNldG90YXVAbWFpbmxpbmluZy5vcmc+CgpkbWFlbmdpbmU6IGJhbV9kbWE6
IG1vdmUgdGhlIGNvbnRyb2wtd29yZCBmbGFnIGludG8gYSB2ZW5kb3IgcmFuZ2UKClRoaXMgY29t
bWl0IHJlc2VydmVzIGEgdmVuZG9yLXNwZWNpZmljIGZsYWcgcmFuZ2Ugc3RhcnRpbmcgYXQKRE1B
X1BSRVBfVkVORE9SIGluIGVudW0gZG1hX2N0cmxfZmxhZ3MsIGRlZmluZXMgQkFNX0RNQV9QUkVQ
X0NNRCBpbgppbmNsdWRlL2xpbnV4L2RtYS9xY29tX2JhbV9kbWEuaCwgYW5kIHRlYWNoZXMgYmFt
X3ByZXBfc2xhdmVfc2coKSB0bwphY2NlcHQgYm90aCBETUFfUFJFUF9DTUQgYW5kIEJBTV9ETUFf
UFJFUF9DTUQuCgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L2RtYS9xY29tX2JhbV9kbWEu
aCBiL2luY2x1ZGUvbGludXgvZG1hL3Fjb21fYmFtX2RtYS5oCj4gaW5kZXggZDlkMDdhOWFiMzEz
Mi4uOTdlMTM2YThkNTlhNCAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2xpbnV4L2RtYS9xY29tX2Jh
bV9kbWEuaAo+ICsrKyBiL2luY2x1ZGUvbGludXgvZG1hL3Fjb21fYmFtX2RtYS5oCj4gQEAgLTcs
NiArNyw4IEBACj4gICNkZWZpbmUgX1FDT01fQkFNX0RNQV9ICj4gIAo+ICAjaW5jbHVkZSA8YXNt
L2J5dGVvcmRlci5oPgo+ICsjaW5jbHVkZSA8bGludXgvYml0cy5oPgo+ICsjaW5jbHVkZSA8bGlu
dXgvZG1hZW5naW5lLmg+Cj4gIAo+ICAvKgo+ICAgKiBUaGlzIGRhdGEgdHlwZSBjb3JyZXNwb25k
cyB0byB0aGUgbmF0aXZlIENvbW1hbmQgRWxlbWVudAoKW1NldmVyaXR5OiBMb3ddCklzIHRoZSBu
ZXcgbGludXgvYml0cy5oIGluY2x1ZGUgbmVlZGVkIGluIHFjb21fYmFtX2RtYS5oPyAgQkFNX0RN
QV9QUkVQX0NNRAphbGlhc2VzIERNQV9QUkVQX1ZFTkRPUiBmcm9tIGxpbnV4L2RtYWVuZ2luZS5o
IGRpcmVjdGx5LCBhbmQgbm90aGluZyBlbHNlIGluCnRoaXMgaGVhZGVyIHVzZXMgbGludXgvYml0
cy5oLCBzbyB0aGlzIGFkZHMgYW4gdW5uZWNlc3NhcnkgaGVhZGVyIGRlcGVuZGVuY3kuCgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYx
MjExLXFjb20tYmFtLWRtYS1pbW1lZGlhdGUtdjMtMC0xNmUzN2YxNWE2NzJAbWFpbmxpbmluZy5v
cmc/cGFydD0xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
