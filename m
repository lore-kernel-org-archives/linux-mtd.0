Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2824606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 10:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uiRSRQa1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q4I5iBP3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qJkXz5mV7IUTXO7zuxznKGVZ14gnhbKHtjERpC7ZFv0=; b=uiRSRQa1VDrvvPRlEwjXjREWE8
	QzniPZx7FYz84qbMNNAzAQ8C7SkxXB+kdKzgLhFxvGnYa/9vhgvNGLbiU3c4kM2ZE8h+JhFUXdcyp
	YQQ76etKNb8kEVUt1kCLmqUWBvKQny47za5/J3vqBf0HuHQspxVAoosSf2yG1QRSpK1l+QSw4RrrZ
	09Vq9CfXpeREB34slilthQZrtWc4VNfH1RBbfBXACG/E3KMauQheL5F5YYypfRNnYsNOr0gCFO3F7
	YsWRcoDWf0YNCoYcPAxhMKk1EW1jTYwjilyKc201MvKe1ymPC+om3v7ftYYOlNF1IWlKjVU/yOAUF
	N7MqV2ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Ak-0000000EBTe-37MI;
	Thu, 03 Dec 2026 10:36:18 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Ae-0000000EBSR-2Wct
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 10:36:16 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 218851A18FC;
	Thu,  3 Dec 2026 10:36:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E4250604ED;
	Thu,  3 Dec 2026 10:36:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3992411EA07BD;
	Thu, 03 Dec 2026 11:36:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796294169; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BemmtslOCxPTxPyRABlyIh6lvXQNwO7eZNXFwzmcrME=;
	b=q4I5iBP3IKr2/Bc83F8OJdVo73UuZPV3U87+LbbfS+nMj1hXfDEm93yhHvb+w5RL2IFd6B
	80jaCR25Kz7NRuomwovme8kKio7VY1Stlcl9PDZWSPSdmhkL6TeIadljTEaixAMZzGhR/P
	XHkUTcYr6MosY30dSJ3Fa+4QX+sJXSEPwBaLdigYq4n2T7y+yb6ybWbg9/MCVI/aPxd6Em
	yKRYjlcIsfzmZZW4rYKRljD4U6tBgSMMsJwqrRl7MWUMLx0vMCwy7z6np7CSZnMTvvD4pw
	Erqlk6bSKEr6MCdHgR0Y2peagTiKjD7hp296yW0eBJJnD3AffBGyRAExJcQDIw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Ping Li <leeonion.muyu@gmail.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/2] mtdchar: per-device bounce buffer policy
In-Reply-To: <20261124025722.1476247-1-leeonion.muyu@gmail.com> (Ping Li's
	message of "Tue, 24 Nov 2026 10:57:20 +0800")
References: <20261119090055.1255028-1-ping.li@horizon.auto>
	<20261124025722.1476247-1-leeonion.muyu@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 11:36:07 +0100
Message-ID: <87ecbyk5wo.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023612_909836_23C363B9 
X-CRM114-Status: UNSURE (   7.75  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjQvMTEvMjAyNiBhdCAxMDo1NzoyMCArMDgsIFBpbmcgTGkgPGxlZW9uaW9uLm11eXVAZ21h
aWwuY29tPiB3cm90ZToKCj4gVGhpcyBpcyB0aGUgc2Vjb25kIHJldmlzaW9uIG9mIHRoZSBSRkMg
SSBzZW50IGVhcmxpZXIgWzFdLCBmb2xsb3dpbmcKPiB0aGUgZGlzY3Vzc2lvbiB3aXRoIE1pcXVl
bCBbMl1bM10uICBJdCBpbXBsZW1lbnRzIHRoZSBhZ3JlZWQKPiBkaXJlY3Rpb246IGxvdy1sZXZl
bCBkcml2ZXJzIGRlY2lkZSB3aGV0aGVyIHRoZXkgbWF5IHJlY2VpdmUKPiBub24tbGluZWFyLW1h
cCBidWZmZXJzLCBhbmQgYSBoZWxwZXIgYXBwbGllcyB0aGUgYWxsb2NhdGlvbiBwb2xpY3kKPiBh
Y2NvcmRpbmdseS4KCkknbSBtb3N0bHkgZmluZSB3aXRoIHRoZSBhcHByb2FjaCwgY291bGQgeW91
IGFkZCBvbmUgb3IgaWRlYWxseSBzZXZlcmFsCnVzZXJzIGluIHYzIChub3QgUkZDKT8KClBsZWFz
ZSBhbHNvIENjIGFsbCB0aGUgbXRkIG1haW50YWluZXJzIHVzaW5nIGI0IG9yIGdldF9tYWludGFp
bmVycy5wbC4KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlz
dApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
