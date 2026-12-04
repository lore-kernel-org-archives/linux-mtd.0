Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE3F606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l9CtzMDz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pfe1/fWd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m402O4EvJO7dRNoQvhD0MX9oz2igcciWg0EVAGCXuNU=; b=l9CtzMDzdONIopiDzEpHWi20i7
	tDYHzDQ0b64y/SJs1PnFuv1aKOVgiOyXhXH0e8+ZeVbMMzwNwqtb+skgrtXG3dlBYDDcp6JkrlYHB
	tHsN90r28wwNFo7cdhLWiB42e4fpViplS/nH3xZwfR8Qey52v8+OKXf2hZ0Cft/puxRSvMC0yBdFg
	7TdmehlokSKTTrWpSSFpj5FZKw6uv/wkCHYDbOc/TdWuadHxqqgfezBrFdEONiw+fquDLS0XV9GAp
	2HjduJ6BDqj2erxUEVaQleYtCuSYY4TCcKfyRE81Eok2scqfNWfxnbNvgIhdKCjkf/ygrknHsJdze
	FLfsmAwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauL-00000001XGS-1r3H;
	Fri, 04 Dec 2026 21:33:33 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZauA-00000001XCy-1mXF
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:33:31 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 950524E418A0;
	Fri,  4 Dec 2026 21:33:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 62EFC603C4;
	Fri,  4 Dec 2026 21:33:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6B86311EA1870;
	Fri, 04 Dec 2026 22:33:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796419995; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5BGmWWOJV0s5kNJLASr3OY8SICcSoRV4IGun15CVc/Y=;
	b=pfe1/fWd/VGWfDsBPVI9V5EEodLEezh0FaCUfhzyEROBij7/CTt1rnktZ9y7lvyE9VYVxo
	wkUgyPltGEEi383icGxZtzI1CHkObI58ORB97u3uyZPgAE4qeFmgGNtEXf1L85RX5yVZUQ
	8oJgOxefwISCWcHEZRgoMLXn/sbjMH2ASe26gKxi7m9o5vGJBXY+cA7+7k0R2+NaIdQeAw
	B13Yb5Z4WeLKQ/o0+f0MKO7kUVQHdQiE8EqRr2+qvInoG/3Ikv9K/5ic/CGVIb41yvQMVK
	c5HFdPLfaHLohrasxxS50rEf1szMAbQMZYfZO+WMiYc8tgLFglM4oL2K98wJ0Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Maxim Levitsky <maximlevitsky@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261108-submit-r852-card-detect-lock-v1-v3-1-ea9e5411314d@gmail.com>
References: <20261108-submit-r852-card-detect-lock-v1-v3-1-ea9e5411314d@gmail.com>
Subject: Re: [PATCH v3] mtd: rawnand: r852: preserve card changes during
 detection work
Message-Id: <179641999430.1379194.1568772302673060508.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_133327_718098_DEB34179 
X-CRM114-Status: UNSURE (   9.34  )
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

T24gU3VuLCAwOCBOb3YgMjAyNiAxNzoyMjoxOCAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gcjg1Ml91cGRhdGVfY2FyZF9kZXRlY3QoKSByZWFkcyBhbmQgd3JpdGVzIHRoZSBjYXJkIGlu
dGVycnVwdCBlbmFibGUKPiByZWdpc3RlciB3aXRob3V0IGhvbGRpbmcgaXJxbG9jay4gQSBjYXJk
IGludGVycnVwdCBjYW4gbWFzayBkZXRlY3Rpb24KPiBpbnRlcnJ1cHRzIGFuZCBtYXJrIHRoZSBj
YXJkIHVuc3RhYmxlIGJldHdlZW4gdGhvc2UgYWNjZXNzZXMsIG9ubHkgZm9yCj4gdGhlIHdvcmtl
ciB0byBvdmVyd3JpdGUgdGhlIG1hc2sgd2l0aCBpdHMgc2F2ZWQgdmFsdWUuCj4gCj4gVGhlIHdv
cmtlciBhbHNvIGNhbGxzIHRoaXMgaGVscGVyIGJlZm9yZSBhbmQgYWZ0ZXIgcmVnaXN0ZXJpbmcg
b3IKPiB1bnJlZ2lzdGVyaW5nIGEgY2FyZC4gQW4gaW50ZXJydXB0IGJldHdlZW4gdGhlc2UgY2Fs
bHMgc3RhcnRzIGEgbmV3Cj4gZGVib3VuY2UgaW50ZXJ2YWwsIGJ1dCB0aGUgc2Vjb25kIGNhbGwg
Y2xlYXJzIGNhcmRfdW5zdGFibGUgYW5kIGVuYWJsZXMKPiBpbnRlcnJ1cHRzIGFnYWluIGJlZm9y
ZSB0aGF0IGludGVydmFsIGhhcyBlbGFwc2VkLiBUaGUgaW50ZXJydXB0IGNhbgo+IGFsc28gY2hh
bmdlIGNhcmRfZGV0ZWN0ZWQgYmV0d2VlbiB0aGUgd29ya2VyJ3MgcmVnaXN0cmF0aW9uIGNoZWNr
cyBhbmQKPiBpdHMgbWVkaWEtcHJvcGVydHkgdXBkYXRlLgo+IAo+IFsuLi5dCgpBcHBsaWVkIHRv
IG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiByYXduYW5kOiByODUyOiBwcmVzZXJ2ZSBj
YXJkIGNoYW5nZXMgZHVyaW5nIGRldGVjdGlvbiB3b3JrCiAgICAgIGNvbW1pdDogMTY3YzkwOWQ5
N2Q5Y2M3NDA2MTVhNzgxNTRkNzI4MzllNjYxZmJkNQoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFp
bGFibGUgb24gbXRkL2xpbnV4LmdpdCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChw
cm92aWRlZCB0aGF0IG5vIHJvYm90IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywK
TWlxdcOobAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
