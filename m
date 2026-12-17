Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A61606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=egWC+0sC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LnL3fAS3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hs0i9kwv70Nu9pZtRTM4C1Zibek7w/2SHegPEqf48GA=; b=egWC+0sCmKR4hVyTFuLmcEkIfv
	yCrNXfe86KkgKrAs2yztyWbw5kJWMfgOS3iogt8ls6hgk10+h4yY81vXZoCORnJo23uEdtCYDQHYl
	gV9TqRcvxywkrDfO1V1IVPomSaq50rcOBeQGY88BByeaC3pvdtbCuDwVeNz3Hs0mjBJNY9UKjhF+0
	BtkyLe+xcVOk2UJcfiKbgmEJfzupWZz6q+EJ5OOnH9IE4YW8AGgIK3ymn9s5abgG95WS/EPYqRIlt
	9umHkMmiMZ6ONH/bi+yj/k9s5s2EkzinPio1DxdEQxSkeXmSA2EDeN+SP793WYV4ZP6qwCZxOWWa8
	dTvKlkWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cN-0000000GYPL-16kv;
	Thu, 17 Dec 2026 11:25:51 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cK-0000000GYN2-0ZYz
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:25:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 934A9C072A2
	for <linux-mtd@lists.infradead.org>; Thu, 17 Dec 2026 11:26:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 13718604ED;
	Thu, 17 Dec 2026 11:25:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DCAB6103C1F89;
	Thu, 17 Dec 2026 12:25:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506744; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=87SpafklmYrEy30y3yMZ7MbyjIZ1nRPRBoBcRwPXU94=;
	b=LnL3fAS3WIA0Iy2YjpL1CvLpt6n0/MfOrVfKfVKYRIro/4N3UHUrwU577jNnahyPR3HNux
	j0dj6I/5kdi1LEsMsUpOjzPNB44lviwH8a6UDL8P76voPVZcR15rvHN9Jt6KPVrl0Zft+H
	LJlUKA03c0+yQXlzHKnGtJSpLCrm6IW6ah6yUdmnoMDHVZbHWbsBErgculc2G8gc/aTPRJ
	6ZHHEfwep8/y1mBgHK9RodD8eNFWIG4WDu6p9OggIxuw8WMiZF2nnyuOEvgtkMknQ6m0gB
	hpkvJnJBancZvHu7nRqrPfBUzoXOB3iuz3n52WHUL/QT77qyNzbt8mK3CrqtOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Pengji Li <wjjsn@qq.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
References: <20261211103629.353092-1-angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 0/2] mtd: spinand: foresee: FS35ND01G-S1Y2 fix,
 FS35ND02G-S3Y2
Message-Id: <179750674179.120437.9703463820094283566.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032548_324669_9592152B 
X-CRM114-Status: GOOD (  10.35  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAxMSBEZWMgMjAyNiAxMTozNjoyNyArMDEwMCwgQW5nZWxvIENvbXBhZ251Y2NpIHdy
b3RlOgo+IFR3byBwYXRjaGVzIGZvciB0aGUgRm9yZXNlZSBGUzM1TkQgZmFtaWx5LCBvbiB0b3Ag
b2YgbmFuZC9uZXh0Lgo+IAo+IFBhdGNoIDEgZHJvcHMgU1BJTkFORF9IQVNfUUVfQklUIGZyb20g
dGhlIEZTMzVORDAxRy1TMVkyIGVudHJ5IHRoYXQKPiB3YXMganVzdCBhcHBsaWVkLiBUaGUgY2hp
cCBoYXMgbm8gUUUgYml0OiBiaXQgMCBvZiBpdHMgY29uZmlndXJhdGlvbgo+IHJlZ2lzdGVyIGlz
IHJlc2VydmVkLgo+IAo+IFBhdGNoIDIgYWRkcyB0aGUgRlMzNU5EMDJHLVMzWTIsIHRoZSAyIEdi
aXQgcGFydCBvZiB0aGUgc2FtZSBmYW1pbHkuCj4gSXQgaXMgdGhlIGZsYXNoIG9mIHRoZSBTaWdt
YVN0YXIgU1NEMjAyRCBib2FyZHMuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbmFuZC9uZXh0LCB0
aGFua3MhCgpbMS8yXSBtdGQ6IHNwaW5hbmQ6IGZvcmVzZWU6IERyb3AgUUUgYml0IG9mIEZTMzVO
RDAxRy1TMVkyCiAgICAgIGNvbW1pdDogZjY5ODA5ODA1ZGQxZDIwZWNkNGVmNzJkNjBjYWI2MmZi
ZWZhNmRkNgpbMi8yXSBtdGQ6IHNwaW5hbmQ6IGZvcmVzZWU6IEFkZCBzdXBwb3J0IGZvciBGUzM1
TkQwMkctUzNZMgogICAgICBjb21taXQ6IGY5ZDdiMTE3MDliM2Y1ZGZhYWJmMmM1NjRkOTM2MjJh
Y2NmYWEzMzMKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQg
YW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBj
b21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1
c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtbXRkLwo=
