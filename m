Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61DE606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WEKz4inM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=spL9a5Jx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GqCHxgNsyopvyazTZRuszpk7jeNqmugdl7L30oqwpwk=; b=WEKz4inMLvOzvRwfIV63szo1lm
	WrDXRYmxAgeE75FIhbrp1ZtPgixD5M55754/LbxXYFQcM/H4+I21v6R4BInKpmddcUtfdZuNfZtaN
	b+IZchpJT+CvUwxUdq8tIvcPRXo3dZhqt5Np5HevsNrXEfKOzP1/gqGupiLsfbQrtO+k+D3jLWdht
	w5wPYQg71tPZc+Ka+lxyPo9C+RAJGr4YuvBgPJKERxH40bB0KsoUXAAbv98tUfdP9rGR2EJ1HU5yw
	KRqbJeBhM3KdZDDLupCdA6kVMs/MsEPQT1w/jQkWnc44o/3iBE5fuA2qmVyYuAaYRmf7/XXuF1hn5
	GF1mBBCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZawI-00000001YTM-1L9a;
	Fri, 04 Dec 2026 21:35:34 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaul-00000001XRV-1Z29;
	Fri, 04 Dec 2026 21:34:19 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8EAA2C026DC;
	Fri,  4 Dec 2026 21:34:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8C08F603C4;
	Fri,  4 Dec 2026 21:33:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DF0F211EA0CC9;
	Fri, 04 Dec 2026 22:33:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420036; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=kH5Dm4A2vsBRZ5yELp+KAhD6BrL46U1hZLG97ttcfx0=;
	b=spL9a5Jx7Cu0oY+iLLsadduXbfXscJy4kZTroKAZ0c6Q7TA9zO3BEYmLYIEvXgKx/6Fpbu
	ucOV9jabrW7UrWDjlFdrf1pDYKuFNb+xpGUNAnWb4pHe4Od+3gayWY52tc+Z4GJupbwfmU
	uld051E2k4qCpU9aDOhshpt3TePLkMba06osa8GAPw3lYeN3Z+/bIBIWpu6e9Ya1TIF7hu
	KoppGd/eTNsPHBOR4iHKHMCsvkyXhtUYjDWemndgckU4x4L/aMhUzuUOmOW9K0aA0PuBib
	DGBEKie9lkn0yqrt6w2FEJDzzeGQAB7c3kbYC0lsZVVgzCb5D8Cf/d8TYfVe5A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Masahiro Yamada <yamada.masahiro@socionext.com>, 
 Brian Norris <computersforpeace@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 devicetree@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261120-submit-sunxi-nand-vendor-oob-layout-v1-v11-0-9721b1905ef4@gmail.com>
References: <20261120-submit-sunxi-nand-vendor-oob-layout-v1-v11-0-9721b1905ef4@gmail.com>
Subject: Re: [PATCH v11 00/26] mtd: rawnand: sunxi: fix page transfers and
 controller error recovery
