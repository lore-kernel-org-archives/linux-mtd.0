Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07134606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tSH2cHZP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X6BFzqSN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ujRSp3tODebZtYg9Ygk/zYbuYAhPbveVc/F5RXK4UjU=; b=tSH2cHZPottxjxKBiKxPonmjXO
	3acUhzu7unpX0Jao3NXGIz0ciq5WEuQ11b+uh11aDFLbEFJcZrDHROly8jlckjuhUIbh02TtYHxIz
	m8bC34B9KUVqtc9hq48mqey5xbyegeHHP5Pey33ySO4Tu23OZ5QDGYNTeOVCx6A3FQmyTGlI20lUv
	wQA89bwmfRBjh56WgnFqdryLdEvzks4Cqf5eQcz5L22kge+y7e/pmu1FFTZlU6XmocRsAAbJPyGk9
	AaK6nbOzMITR7sZGA3JvPXIZiEz6OyXgcPf95f7yy/L8dFHTr01k4M31o8CEa3UPk89CRAXFSbbO4
	/QnLp1iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbB5-00000001arO-1eX2;
	Fri, 04 Dec 2026 21:50:51 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbAf-00000001ajP-1usv
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:50:40 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9E1964E418A2;
	Fri,  4 Dec 2026 21:50:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 74761603C4;
	Fri,  4 Dec 2026 21:50:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B210811EA17C9;
	Fri, 04 Dec 2026 22:50:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421018; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xc0mgalFAEKQJ9OfF1VBfESP0+IROSgSsQqQPHpQ6jU=;
	b=X6BFzqSNtC/K9UdTkLHr+YWv5T2NxI5z7j9mPeA8ZePLcV9A5hBAq2QlPpY53nS8Zvfy7X
	O1/yxrjXp53tnx+ydA/Y2KMR972Mo3w4y+dwghDCe1My4mz3CA+GcYAiO6GWaoMoFzZWnh
	C/A6uxdpnPTwvkByB4vo7htWH5XtEXrXyjUmpkDWlNK1rIQm8j/TmRV2eijaiBH1oMElx5
	fMkLGejMsAZOHin0GJX/hNSphh4xfSfwFNvrS8pdq2uytp9achqxayfGdBXswYJN0B+r1T
	7+EfLugsZEY1iE6qgkSpNxTBBzvLEXkyRv70C2zJ3mmU3a4xezZaB8U4mNJ0MA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Julius Bairaktaris <julius@bairaktaris.de>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129212316.3517322-1-julius@bairaktaris.de>
References: <20261129212316.3517322-1-julius@bairaktaris.de>
Subject: Re: [PATCH] mtd: virt_concat: join the parts in part-concat-next
 order
Message-Id: <179642101759.1389060.908270256136214085.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135030_064924_A8FE448B 
X-CRM114-Status: UNSURE (   9.30  )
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

T24gU3VuLCAyOSBOb3YgMjAyNiAyMjoyMzoxNiArMDEwMCwgSnVsaXVzIEJhaXJha3RhcmlzIHdy
b3RlOgo+IFRoZSBwYXJ0aXRpb24gdGhhdCBjYXJyaWVzIHBhcnQtY29uY2F0LW5leHQgaXMgdGhl
IGZpcnN0IHBhcnQgb2YgdGhlCj4gY29uY2F0ZW5hdGVkIGRldmljZSwgYW5kIHRoZSBwYXJ0aXRp
b25zIGl0IGxpc3RzIGZvbGxvdyBpbiBsaXN0IG9yZGVyLgo+IG10ZF92aXJ0X2NvbmNhdF9hZGQo
KSBob3dldmVyIGFwcGVuZHMgZWFjaCBwYXJ0IHRvIGNvbmNhdC0+c3ViZGV2W10KPiB3aGVuIGl0
cyBwYXJ0aXRpb24gaXMgYWRkZWQsIHNvIHRoZSBwYXJ0cyBlbmQgdXAgaW4gcGFydGl0aW9uIHRh
YmxlCj4gb3JkZXIsIGFuZCBtdGRfdmlydF9jb25jYXRfY3JlYXRlX2pvaW4oKSBjb25jYXRlbmF0
ZXMgdGhlbSBhcyB0aGV5Cj4gYXJlLiBXaGVuIHRoZSBwYXJ0aXRpb24gY2FycnlpbmcgdGhlIHBy
b3BlcnR5IGlzIG5vdCB0aGUgZmlyc3Qgb2YgaXRzCj4gY2hhaW4gaW4gdGhlIHRhYmxlLCB0aGUg
ZGV2aWNlIGlzIGFzc2VtYmxlZCBpbiB0aGUgd3Jvbmcgb3JkZXIuIFdpdGgKPiAKPiBbLi4uXQoK
QXBwbGllZCB0byBtdGQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiB2aXJ0X2NvbmNhdDogam9p
biB0aGUgcGFydHMgaW4gcGFydC1jb25jYXQtbmV4dCBvcmRlcgogICAgICBjb21taXQ6IDQ1YTA4
Mjc1ZGE1NjFmZjM3NDdhZDUyYzQ0ZDExZTZhMGVhYThjNjgKClBhdGNoZShzKSBzaG91bGQgYmUg
YXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQ
UiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2Fy
ZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
