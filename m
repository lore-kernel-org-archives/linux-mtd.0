Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBAF606A335
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 10:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=30mSzkrE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CAIHMZ7I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ccVul3/iPYoAghVqMDELMpNSHjmdVux8foTnishEngg=; b=30mSzkrE96+nx8S1pzEtLJGfPg
	pM6c+gCQROhTZLFsOBrZUp7ncC7hZtQ0uW6mPRipnqTyGiA3ZD8nkxff8Kk6Gv+dNs3vcGsAmT4nO
	j9uCtk5yxVKOxRdfD8VY2ZeBmGv8piOp/KhxpgIVuo0fa/JvBwMWc/p6CTbfV+26aitK1Z7jnDx51
	nU/uuNGE3O2Xf/433olJa1iLanF634uax2Ts+nmD2mntldFslPZg+2AIlIdkoAIM+6F1BYNWuC8NG
	2hsATNpcD2p88UCVK6jZxUQmNXmpfsXUWOVoA/P6+m0e5SgoL1fTBMH+OvXc/gELWg9L6UnzwEhWi
	l7ydeuhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasSQ-00000008lLY-1Muf;
	Tue, 08 Dec 2026 10:30:02 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasSN-00000008lKH-1H0Y
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 10:30:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 59467C08C8D;
	Tue,  8 Dec 2026 10:30:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BDF3960259;
	Tue,  8 Dec 2026 10:29:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2AE511EA0C52;
	Tue, 08 Dec 2026 11:29:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796725792; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7CXXSJTNETr7NA8+9GxcXazVjf6ccQ0xhxszXoewgjI=;
	b=CAIHMZ7Il/mJA5kG1/t140mCLK1qENK7PaoeYd9/5x5gt+ku1homgWUNAhd/pUcgappjRT
	MVjotSv9TUDlVK8BN5UVPE7/bs8zWetFNfqm+fxFMUWlxIj/utbfasc/I2Cb6+xp7+u+CR
	u5bHcf36rw/r38tlDHoCd4lrYq2qwNO2ntJtymoUYkT0LRZtGYQTRWwqCMn4skhM3MgEHS
	5CFXggXDLPmh2hz4e5dicgruWKZ9RUM7a8dpafxSmkV/d//eX3CRL1/gSsO8W2ULkDH6be
	HKpi4bBaqHb+nyd6Hil2Tod1ba0tuUuk/j2dWW8HDFH/UwBT6pj9/KymYNboOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  linux-arm-kernel@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Abhishek Sahu <absahu@codeaurora.org>,
  Andy Gross <agross@codeaurora.org>,  Archit Taneja
 <architt@codeaurora.org>,  Artem Bityutskiy
 <artem.bityutskiy@linux.intel.com>,  Bastian Hecht
 <hechtb@googlemail.com>,  Boris Brezillon <bbrezillon@kernel.org>,  Brian
 Norris <computersforpeace@gmail.com>,  David Woodhouse
 <David.Woodhouse@intel.com>,  Gabor Juhos <j4g8y7@gmail.com>,  Guennadi
 Liakhovetski <g.liakhovetski@gmx.de>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Hui-Ping Chen <hpchen0nvt@gmail.com>,  Kees
 Cook <kees+treewide@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-mips@vger.kernel.org,  linux-mtd@lists.infradead.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Md Sadre Alam <quic_mdalam@quicinc.com>,
  Paul Cercueil <paul@crapouillou.net>,  Richard Weinberger
 <richard@nod.at>,  Stephen Boyd <sboyd@codeaurora.org>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Vipin Kumar <vipin.kumar@st.com>,  Viresh
 Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org> (Lee Jones's message of
	"Mon, 7 Dec 2026 13:38:53 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 11:29:45 +0100
Message-ID: <87se086p5y.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_022959_526787_45D08F8C 
X-CRM114-Status: UNSURE (   8.72  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTGVlLAoKT24gMDcvMTIvMjAyNiBhdCAxMzozODo1MyBHTVQsIExlZSBKb25lcyA8bGVlQGtl
cm5lbC5vcmc+IHdyb3RlOgoKPiBUaGVzZSBpc3N1ZXMgd2VyZSByZXBvcnRlZCBieSBTYXNoaWtv
Lgo+Cj4gVGhpcyBzZXJpZXMgYWRkcmVzc2VzIHRlbiBjcml0aWNhbCBhbmQgaGlnaCBpc3N1ZXMg
YWNyb3NzIEluZ2VuaWMsCj4gUXVhbGNvbW0sIFFQSUMsIFJlbmVzYXMgRkxDVEwsIEZTTUMsIGFu
ZCBOdXZvdG9uIE1BMzVEMSBOQU5EIGRyaXZlcnMsCj4gZ3JvdXBlZCBieSBkcml2ZXIuICBUaGUg
Zml4ZXMgY292ZXIgRUNDIHJlZ2lzdGVyIG9mZnNldHMsIHJldHVybiBjb2RlcywKPiBhbmQgYnVm
ZmVyIGJvdW5kcywgcmF3IHJlYWQgYW5kIGJhZC1ibG9jayBlcnJvciBoYW5kbGluZywgY29tbWFu
ZAo+IGRlc2NyaXB0b3IgdmFsaWRhdGlvbiwgRE1BIGNvbXBsZXRpb24gYW5kIHVubWFwIHBhdGhz
LCBhbmQgcGVyLWNoaXAKPiBzdWJwYWdlIGJ1ZmZlciBhbGxvY2F0aW9uLgoKVGhhbmtzIGZvciBh
ZGRyZXNzaW5nIHRob3NlLiBJIGJlbGlldmUgcGF0Y2hlcyAyLCA0LCA1LCA3LCA4IGFyZSBmaW5l
CihhdCBsZWFzdCksIHRoZXJlIGlzIGEgYml0IG9mIHJld29yayByZXF1aXJlZCBvbiB0aGUgb3Ro
ZXJzIHNvIEknbGwgbGV0CnlvdSBzZXQgdXAgYSB2MiBmb3IgdGhhdC4KClRoYW5rcywKTWlxdcOo
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
