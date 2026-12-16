Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DF6606A33A
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LtpLxFBA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EUED4wQq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ofgCRauRNP1r49MdPe1D560BhK3PkfbvEacv86vBGYo=; b=LtpLxFBAeJcPdHdBwgGbAVWIp0
	7NSrPVhQHSR4tccHl/8LcxxUT0wHWSJBxizXmi2okYx7Y2jiI4e4trYuI3hThW/3IG5RUyY/m1l39
	3gaRyuc2FdKTi2G655i7TYoLuVs2+9KOvGmWf+Rpmgrqc/DgfRujHWtalRte+1quEKtKl1KmMcB5k
	zDitDgEtuBXgbSlBk+SY8vDRTAbiJXhPZ5MHwIWFpw3l73ayjvwLQ5gBpkgdB6+45ZSBHQte8xhO9
	JOFFRuqop03yVFx5Uk/ooT6e37i94U3KBWnu2QRWn+uISUc+22nJvIrhsCwypG+MUFEez2k96kw4y
	mhh6yIBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpdP-0000000DzUT-2Tsz;
	Wed, 16 Dec 2026 14:05:35 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpdM-0000000DzQ7-0wDV
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 14:05:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 17A02C0728F;
	Wed, 16 Dec 2026 14:05:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D25E360887;
	Wed, 16 Dec 2026 14:05:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2A97C103C1D48;
	Wed, 16 Dec 2026 15:05:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429927; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mYr6LLbrSJ4tMS6qoBdyLIwt+oDvku9msMdjoXX0B7Q=;
	b=EUED4wQqMqycsTWcEso3k+CyRI2QokL6/IhhMEmkvcLZIEGOtqlrVtnQvmuU2CvQl7qAfD
	bDZpY+BJE9PDK9eewyoL616ihPghMahWiW2zrsuaR4/aZq3Z10ny7pwAvERmwsVZz3eTgT
	+cIJjijn0WjZ9t8njZeQBAjF3lXbYbQW8/QQJcdKTqYY/7Zax2fF0yoTKmEKOzaz88ZjFN
	F2jZtfUQInH1Lrz3VEt9N+c16sEDcLCooqV1dpi3R3xVi4vPYXF2IrcM96QCGz/yqkCcG+
	lZuq/p+9Kk5jf17OIO3M3tzeknhVzLxc3htPwUaDEux7/4YeXFx4392vm2VICw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>,  Frank Li <Frank.Li@kernel.org>,
  Jonathan Corbet <corbet@lwn.net>,  Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  dmaengine@vger.kernel.org,  linux-doc@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-arm-msm@vger.kernel.org,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 0/3] dmaengine: Add support for immediate commands
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
	(Nickolay Goppen's message of "Fri, 11 Dec 2026 00:13:05 +0300")
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:05:23 +0100
Message-ID: <871p7hb9ss.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060532_405547_FD25B703 
X-CRM114-Status: UNSURE (   7.49  )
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

SGksCgpPbiAxMS8xMi8yMDI2IGF0IDAwOjEzOjA1ICswMywgTmlja29sYXkgR29wcGVuIDxzZXRv
dGF1QG1haW5saW5pbmcub3JnPiB3cm90ZToKCj4gVGhlIElQQSB2Mi54IGJsb2NrLCBmb3VuZCBv
biBzb21lIG9sZGVyIFF1YWxjb21tIFNvQ3MsIHVzZXMgQkFNIERNQSB0bwo+IHNlbmQgYW5kIHJl
Y2VpdmUgcGFja2V0cyBmcm9tIHRoZSBBUC4gSXQgYWxzbyB1c2VzIEJBTSB0byByZWNlaXZlCj4g
Y29tbWFuZHMgZnJvbSB0aGUgQVAgKGFuZCBwb3NzaWJseSB0aGUgbW9kZW0pLiBUaGVzZSBjb21t
YW5kcyBhcmUKPiBlbmNvZGVkIGFzICJJbW1lZGlhdGUgQ29tbWFuZHMiLgoKSG93IHNob3VsZCB0
aGVzZSBwYXRjaGVzIGJlIGFwcGxpZWQ/IENhbiBJIHRha2UgdGhlIG10ZCBwYXRjaCBhbG9uZSBv
cgp3aWxsIGl0IGJyZWFrPyBJZiBJIGNhbm5vdCwgaG9wZWZ1bGx5IHRoZSBmaXJzdCBkbWEgcGF0
Y2ggY2FuIGJlIGFwcGxpZWQKdGhpcyBjeWNsZSwgb3RoZXJ3aXNlIEknbGwgbmVlZCBhbiBpbW11
dGFibGUgdGFnLgoKVGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBs
aXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRk
Lwo=
