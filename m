Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4907A606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FtqgQuR4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xOEM/ajU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bSyh0swn6mdTBB64NN1QxkVGvDMKV2z36obo5LN0J9A=; b=FtqgQuR4O+CqVjWcnveTFBTqOZ
	w5GOXdF08CqCFf9KvyhCbWwgKkcnFQk4wY2PSQ7NPLchfNz89Skydd9aO9Fdu+jIKvgFgXdXVmMb6
	gvtfTiOtpMqDH8R/nUlQv3qaT9FQE9axVnIX3U5gQQMQ3pZjwNQY8a2oa75YuhLO6yHXOD8uzydZq
	NAZ1grMA84aN8mpi51N4PqxdopFAk1BE54AZMBRvmEyytRBNzSka+LWbliC1a8+SxELqb7gOmhgQP
	kownvyV62/n90o/8TKUc4F360zKO5KYEahGvnu/qcnaU5OyYjxTafhBpb7U7q7GhDY6blC+hhJ7j8
	izpCXxSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZawI-00000001YUP-3xUG;
	Fri, 04 Dec 2026 21:35:34 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaur-00000001XVv-2Hit
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:28 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 0375BC026DD
	for <linux-mtd@lists.infradead.org>; Fri,  4 Dec 2026 21:34:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 016A4603C4;
	Fri,  4 Dec 2026 21:34:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 46E3111EA0CC9;
	Fri, 04 Dec 2026 22:34:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420043; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=q5Oukr9e/g7HbBBTLRahl/hef+ZA5U1UJlTvZX9CRUo=;
	b=xOEM/ajUtyeYJkw4ie5XA51KfLLxYq9bwuGrBNQ8J/ixzEtbw6cLDg5DOGAnwqx1t/mwXy
	pUCWHcogRvhNAMJs1NGmAlpI4I8wslckC+RVL3Zw4yjGOP+QwD3OjQH86y5/jvf79YAUz3
	34Xiw5k0b60N4lUIXjzf+Z73xgsE9fcp20gLtlTmTp5Ez18Ep4WMxhcI/LKWmdAoY2rZdI
	z3wJKYANJM81YPBfkRxt/5RMmVgtzK7BV34RSrdSL+QnKExuxDqBrZarMJiu3pO7CU/8iY
	bpMrpeWb4vCAhcq90c4GZOp64pwiMLki4ilgZBr/p4dH7tcUv3SthbcmIOD5ew==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, 
 =?utf-8?q?V=C3=ADt_Kaz=C3=ADk?= <vitkazik@vitkazik.cz>
Cc: tudor.ambarus@linaro.org, m.felsch@pengutronix.de, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127234301.262679-1-vitkazik@vitkazik.cz>
References: <20261127234301.262679-1-vitkazik@vitkazik.cz>
Subject: Re: [PATCH v2] mtd: spinand: micron: add support for
 MT29F1G01AAADD
Message-Id: <179642004192.1379194.17389260163686699425.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133414_358355_12FDE7D5 
X-CRM114-Status: UNSURE (   7.65  )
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

T24gU2F0LCAyOCBOb3YgMjAyNiAwMDo0MzowMSArMDEwMCwgVsOtdCBLYXrDrWsgd3JvdGU6Cj4g
QWRkIHN1cHBvcnQgZm9yIHRoZSBNaWNyb24gTVQyOUYxRzAxQUFBREQgKE02OEEpLCBhIDFHYiAz
LjNWIFNQSSBOQU5ECj4gd2l0aCAyMDQ4KzY0IGJ5dGUgcGFnZXMsIDY0IHBhZ2VzIHBlciBibG9j
aywgdHdvIHBsYW5lcyBhbmQgNC1iaXQKPiBvbi1kaWUgRUNDLgo+IAo+IFRoZSA2NCBzcGFyZSBi
eXRlcyBhcmUgc3BsaXQgaW50byBmb3VyIDE2LWJ5dGUgc2VjdGlvbnMsIGVhY2ggd2l0aAo+IDIg
cmVzZXJ2ZWQgYnl0ZXMsIDIgYnl0ZXMgb2YgdW5wcm90ZWN0ZWQgbWV0YWRhdGEsIDQgYnl0ZXMg
b2YKPiBFQ0MgcHJvdGVjdGVkIG1ldGFkYXRhIGFuZCA4IEVDQyBieXRlcy4gQWRkIGEgbGF5b3V0
IHRoYXQgZXhwb3Nlcwo+IG9ubHkgdGhlIEVDQyBwcm90ZWN0ZWQgYnl0ZXMgNC03IG9mIGVhY2gg
c2VjdGlvbiBhcyBmcmVlIE9PQiBzcGFjZS4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25l
eHQsIHRoYW5rcyEKClsxLzFdIG10ZDogc3BpbmFuZDogbWljcm9uOiBhZGQgc3VwcG9ydCBmb3Ig
TVQyOUYxRzAxQUFBREQKICAgICAgY29tbWl0OiA2OThjNjJhZmJhNTgzM2EzYWUyMDg2MGZjZTBi
MjIyNDJkZTY1OGQ2CgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXgu
Z2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9i
b3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBk
aXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LW10ZC8K
