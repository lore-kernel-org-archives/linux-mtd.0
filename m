Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FF6606A331
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ne8kGx+3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f0Sd2L+s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gbXRZ6hdqNCm2uycGz9mhdA05+uwJtVPhqj0U3xrw+U=; b=Ne8kGx+3P9N1P8BNSXah+U1ABH
	ZY/mIn6Gf9xiun3/d0Kc2cenbZmCqU92CmEfyPRWiAbb3Na9hUlSxSX4eEr1j9/RqmyANgtDcXBlp
	ly9GO39D/Bovf7Z3vOUioNDQeFMo3c7sQKmlgKGnc+xYoxKpaUnGU6H39yeP19EXbDj41UYGUSHPS
	MgWd7fbMZoEUiM6N7Y+TxiSx4mDNDL36TWsJLVn9FPK7h/OGJUo1O1shXAjbxe7stMqYL38bUtqA2
	xYxWDMdltVw5UBE+ixfpj5Vxv9ShNqjEW5vRLQglqESZHhrDWit6RMESF2d0Zsl/gFx66gthWgnTR
	RfWzxENQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9O1-0000000GW61-0Ufc;
	Thu, 17 Dec 2026 11:11:01 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Ny-0000000GW5d-2QKr
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:10:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 09B201A1AF4;
	Thu, 17 Dec 2026 11:10:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D29A0604ED;
	Thu, 17 Dec 2026 11:10:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E8959103C1F92;
	Thu, 17 Dec 2026 12:10:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505852; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=3Ay9PHlxvGdkevQcDxTuhONsO9EIKXWR3D5G/GkY/3k=;
	b=f0Sd2L+smKQjIwZ+OixEyZX/5ZzoSGrsuYl1h42zyQSKEwJK0lktWhIYU658J8n5OpWgHR
	/E0UJ51dquUMasAlv/0+Gt5fvU4sSWZJboShygcsbpIOhaNh9qNOC6pusZ5G/2RNCkj4gG
	2El96LxRsAY/BnkstHyVJDmqPZsXGILvwU8RYfyp0oQD+hjnjNoYi1Et/nSEgTKn0QuVy7
	FImjbfKyj9vI1iJ7EXY2s29TSDe5Fq78nfciaENR85ruV7o233SPfJ2oZJEdIwHQ6Ce/WR
	9T9TSOSZ1zQyfpQ7fkGsyW36nTpBQ46n5RF7AMzOx3aXl43R7ilZkvfiDNZ08w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Orgad Shaneh <orgads@gmail.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  lkp@intel.com,
  oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
In-Reply-To: <20261211113551.3798996-1-orgads@gmail.com> (Orgad Shaneh's
	message of "Fri, 11 Dec 2026 11:35:51 +0000")
References: <20261207081122.1626801-1-orgads@gmail.com>
	<20261207192032.1839464-1-orgads@gmail.com>
	<179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
	<20261211113551.3798996-1-orgads@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:10:49 +0100
Message-ID: <8733rwf9hi.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_031058_755320_BCC248F4 
X-CRM114-Status: UNSURE (   7.33  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgT3JnYWQsCgpPbiAxMS8xMi8yMDI2IGF0IDExOjM1OjUxIEdNVCwgT3JnYWQgU2hhbmVoIDxv
cmdhZHNAZ21haWwuY29tPiB3cm90ZToKCj4gSGkgTWlxdWVsLAo+Cj4gVGhhbmtzISBtdGQvbmV4
dCB3YXMgcmViYXNlZCBhZnRlciB5b3UgYXBwbGllZCB0aGlzLCBzbyB0aGUgY29tbWl0IGl0Cj4g
Zml4ZXMgaXMgbm93IDNmNjMzZDdmNGY4OCBhbmQgdGhlIHRhZyBpbiA2MzBlMWU1Y2YzYmEgcG9p
bnRzIGF0IHRoZSBvbGQKPiBoYXNoLiBJdCBzaG91bGQgcmVhZDoKPgo+IEZpeGVzOiAzZjYzM2Q3
ZjRmODggKCJtdGQ6IGNmaV9jbWRzZXRfMDAwMjogaW1wbGVtZW50IHBvaW50KCkgZm9yIHNpbXBs
ZSBsaW5lYXIgbWFwcyIpCgpUaGFua3MgYSBsb3QgZm9yIHBvaW50aW5nIHRoYXQgb3V0LCBub3cg
Zml4ZWQuCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
