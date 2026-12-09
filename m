Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE0B606A32D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K/zLTTr0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EVQ3dURF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3ot6a+RkeI0KoqVW1O9htSWPj2r9Tvb/gVmIPbqzgfo=; b=K/zLTTr0mfBzfODZOoc624Jx/k
	PqXf3upbRqUlhBoJhTd6bS9XM3OYw9jEDh9QfTYmrOI8dJXOPIc5qMfDBCfagk3fCfCrKhIq289zF
	9poeU6NH0HY1kGrO2fukHvkL87uAosflZIZZWyn6wrJ4gb0F2EEIbRySokLZRKALNlDpPh7wCubsy
	VZdIRiELNffRpZlwQn9O1ZBX3IHUG+RudtcDhTM+e5AC+lfjC0/mZKQeku0jO2oaeltyo1tnSrbpW
	Jw449BOLspEaHmiedDKlwm0oYSl9l4QF9GyEYuV+CaT0+5r3RHuy4nQA+aTEBF2UaUB4Ra683mqY2
	SMC2pbqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFR-0000000Bf1F-3iNj;
	Wed, 09 Dec 2026 10:50:09 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFFM-0000000Bero-1P9n
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:50:08 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 589D74E41925;
	Wed,  9 Dec 2026 10:50:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 217D5601DE;
	Wed,  9 Dec 2026 10:49:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0F43711ED0A2D;
	Wed, 09 Dec 2026 11:49:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813396; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eXITf1JdcVF1W4ZUsSXjNyhfgM+TEJWMqMT3Xgm1a5s=;
	b=EVQ3dURF10j5fAaV+HB0SERmk5Z9VNcoBKp4Wi8wBv4oCfbTbXra4Q9b0Httrat+s3KrbR
	dVF7RjqUDsXAnOWSP8TWovhUznwOZRdjwpiePbAhrAWd4y9dTfsnlKOiVockzAePcLrUvm
	LjDMTOW+2s6GCWptCvRkyPqbROXU+ZfIuk0ETYhQmP42Ew131WlDG8e6G9sCl5N9KRvC1y
	JG71n2UcjRtrhCZNFdzEoEwdChtcxIWqCqYgYpktaDrkF944EXVfwgTT6DGNdoZgXxsp74
	SHzPaF5I+1q1XbZMRPnWfmHfY7GK0U2cE1hbsugrDMWTsG1J1lZ6UcoW+QULUw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, 
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafal@milecki.pl, linux-mtd@lists.infradead.org
In-Reply-To: <20261208111920.2430379-1-202300460064@mail.sdu.edu.cn>
References: <20261208111920.2430379-1-202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH] mtd: partitions: Skip OF child population on partition
 parse errors
Message-Id: <179681339291.2394714.2817224753905386130.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:49:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025004_520937_717804E6 
X-CRM114-Status: UNSURE (   5.90  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAwOCBEZWMgMjAyNiAxOToxOToyMCArMDgwMCwgVGlhbiBYdWVjaGVuIHdyb3RlOgo+
IG10ZF9wYXJ0X29mX3BhcnNlKCkgcG9wdWxhdGVzIGNoaWxkIGRldmljZXMgYmVmb3JlIHRyeWlu
ZyB0aGUgZmFsbGJhY2sKPiBwYXJzZXIuIElmIHBhcnNpbmcgdWx0aW1hdGVseSBmYWlscywgc3Vi
cGFydGl0aW9uIHNldHVwIGNhbiB1bndpbmQgYW5kCj4gcmVtb3ZlIHRoZSBNVEQgcGFydGl0aW9u
IHdoaWxlIGl0cyBwbGF0Zm9ybSBjaGlsZHJlbiByZW1haW4gcmVnaXN0ZXJlZC4KPiAKPiBQb3B1
bGF0ZSB0aGUgY2hpbGRyZW4gb25jZSB0aGUgT0YgcGFyc2UgcmVzdWx0IGlzIGtub3duLiBLZWVw
IHBvcHVsYXRpbmcKPiBvbiBhIHplcm8gcmVzdWx0IHNvIG5vZGVzIHNlcnZlZCBieSBwbGF0Zm9y
bSBkcml2ZXJzIHN0aWxsIGdldCBkZXZpY2VzCj4gZXZlbiB3aGVuIG5vIE1URCBwYXJ0aXRpb25z
IHdlcmUgZm91bmQuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbXRkL25leHQsIHRoYW5rcyEKClsx
LzFdIG10ZDogcGFydGl0aW9uczogU2tpcCBPRiBjaGlsZCBwb3B1bGF0aW9uIG9uIHBhcnRpdGlv
biBwYXJzZSBlcnJvcnMKICAgICAgY29tbWl0OiBlMDg2N2JhZmY4YjcxNDMzMDE4Y2NhNGJmNjRl
ZjVlZGI4YzI5ZWExCgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXgu
Z2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9i
b3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBk
aXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LW10ZC8K
