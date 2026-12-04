Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBB7606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rx3M+IbV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mr/5JDE2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YbUDR/Qi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VG5PbKSYbe5g5etF4ud/lVlxmdzuGz5BUwApIQ8n08A=; b=rx3M+IbVKLMnP/eKAuPs8B1o6l
	5hE4CL1ZrWRRiSaKdaj/F62WdAj3zx+FWx4TC54xdP2N0XLmATFru/xMH+4SlRh6Z+pnE4gn4U1xH
	o3pqfMaDLcPwjhDAxkK6wSJAUjatmaEVqNSRHi80DlZ3QXacwfuMhPXzAtNPtEud9a/u8jCDQiGns
	d6/zi46BjbH/ab/liTtP9lcy/zM+M9wARh/ZBo9vxeYaMX5syDjR3e5xDGhRwYvotQrWPsiKLkNOL
	ywBzs1twDaU80srIzmJ0UYNrXb7X+toly2NiQbXNiW2obqm6xmifCsv8vgggasSCCZegjGeq80XqU
	52U4z/kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZaw3-00000001YJ9-3fyO;
	Fri, 04 Dec 2026 21:35:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZavC-00000001XjA-0HdU
	for linux-mtd@bombadil.infradead.org;
	Fri, 04 Dec 2026 21:34:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=B/aoN0GoWFW2QGY1nizOFz+0VzaigtTVyKe7/YNUTxU=; b=mr/5JDE2tGj1E8v140Sm2ksnng
	SHennLYlS3bUoKD9KndM2fSg6D/+AJN3e9BAuyZckGaBXfgFfiQF0qeYDQlOzkqfepLA28ytsbD5R
	YiED8u02mL548bV43DN/R5j8m0T+elCLIgOwHrctDg0+yVmG/sFXLqJ3UShL1+AQRNskJSXnVTyGj
	ipTYC90VClDbq1H/pLzZ9eWE42zTbK6oqfMMg0JIOfDxVYQitQRXFC8D2GajdV9weD6UvoZDNa+bk
	BUGHcgw+W3nwKYLXZVkf73AfCK4mOyA+B/tr6ix9N9o919lwebzieamnic14hRXfe9IsOe0figmPX
	R/E+xGuQ==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZav8-0000000EoBr-1xdV
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:34:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DA8064E418A0;
	Fri,  4 Dec 2026 21:34:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A88DD603C4;
	Fri,  4 Dec 2026 21:34:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A1F8A11EA1870;
	Fri, 04 Dec 2026 22:34:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420059; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=B/aoN0GoWFW2QGY1nizOFz+0VzaigtTVyKe7/YNUTxU=;
	b=YbUDR/Qia2ntxqp82LfWbCjFQS/yvYEO1Ccd1hTH3m6clCr6qMdITzbgpHI3VIQqC2sqJA
	eLMnsKQh1+htx65pGVjRy3XLs/hwt2CdXznovIkfZSqYekYbEhrIyioqhGbJW++WvJwgEC
	47ebZfz8dF0j6P5hVr2m6Rw5I8CdPTd3NNLBsCeUqbX/hZkpwmITH3e/NktGk1u8hsAR6U
	dUCdPpy9ZPAobGnAgrDcjK5G7HXIN5uErLPlBxP7uJycyhFowCj9xTKqif56F67mM0YgRE
	X54nilDy15P5Q9dRPgPmkhqAIc9HedYlRkRviS5L0/g7Awtiev3dQuzJi7wBkg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>
In-Reply-To: <20261203040615.73775-1-pengpeng@iscas.ac.cn>
References: <20261203040615.73775-1-pengpeng@iscas.ac.cn>
Subject: Re: [PATCH] mtd: nand: mtk-ecc: drop inline from
 mtk_ecc_wait_idle()
Message-Id: <179642005504.1379194.4660928345640950649.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_213422_759765_28450129 
X-CRM114-Status: UNSURE (   7.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

T24gVGh1LCAwMyBEZWMgMjAyNiAxMjowNjoxNSArMDgwMCwgUGVuZ3BlbmcgSG91IHdyb3RlOgo+
IG10a19lY2Nfd2FpdF9pZGxlKCkgaXMgbG9jYWwgdG8gdGhpcyB0cmFuc2xhdGlvbiB1bml0LiBE
cm9wIHRoZQo+IGlubGluZSBoaW50IGFuZCBsZXQgdGhlIGNvbXBpbGVyIGRlY2lkZSB3aGV0aGVy
IHRvIGlubGluZSB0aGUgcG9sbC4KPiAKPiAKCkFwcGxpZWQgdG8gbmFuZC9uZXh0LCB0aGFua3Mh
CgpbMS8xXSBtdGQ6IG5hbmQ6IG10ay1lY2M6IGRyb3AgaW5saW5lIGZyb20gbXRrX2VjY193YWl0
X2lkbGUoKQogICAgICBjb21taXQ6IDJiNjc3NzVhYjYyYjNmMzhhOTQwMGQxNDgzZTA0NmM5OTM2
NGViMGMKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5naXQgYW5k
IHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2JvdCBjb21w
bGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Np
b24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtbXRkLwo=
