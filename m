Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B79606A331
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 16:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TsMrwJb6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cE6XnE4m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uU+lA8fpNEKho5Lp/QAslyu4wnzzyObLjUrGisgCRVo=; b=TsMrwJb6WSQnnOADmvnVyBNe/V
	g5Tm7UyZWVwePYgo1RAyIaf9NXxjtaHaEjeR5P+1QGsZdJgX4Uhw+3rKJr/gKf+sZMe5W18h2kK1z
	FF6+isDjKMaS7pZlM88IA3VxKPR6HuHwmzqbgcSdU2UGRDq4PD0oMdsV5QXBjFDMVAk200jeUBIXR
	FaMLA36gcx/44TFt2Gmwi8FRd75one0zXmKucoxQcLMB+b9RsFtGRjDpUeuKMC1N2WFQyeLcZbWg2
	MvwGA55Msvp77YimOb990FbZBHXZWKcxsEy7VVnE2lVGP4TpDLM3zdJBq0lCtJXuIVMlrNwO0EktX
	UsR42inA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds1L-0000000ERt5-3Fjd;
	Wed, 16 Dec 2026 16:38:27 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds1H-0000000ERrP-1jau
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 16:38:25 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8B0944E419DE;
	Wed, 16 Dec 2026 16:38:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5E67F60887;
	Wed, 16 Dec 2026 16:38:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5C4CA103C1F84;
	Wed, 16 Dec 2026 17:38:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797439100; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vU9YZO7p6jXx/6hv/UIcXUiF3F0ic/mT7PVxtsz0KFk=;
	b=cE6XnE4mkq/IeATeok0hgrwoKvhdchVRVYoqhAzBWzOWzFc07AS/53p/JrvH3xivFqh/Ag
	3p1iZNbwPIFyEcjck8DmeRGYFEimZbO5qgFY8tuYuggQARZnIHGOVR/nnXbwmg173pOJbY
	LS1VHXoGg9osaWlGRYZmRHi7C0zwdHP0xuF+EGXXOc2McGbnEzXyFey/Zrnu82dJmDgnJc
	kOVcRm1R0k9g6IhEHCJnDQv7j8MM2bMn3ICDZa4SEuyY/dMOykyzjZNjsEnUq6WzGpqXfH
	Rzsqq0VS5AOUc8XiXStHORmTMBgtIZXinbZytdkWAGO3X7611rzHaJaBKlDuUA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: <shao.mingyin@zte.com.cn>
Cc: <sashiko-bot@kernel.org>,  <richard@nod.at>,  <vigneshr@ti.com>,
  <linux-mtd@lists.infradead.org>, Adrian Ambrozewicz
 <aambrozewicz@nvidia.com>
Subject: Re: [PATCH 1/3] mtd: mtdpstore: preserve retained records when
 flushing removals
In-Reply-To: <20261216193542513vKunyXwwDdsJI9LGTyAnv@zte.com.cn> (shao
	mingyin's message of "Wed, 16 Dec 2026 19:35:42 +0800 (CST)")
References: <20261216193542513vKunyXwwDdsJI9LGTyAnv@zte.com.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 17:38:15 +0100
Message-ID: <87mrq56v0o.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083823_592369_47992764 
X-CRM114-Status: UNSURE (   4.53  )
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

SGkgU2hhbywKCk9uIDE2LzEyLzIwMjYgYXQgMTk6MzU6NDIgKzA4LCA8c2hhby5taW5neWluQHp0
ZS5jb20uY24+IHdyb3RlOgoKPj4gQ2FuIHRoaXMgbWlzYWxpZ24gd3JpdGVzIGFuZCBjb3JydXB0
IHJldGFpbmVkIHpvbmVzIG9uIG5vbi16ZXJvIGVyYXNlYmxvY2tzCj4+IHdoZW4gbXRkLT5lcmFz
ZXNpemUgaXMgbm90IGEgbXVsdGlwbGUgb2Yga21zZ19zaXplPwo+Cj4gQWdyZWVkLiBJJ2xsIGFk
ZHJlc3MgdGhpcyBpbiB2MiBhbmQgcmVwb3N0IHRoZSBzZXJpZXMuCgpQbGVhc2UgYWRkIEFkcmlh
biBBbWJyb3pld2ljeiA8YWFtYnJvemV3aWN6QG52aWRpYS5jb20+LCBpbiBjYXNlIHRoaXMKd291
bGQgY29uZmxpY3Qgd2l0aCBoaXMgd29yay4KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNj
dXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LW10ZC8K
