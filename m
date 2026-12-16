Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7BC606A329
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 14:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfT1H5Oh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Lq5cq8nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K3nxRePVnnUk6biZCD9eltJnt4sXtnCeXzl4o/cmy+A=; b=TfT1H5OhrsVOKcaMYpu1e9O4SY
	OPeYg6nPDWUWlx/O+wDIS6YyocrRBGhRhPBpMUMlLfsrgsOWw/mxZanObxqrXqZGk2oGPvnA83h6z
	qpseiTWStZ6XKWC409w1XIvnofTZ7o/e57UpWLphCuCqwX8MVwR01bonbvWfHc20id9R4NhNA9XHy
	YmJkfuAtxcutqmXi6oal/O8htoguavsRROjDnnsG4IwKP7gH2XbaSe9u4CRAryb1m4xtjiAVKHses
	QPBLfgvEPYCVkvrRLx9l7S34XtR9Ggr+nfLaQP1Ho1mcyVHuMyceDxKEtSTNzvdwL/PK5GEXKs2cp
	1jePV74A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqRc-0000000E7N3-3k1b;
	Wed, 16 Dec 2026 14:57:28 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqRZ-0000000E7Kz-1uOo
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 14:57:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6FEC8C07290;
	Wed, 16 Dec 2026 14:57:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4602960887;
	Wed, 16 Dec 2026 14:57:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1CD1A103C1F1B;
	Wed, 16 Dec 2026 15:57:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433038; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fUIV8ta9UWzuvdsPJ7V6zwNDnv7OVO14d8pkC7iBUnI=;
	b=Lq5cq8nuZuuh2Hx7zuN3OFDdG7zWeZV5XPjuur0vBFf94mljGvEdZmfpcgZo4e9gQ+lkGL
	TrrTS4viL27SQeoOjOE3vzbDO0+cGWzmlXDDXHTd+VtaPaDRSXcxm0b4Rk0/auubUggzTv
	LoNB4sS9AmmDGKnigpHLLHohm3vjTwvPi+c0+q3kPK8ZGgDEZZmLnfsQ3eOJX7W5/lMPoi
	gT0v6AvK1qy2odWTGb3fmBRFdu2s21Ye3sE7uQUf2T0idACcjAPk4qurbVK8jMFsiNnE5s
	p/LDL21tQTxoIRHtRthytN5VV9lvJdt+wDcVJn4jJTkYsqCFuX39yPyKVOn91A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: HaeImAlan via B4 Relay <devnull+me.haeimalan.com@kernel.org>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  me@haeimalan.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mtd: spinand: foresee: add support for F35UQA512M
In-Reply-To: <20261215-f35uqa512m-v1-1-5dc7a1cc9c15@haeimalan.com> (HaeImAlan
	via's message of "Tue, 15 Dec 2026 16:04:05 +0800")
References: <20261215-f35uqa512m-v1-1-5dc7a1cc9c15@haeimalan.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:57:14 +0100
Message-ID: <875wwt9stx.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_065725_911995_AD5335CF 
X-CRM114-Status: UNSURE (   5.16  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiAxNS8xMi8yMDI2IGF0IDE2OjA0OjA1ICswOCwgSGFlSW1BbGFuIHZpYSBCNCBSZWxh
eSA8ZGV2bnVsbCttZS5oYWVpbWFsYW4uY29tQGtlcm5lbC5vcmc+IHdyb3RlOgoKPiBGcm9tOiBI
YWVJbUFsYW4gPG1lQGhhZWltYWxhbi5jb20+CgpDb3VsZCB5b3UgcGxlYXNlIHVzZSB5b3VyIHJl
YWwgaWRlbnRpdHk/IFRoZXJlIGFyZSByaWdodHMgYXNzb2NpYXRlZCB0bwp0aG9zZSBjb250cmli
dXRpb25zLCB3ZSBuZWVkIHRvIGJlIGFibGUgdG8gaWRlbnRpZnkgY29udHJpYnV0b3JzLgoKT3Ro
ZXJ3aXNlIGxndG0uCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5n
IGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1t
dGQvCg==
