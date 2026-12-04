Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B5A606A32C
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gN1sl6YB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yA7PrF/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s0VQTOxnon0tbJ32LBhU0VQwFIcN4FkSebkJO5/Zg88=; b=gN1sl6YBH2TwQGCW253qyM3r23
	crdqI7BFHLfB03Vy9SL3NPcwQ8ddIrsNSOoFYInTC8IZGed4c3inY51pL+Ly2l8LJ+S3ODriGm/Gk
	pxogusqBKuVRUcMkBpFrpUufbvXM2FGpGnBXKcLc6c7QL81KoUzekI/KODImsBbup3x7p95542Y4A
	DoziiTzWkh8LIYX+uljGPF7OYZzkk3O8wOD13pCrpOuaSMaX1GEIcXmEiTNeRfIbVUI1oFO8e0khD
	tvdqZyvkD/8kW9kLlbgTq1sQ8ic158mD6iG4p8N/MvIRGQYqobA8t05iT/BOzR2kRaZX4Jy9iLaOP
	dcYvGlIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAV-00000001afy-4A1n;
	Fri, 04 Dec 2026 21:50:15 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAT-00000001ae8-1boB
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:50:14 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B7D401A195E;
	Fri,  4 Dec 2026 21:50:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 83639603C4;
	Fri,  4 Dec 2026 21:50:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 839A911EA17E9;
	Fri, 04 Dec 2026 22:50:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421006; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=v7+6q2SteZkktWCwpPp4rHw2VuDPWKjk0AhrRoUtYEQ=;
	b=yA7PrF/jFxTVjx5qg6UGMQnhPof/MahF+nUsGMAAZYZ+g2toKwFDBgiPzu3OADYfhLZjOE
	yxoe0xpp2a/wlQcjHoI37kGGn5Hxw6GcvGTv2A1oVkRKxVdgQLw+h3isUDS21tpskZHBxD
	1O+B15Zsy2NVdmRL9YOoX2oWjO9k48wpn5EqdgQBoI/KESAtH/jGPzmvHhzBedK11DdxT9
	FjYnS49glIAc64i77bPBqYce6O1GddRhDOv513P2BfXjeT0ytA+JMM/LBMQdtPNBgcfmCr
	GaaUU2S7QkKHTRVLU7TjB/Z8s5Eecozkg5f37XDnY5iwfXeDUQSSREGvCKTnpQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org, Edward Adam Davis <eadavis@sina.com>
Cc: joern@lazybastard.org, linux-mtd@lists.infradead.org, richard@nod.at, 
 sashiko-reviews@lists.linux.dev, 
 syzbot+ee09ee2112d03c35f1f7@syzkaller.appspotmail.com, 
 syzkaller-bugs@googlegroups.com, vigneshr@ti.com
In-Reply-To: <20261123085758.152229-1-eadavis@sina.com>
References: <20261120094434.107278-1-eadavis@sina.com>
 <20261123085758.152229-1-eadavis@sina.com>
Subject: Re: [PATCH v3] mtd: phram: Use I/O memory accessors when in
 uncached mappings
Message-Id: <179642100338.1389060.4702497734715451136.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135013_565217_35F11FAC 
X-CRM114-Status: UNSURE (   7.90  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMyBOb3YgMjAyNiAxNjo1Nzo1OCArMDgwMCwgRWR3YXJkIEFkYW0gRGF2aXMgd3Jv
dGU6Cj4gV2hlbiByZWdpc3RlcmluZyBhIHBocmFtIGRldmljZSB2aWEgbW9kdWxlIHBhcmFtZXRl
ciBvciBzeXNmcyBpbnZva2VzCj4gcmVnaXN0ZXJfZGV2aWNlKCkgd2l0aCBwZGV2ID0gTlVMTCwg
d2hpY2ggY2F1c2VzIG5ldy0+Y2FjaGVkIHRvIGJlIGZhbHNlLgo+IEFzIGEgcmVzdWx0LCBwaHJh
bV9tYXAoKSBtYXBzIHRoZSBwaHlzaWNhbCBtZW1vcnkgcmVnaW9uIHVzaW5nIGlvcmVtYXAoKQo+
IChtYXBwZWQgYXMgUFJPVF9ERVZJQ0VfbkduUkUgb24gYXJtNjQpIGFuZCBmb3JjZXMgdGhlIHBv
aW50ZXIgaW50byBtdGQtPgo+IHByaXYsIHlldCBwaHJhbV9yZWFkKCksIHBocmFtX3dyaXRlKCks
IGFuZCBwaHJhbV9lcmFzZSgpIGFjY2VzcyBpdCB1c2luZwo+IHN0YW5kYXJkIG1lbWNweSgpIGFu
ZCBtZW1zZXQoKSBpbnN0ZWFkIG9mIEkvTyBtZW1vcnkgYWNjZXNzb3JzIChsaWtlCj4gbWVtY3B5
X2Zyb21pbygpKS4gV2hlbiBzY2FubmluZyBwYXJ0aXRpb24gaGVhZGVycyAoZS5nLiwgZnRsX2Fk
ZF9tdGQoKQo+IHJlYWRpbmcgYSA2OC1ieXRlIGhlYWRlciB2aWEgbXRkX3JlYWQoKSksIGFybTY0
J3MgbWVtY3B5IGltcGxlbWVudGF0aW9uCj4gaXNzdWVzIHBhaXItbG9hZCAobGRwKSBpbnN0cnVj
dGlvbnMgYXQgdW5hbGlnbmVkIG9mZnNldHMsIHdoaWNoIHRyaWdnZXJzCj4gYW4gYWxpZ25tZW50
IGZhdWx0IChGU0MgPSAweDIxKSBvbiBEZXZpY2UgbWVtb3J5IGFuZCBjcmFzaGVzIHRoZSBrZXJu
ZWwuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbXRkL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDog
cGhyYW06IFVzZSBJL08gbWVtb3J5IGFjY2Vzc29ycyB3aGVuIGluIHVuY2FjaGVkIG1hcHBpbmdz
CiAgICAgIGNvbW1pdDogMzExNjc3MmNjMzAzNmU3YmM1MGZjNGQ0NzRkNmQzYmNlNWViY2JmYQoK
UGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBi
ZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlucyBi
eSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWls
aW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1tdGQvCg==
