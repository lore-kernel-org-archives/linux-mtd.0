Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95071606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b6zQ1/9M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MenefSdj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7Yyff3dx88IvI54Jr9dOmo3yQVFTNqvPb8DftRXUlho=; b=b6zQ1/9MtmnTZe0UxY4TwyHPPO
	qOpPFkX/D0wPCIc8ybfMhaxAy6A7NGYXq6f+nIfqApD+KMSfFuskSCzBQzp19o9LPDq7AeimirRCo
	7cQiC5Z29niYbSUpw5F/iSpUzniW6YXrHajggc7MW5Y7ZriCoIV8rtRPoI4pkR1bHn9yx+jIgnT1i
	5fwWGGgib9e0YRk1DJ2oQLLN0ARgqeYBFYecRhP3aVsBpUxXuHAQjVPMAOYfUM9zVGo/x8im3AHo3
	a+OkOR9ZdJlXc/uo/QCer58vQA6lHhcfSYEuQMBwpgAdCK/YgePycGnqSvo0b0WbuqDqlO3gMX/kU
	IcKgTjQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbC5-00000001bBV-0vCX;
	Fri, 04 Dec 2026 21:51:53 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbBD-00000001axK-2agP
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 21:51:21 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 11622C026E3;
	Fri,  4 Dec 2026 21:51:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0F44A603C4;
	Fri,  4 Dec 2026 21:50:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AF4C111EA17C9;
	Fri, 04 Dec 2026 22:50:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421057; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qWnpmeYjtohZmde1kJj97RGIfyqx7Pl8x4DUdE8UvIg=;
	b=MenefSdjyOvzVemN8T/02AM1L227VVuMn9U8n8buIzzw822L6DcB/ApWwRKN/ExQiK+c6H
	4O8dNyBypM8IkPe/oqmzatvLGgK+7Qr+WInmT87bqMTqlSktZlVp0tzI2JE0dJg3yiIU7Z
	6R+NjZ43kKFp5SbBvtgH9bRYGXfKEXvzxXmcun6eli6ksq+/1XTS9tQE2S1Dnu4zeG1WQp
	Mfkl4Hi7+0X7M0Ah/VGLYS7uvnFf+DEVoFe256VRntIpsbsWgJCr2NY2s1oAyMzIQ1zmue
	u7oWsJUnlVnVnMukE2JVAGbnQ7sBO4CFw2n+YEkN1QmIiZUMtKOFGMq221v/WA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Pengpeng Hou <hppiscas@163.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <179634923561.74470.5343395292020239968@163.com>
References: <179634923561.74470.5343395292020239968@163.com>
Subject: Re: [PATCH] mtd: parsers: bcm63xx: depend on MTD=y
Message-Id: <179642105507.1389060.9207896176505226348.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135116_208624_E21C41B0 
X-CRM114-Status: UNSURE (   7.40  )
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

T24gRnJpLCAwNCBEZWMgMjAyNiAwOTo1Mzo1NSArMDgwMCwgUGVuZ3BlbmcgSG91IHdyb3RlOgo+
IFRoZSBCQ002M3h4IHBhcnRpdGlvbiBwYXJzZXIgaXMgYSBib29sZWFuIHN1Ym9wdGlvbi4gU2Vs
ZWN0aW5nIGl0IGJlbG93Cj4gYSBtb2R1bGFyIE1URCBwdXRzIHRoZSBwYXJzZXIgaW4gb2JqLXkg
aW4gYSBkaXJlY3RvcnkgZW50ZXJlZCBmb3IKPiBtb2R1bGVzLgo+IAo+IFJlc3RyaWN0IHRoZSBw
YXJzZXIgdG8gYSBidWlsdC1pbiBNVEQgY29yZS4gS2VlcCB0aGUgZXhpc3RpbmcgcGxhdGZvcm0K
PiBhbmQgY29tcGlsZS10ZXN0IGRlcGVuZGVuY2llcy4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBt
dGQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiBwYXJzZXJzOiBiY202M3h4OiBkZXBlbmQgb24g
TVREPXkKICAgICAgY29tbWl0OiBjYmZiZTc0NTY5Y2UyOTA4NzRlMDJlYmIwZmE5MjdiYzQ4ZDAz
YmUyCgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3
aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxh
aW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9u
IG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LW10ZC8K
