Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D72606A329
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IezLb9l5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=r9t7wtWF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bxympyra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ML3K8okZqmVgfXJKat9/Q66J6NRVKMgRj6yCVXrvc5g=; b=IezLb9l5d6VUfIqB9WSawTuNvb
	hgbkBJOhbXNltVpcjOW6JnZVfUwf7xaRzUReRBCRMD/wGdKTkZga/a3BIG7CGDHndSFdVPIF3LTeH
	PMNc6GkKZz5Ab6VoFndGVbVdPe+yBc2RI/EQJXhPNslMT0Pq8g5Dawy6ZpjBt4naFoXBTdjOTRW4O
	78eVVRwXaBITFNVHtBELzbW/lsJYYDT9u8il1WB6Y8WUKhw6FDnSU1kjKHxlm7kmu8WZZ0AJqnsbn
	bhpnR2uCkXcKAgfk3Hk191+57hl7ekiyqFyi+yHDKJD810BpGftPq3q2r53/3Hj2Ys7KIbOIRbeat
	9JCvcZmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9dK-0000000GZA8-0Eu7;
	Thu, 17 Dec 2026 11:26:50 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9dI-0000000GZ7G-14XB
	for linux-mtd@bombadil.infradead.org;
	Thu, 17 Dec 2026 11:26:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=VN7dCgdNinzrGwBUJzQTG1qSz2t+n7cEmoeRTp38VMM=; b=r9t7wtWFR5XFobhVNGbE5nDOGM
	vsS4Y1wX3dU3NXJWnZ9UMQBGcAmi60DVojmVicegUMIpAIDbolgHaZVd/tzWKk4W7NwCnuMYcvCfL
	Vu/hY6sMB/BOVoGjuUQ/aylYOAud5HUi/kvUzkCY+UoVzB9j9T4TAv8Uuu/BiF4YUyhK+agFxWX7G
	6gWuW/YrnQu3BVL5KCvDdzDRMMrJWvU8KifE6H7GS0yyfig6U/sm22Pe4JyQbzjNJ0R5P0n99u92s
	KJglBEPCRA7mTT5uy8flaryhCKCJivhKJXJLM23U6YZsH6OPr/MYGIXk8CGsz7tr6lXkF+ymV1YwI
	E6ZxSjtQ==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cn-0000000GVen-04ZS
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:26:43 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D3C8D1A1AF7;
	Thu, 17 Dec 2026 11:26:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A372E604ED;
	Thu, 17 Dec 2026 11:26:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E850E103C0B34;
	Thu, 17 Dec 2026 12:26:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506774; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VN7dCgdNinzrGwBUJzQTG1qSz2t+n7cEmoeRTp38VMM=;
	b=BxympyrawpgO9QzOavgVyiAjljyLV4Yoj5cYZRpSsn/KiZly9DUcVvlJNvqgfuKQwFzHMa
	Yb2SYNTqmL386DminvdW9VDoC2rO6hND2Mf8oRdtIaotAKCnuIsPY1u6fMydeuicx9OQhy
	OJxlCCwV6j6/P2xw3+/0tT9aDnwlYv8PR5poOzEQ1avvzMiojG4Eq05HRUlJp8M97BwsK4
	HWArg7YfrtsF4x688o29PXucgHdgSEqZuNJw3jZQNvMQb5v0GTMoi3NUnZ6pobPt6ipGlx
	aEHjaoMQ0SYUdeqsbvAeaJvmb45CCENo2IESJH2VLU5m2i3M8CCaB3PF3ip33g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, 
 shao.mingyin@zte.com.cn
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
References: <20261216183142377rviBoO8N43bMK7K0jQ0Cw@zte.com.cn>
Subject: Re: [PATCH 0/3] mtd: fix data corruption in pstore, mtdswap, and
 rawnand
Message-Id: <179750677183.120437.6214198827388922203.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:26:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_112617_097129_ECBCF0D4 
X-CRM114-Status: UNSURE (   8.72  )
X-CRM114-Notice: Please train this message.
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

T24gV2VkLCAxNiBEZWMgMjAyNiAxODozMTo0MiArMDgwMCwgc2hhby5taW5neWluQHp0ZS5jb20u
Y24gd3JvdGU6Cj4gVGhpcyBzZXJpZXMgZml4ZXMgdGhyZWUgaW5kZXBlbmRlbnQgZGF0YS1pbnRl
Z3JpdHkgaXNzdWVzIGluIGRpZmZlcmVudAo+IE1URCBwYXRoczogcHN0b3JlIHdyaXRlYmFjayBv
biBkZXZpY2UgcmVtb3ZhbCwgbXRkc3dhcCBkaXNjYXJkIGhhbmRsaW5nLAo+IGFuZCB0aGUgcmF3
IE5BTkQgc29mdHdhcmUgRUNDIHJlYWQgcGF0aC4gIFRoZSBwYXRjaGVzIGFyZSBzZWxmLWNvbnRh
aW5lZAo+IGFuZCBjYW4gYmUgYXBwbGllZCBpbiBhbnkgb3JkZXI7IHRoZXJlIGFyZSBubyBkZXBl
bmRlbmNpZXMgYmV0d2VlbiB0aGVtLgo+IAo+IFBhdGNoIDEgZml4ZXMgbXRkcHN0b3JlX2ZsdXNo
X3JlbW92ZWRfZG8oKSwgd2hpY2ggd3JpdGVzIGVhY2ggcmV0YWluZWQKPiB6b25lIGZyb20gdGhl
IHN0YXJ0IG9mIHRoZSBjYWNoZWQgZXJhc2VibG9jayBpbnN0ZWFkIG9mIGl0cyBvd24gb2Zmc2V0
LAo+IG92ZXJ3cml0aW5nIHRoZSByZWNvcmRzIGFmdGVyIHRoZSBmaXJzdCB6b25lIGFuZCB3cml0
aW5nIHBhc3QgdGhlCj4gZXJhc2VibG9jayBmb3IgYSBwYXJ0aWFsIHRhaWwgem9uZS4gIEl0IHdh
cyB0ZXN0ZWQgb24gbmV4dC0yMDI2MTEzMAo+ICgyNTNmODY2NjBjMWYpOyBkcml2ZXJzL210ZC9t
dGRwc3RvcmUuYyBpcyB1bmNoYW5nZWQgaW4gbmV4dC0yMDI2MTIwNC4KPiAKPiBbLi4uXQoKQXBw
bGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEKClsxLzNdIG10ZDogbXRkcHN0b3JlOiBwcmVzZXJ2
ZSByZXRhaW5lZCByZWNvcmRzIHdoZW4gZmx1c2hpbmcgcmVtb3ZhbHMKICAgICAgKG5vIGNvbW1p
dCBpbmZvKQpbMi8zXSBtdGQ6IG10ZHN3YXA6IGFjY291bnQgZm9yIHRoZSBzd2FwIGhlYWRlciBw
YWdlIHdoZW4gZGlzY2FyZGluZwogICAgICAobm8gY29tbWl0IGluZm8pClszLzNdIG10ZDogcmF3
bmFuZDogcHJvcGFnYXRlIHJhdyBwYWdlIHJlYWQgZmFpbHVyZXMgaW4gbmFuZF9yZWFkX3BhZ2Vf
c3dlY2MoKQogICAgICBjb21taXQ6IGQ3NTljMzJhZDc4OTlmZTY2YzlhMzcxZTc4ZWQxNTBhZTMx
ODRmM2EKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5k
IHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21w
bGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Np
b24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtbXRkLwo=