Message-Id: <179642002958.1379194.102509484660577348.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133403_339945_DB003F8E 
X-CRM114-Status: GOOD (  12.10  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMCBOb3YgMjAyNiAxODoxMDoyMyAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gUElPIHJldXNlcyBFQ0Mgc2xvdCB6ZXJvIGZvciBldmVyeSBzdGVwLCBidXQgdGhlIHByb3Rl
Y3RlZCBPT0IgbGVuZ3RoCj4gYmVsb25ncyB0byB0aGUgbG9naWNhbCBzdGVwLiBJbiBETUEgbW9k
ZSB0aGUgY29udHJvbGxlciBjYW4gcnVuIG91dCBvZgo+IHVzZXItZGF0YSByZWdpc3RlcnMgcGFy
dHdheSB0aHJvdWdoIGEgcGFnZS4gSW4gYm90aCBjYXNlcyB0aGUgZHJpdmVyCj4gY2FuIHJldHVy
biBvciBwcm9ncmFtIE9PQiBieXRlcyBmb3IgdGhlIHdyb25nIHN0ZXAuCj4gCj4gQTEwIGFuZCBB
MjMgcmVzZXJ2ZSBhIGZpeGVkIG51bWJlciBvZiBwcm90ZWN0ZWQgT09CIGJ5dGVzIHBlciBzdGVw
Lgo+IEg2MTYgY2FuIHZhcnkgdGhhdCBudW1iZXIuIFRoZSBmaXJzdCBwYXRjaCBzZWxlY3RzIHRo
ZSB0d28gbGF5b3V0cwo+IHRocm91Z2ggY29udHJvbGxlciBtYXRjaCBkYXRhIHNvIEVDQyBzdHJl
bmd0aCBzZWxlY3Rpb24gYW5kIHByb3RlY3RlZAo+IGJ5dGUgcGxhY2VtZW50IHVzZSB0aGUgc2Ft
ZSBydWxlcy4gVGhlIG5leHQgdHdvIHBhdGNoZXMgY29tcHV0ZSBPT0IKPiBvZmZzZXRzIGZyb20g
Y2hpcCBnZW9tZXRyeSBhbmQgc2hhcmUgRUNDIHJlYWQgaGFuZGxpbmcgYmV0d2VlbiBQSU8KPiBh
bmQgRE1BLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzAxLzI2
XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiBzZWxlY3QgdGhlIHByb3RlY3RlZCBPT0IgbGF5b3V0IGZy
b20gbWF0Y2ggZGF0YQogICAgICAgIGNvbW1pdDogZDA4MTlmNzA4OTBhNDllNWU1NjY2Yzg2MmU3
YjE4ZDVjYWYwODQ0MQpbMDIvMjZdIG10ZDogcmF3bmFuZDogc3VueGk6IGNvbXB1dGUgcHJvdGVj
dGVkIE9PQiBvZmZzZXRzIGZyb20gcGFnZSBnZW9tZXRyeQogICAgICAgIGNvbW1pdDogNTZkYjFj
NDMyYTM5ZDQzMWFhYjBlODViMzQ3NTZjMjMwMWVjM2U0NgpbMDMvMjZdIG10ZDogcmF3bmFuZDog
c3VueGk6IHNoYXJlIEVDQyByZWFkIGhhbmRsaW5nIGJldHdlZW4gUElPIGFuZCBETUEKICAgICAg
ICBjb21taXQ6IGIyYjllNTljOGU0YTE1MWI3Y2E4ZTg2YTJiZjY0ZDgzM2I3N2RmNjUKWzA0LzI2
XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiB1c2UgdGhlIGxvZ2ljYWwgc3RlcCdzIE9PQiBsZW5ndGgg
aW4gUElPCiAgICAgICAgY29tbWl0OiA4MGM5MmM3MDYxMjI0NGYwOGZhN2IzZGU4YjdhNmJmNWQ2
YTcyNWQ0ClswNS8yNl0gbXRkOiByYXduYW5kOiBzdW54aTogcmVqZWN0IEVDQyBsYXlvdXRzIHRo
YXQgb3ZlcndyaXRlIHRoZSBiYWQtYmxvY2sgbWFya2VyCiAgICAgICAgY29tbWl0OiBjMmViMGE3
MmU3MGQ5YjJjYWY0YmU0ZGVhYWM5ODBiZjEwYzEyYWNkClswNi8yNl0gbXRkOiByYXduYW5kOiBz
dW54aTogdXNlIHBhZ2UgcmVhZHMgdG8gcmVwb3NpdGlvbiBzbWFsbC1wYWdlIE5BTkQKICAgICAg
ICBjb21taXQ6IGRiYzI2ZGQyNTkwOWNkOWM5OTQ4NWIxYWY3NzJjNmJjM2QzMmJiNzIKWzA3LzI2
XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiBwcm9wYWdhdGUgcGFnZS1zZXR1cCBhbmQgZXJhc2VkLWNo
ZWNrIGVycm9ycwogICAgICAgIGNvbW1pdDogYmM4YTI3ZWEzM2QyMjU3ODg4Mjg5YmI1NDI4ODU3
NjllZTMwMWEwYQpbMDgvMjZdIG10ZDogcmF3bmFuZDogc3VueGk6IGRyYWluIGludGVycnVwdHMg
YmVmb3JlIHJldXNpbmcgdGhlIGNvbXBsZXRpb24KICAgICAgICBjb21taXQ6IDEzMDc3YzllZWQ1
MTIzZjI4NDg3ZWZkOTI5OWQ1Mzg2MTAzNGQwMmIKWzA5LzI2XSBtdGQ6IHJhd25hbmQ6IHN1bnhp
OiBzdG9wIGZhaWxlZCBwcm9ncmFtIG9wZXJhdGlvbnMgYW5kIGRpc2FibGUgRUNDCiAgICAgICAg
Y29tbWl0OiBmYWM3ZTdiZTU0YmE5YjMxYmUyMzZkMWUzOTg5ODI0OGU4NmMwNDgxClsxMC8yNl0g
bXRkOiByYXduYW5kOiBzdW54aTogc2VsZWN0IHRoZSBwYXR0ZXJuIElEIGZvciB0aGUgY3VycmVu
dCBFQ0Mgc3RlcAogICAgICAgIGNvbW1pdDogNGQ5MTE5YTkzYzcyM2UyNWZkNzIzZjg4ZDVkMGQx
NzEyZGY2MDE3ZQpbMTEvMjZdIG10ZDogcmF3bmFuZDogc3VueGk6IHByZXNlcnZlIHN5bnRoZXNp
emVkIHplcm8tcGF0dGVybiBkYXRhIGFuZCBPT0IKICAgICAgICBjb21taXQ6IDRhZDdmMDQzYmJi
ZTBhMjc4OTdjYjRiYTI4MmE2NjQyNDE1OGJlOGIKWzEyLzI2XSBtdGQ6IHJhd25hbmQ6IHN1bnhp
OiBoYW5kbGUgRUNDIHJlc3VsdHMgaW4gdGhlIGJhdGNoIHJlYWRlcgogICAgICAgIGNvbW1pdDog
OTk2OWU1OWJlZWEzZWNlYTkxNjg0NmVhNjRhNzBmYTI0YmFjNDVmNgpbMTMvMjZdIG10ZDogcmF3
bmFuZDogc3VueGk6IHByb3BhZ2F0ZSBidWZmZXIgYW5kIGNvbHVtbiB0cmFuc2ZlciBlcnJvcnMK
ICAgICAgICBjb21taXQ6IDJmYTNiNGEyOTUwZTdhNWFiMGUzMzlkZTlmZjA4ZjMzNTRjNzE2MjkK
WzE0LzI2XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiBhdm9pZCBhIHNlY29uZCBwcm9ncmFtIGNvbmZp
cm0gZm9yIE9PQiB3cml0ZXMKICAgICAgICBjb21taXQ6IGNjMGNhZWI5YTUzNzE4NmU4YWI4NTc4
MmFjZDgxOWI0NzQ3YzUxZmIKWzE1LzI2XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiBib3VuZCBETUEg
YmF0Y2hlcyBieSB0aGUgdXNlci1kYXRhIHJlZ2lzdGVyIGJhbmsKICAgICAgICBjb21taXQ6IDM1
MjljYTI0NjhhNDA4OTJjNGRmODU3YWI1ZWFkNjQwOGMyOTNiOTgKWzE2LzI2XSBtdGQ6IHJhd25h
bmQ6IHN1bnhpOiBsaW1pdCBETUEgc3VicGFnZSBFQ0MgcmVzdWx0cyB0byB0aGUgcmVxdWVzdGVk
IHJhbmdlCiAgICAgICAgY29tbWl0OiA3YmRhYWVlZmEzNDg4OGNkZGNmNWFjODliODNmZTZlODgy
ZTM0Yzg0ClsxNy8yNl0gbXRkOiByYXduYW5kOiBzdW54aTogcHJlc2VydmUgYmFkLWJsb2NrIG1h
cmtlcnMgb24gZXJhc2VkIE9PQiByZWFkcwogICAgICAgIGNvbW1pdDogMWU2MjBmMWIyNzRmYjBi
MDExODAxMzgwYTExMzRhOWNmNzlhNjA4NwpbMTgvMjZdIG10ZDogcmF3bmFuZDogc3VueGk6IHNl
bmQgYWxsIGFkZHJlc3MgY3ljbGVzIGluIHNwbGl0IG9wZXJhdGlvbnMKICAgICAgICBjb21taXQ6
IDliOTNmNmU1Zjk3M2E5MGNiY2NhMzhkYzUyZDU4OGI4YzVjODFlZjQKWzE5LzI2XSBtdGQ6IHJh
d25hbmQ6IHN1bnhpOiBwcm9wYWdhdGUgY2hpcCBjbG9jayBzZXR1cCBlcnJvcnMKICAgICAgICBj
b21taXQ6IDQzMWI0ZDQ3ODE3ZmQzMDIwZWZjYzNkODZlYjNiZDhjZDg0MWUzYjEKWzIwLzI2XSBt
dGQ6IHJhd25hbmQ6IHN1bnhpOiBsaW1pdCBidWZmZXIgdHJhbnNmZXJzIHRvIHRoZSBjb21tYW5k
IGJ5dGUgY291bnQKICAgICAgICBjb21taXQ6IDc1NjE3NDdlZjNhNWY3NTMzYzIzYmZkM2VkNTBk
YjE0YmFjMDI1OTUKWzIxLzI2XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiBza2lwIHVuYXZhaWxhYmxl
IE5BTkQgY2hpbGQgbm9kZXMKICAgICAgICBjb21taXQ6IDhhNDk4YzA0ZTRkNzVjNTE1MGYyODVl
M2I1MTBlZTdjN2FhODJmZGEKWzIyLzI2XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiBzY2FuIGFsbCBj
aGlwcyBiZWZvcmUgcmVnaXN0ZXJpbmcgTVREIGRldmljZXMKICAgICAgICBjb21taXQ6IDZlYWU1
MWM0ZTg2N2Q5MDdiNGQyN2ExZDdiNDQ1N2RmMzE4YzY1NGUKWzIzLzI2XSBkdC1iaW5kaW5nczog
bXRkOiBzdW54aTogcmVxdWlyZSB0aGUgSDYxNiBBSEIgcmVzZXQKICAgICAgICBjb21taXQ6IDQy
YWYyYmE4YTFhY2FjOTAxYWExNTIyMjZkMzk3NmM1ZGFhYjI1YWYKWzI0LzI2XSBtdGQ6IHJhd25h
bmQ6IHN1bnhpOiByZXNldCB0aGUgSDYxNiBkYXRhIHBhdGggYWZ0ZXIgRE1BIGFib3J0cwogICAg
ICAgIGNvbW1pdDogZWQ1OGNmZjYzMTI3MjlkMzY3Njc5MTQyMGU0ZjIxZDg4YzFiNGU1MgpbMjUv
MjZdIG10ZDogcmF3bmFuZDogc3VueGk6IHJldXNlIEVDQyBzdGF0dXMgd2l0aGluIGVhY2ggdHJh
bnNmZXIKICAgICAgICBjb21taXQ6IDRlYWJkYmExZmJiNWJhNGMxYzIwMzY1MTQ1ZWYwNTJmMjg5
NzFjNzkKWzI2LzI2XSBtdGQ6IHJhd25hbmQ6IHN1bnhpOiByZWR1Y2UgdXNlci1kYXRhIGxlbmd0
aCByZWdpc3RlciBhY2Nlc3NlcwogICAgICAgIGNvbW1pdDogMDViZTc3ODJjNmZiZjQyMTg5OGNl
MmE1MTVhMzQxZDQ1OTdjZGY1NQoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRk
L2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0
IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
