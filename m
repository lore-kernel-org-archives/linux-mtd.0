Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD78606A687
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 14:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tr6QjThh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ef39DCrO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EPMVkBV8QbzEWFhsu+eb1w7FFg8NxpvPwW13MtqUUOQ=; b=Tr6QjThh0o6equUil6Md6ZuJb6
	4Rwzxg9FEbflOvAu+FYg7HUkARXjKt0RjQmGbZbT7LcyxxQoGmpihOolUpCe/Gky0Ckd56QlzPewi
	xnsAV5fdr62OSovBX6NNV4z1dE3twM/1C7l6vOajVnXfTPh05adbJqQjQ559mLq2mXmkZhOslJ549
	KCm+adz+AIlDHG2ZVb7CciHu8K9Lr8pTa7D0NPsaUhXdHcdjexEMYdxTKOsYJg3LZWa85zewal1+o
	RVTCcxAob/lvE/TSLlqsyxgogZ9a5/W43aqqrL8KWicNMpJUUVmDI6iiZ9AFZGHfMiH59Si23JEFN
	+lkis/Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIqi-0000000CJiN-4B7n;
	Wed, 09 Dec 2026 14:40:52 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIqg-0000000CJg2-2ZZO
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 14:40:51 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AF5471A19E9;
	Wed,  9 Dec 2026 14:40:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 75D4D601DE;
	Wed,  9 Dec 2026 14:40:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4093511ED1A17;
	Wed, 09 Dec 2026 15:40:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796827247; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GiixmWIrTwLHpSyJKKxrpcG412E+mbZggq47nz+txpo=;
	b=ef39DCrOeQF2PoXuvZ1KJcDVPe37/RXD+KHEHxMX4teqo/qf55vlNbIc9p46c9ust+eaUy
	ePDFnJXgE1nWpYGdV2WrPBGe6+hslqV6d5VQfBqpZVTlWpgvE+4pDTMBViwV+7yTJ0aTU2
	PKBAlNr+kJ4XqPwFES2kh8+FEuKkedbBIwI2Odi3CrFGGQWgTBPjgjqlxaFsofMg5rICdq
	LWO8MGSYPc8gDtQneYqnI2dlwVtXvMkerjwal0RW8lr/Rg4rFgVwSSJ1uIh/RQGg3VrFkl
	asCYn57B2Yl+4Hvgzgq2wJnoa5lvA1os38BMojDDw3ro9t6G2U9MB1FhAT/zYg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Takahiro Kuwano <takahiro.kuwano@infineon.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Alvin Zhou <alvinzhou@mxic.com.tw>,  Cheng Ming Lin
 <chengminglin@mxic.com.tw>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] mtd: spi-nor: macronix: Improve general support
In-Reply-To: <20261208070627.3238067-1-ericyunlinchiang@gmail.com> (Eric Yun
	Lin Chiang's message of "Tue, 8 Dec 2026 15:06:27 +0800")
References: <20261126-macronix-upstreaming-spi-nor-cleanup-v2-0-672a59abed62@bootlin.com>
	<20261208070627.3238067-1-ericyunlinchiang@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 09 Dec 2026 15:40:43 +0100
Message-ID: <871p7q34b8.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_064050_795006_96F00CD5 
X-CRM114-Status: UNSURE (   4.28  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRXJpYywKCj4gVGVzdGVkLWJ5OiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hp
YW5nQGdtYWlsLmNvbT4gIyBwYXRjaAo+IDMvNCwgTVg2NkwxRzQ1RyByZWFkIHBhdGgKCkdyZWF0
ISBUaGFua3MgYSBsb3QgZm9yIHRoZSBmZWVkYmFjaywgbXVjaCBhcHByZWNpYXRlZC4KCk1pcXXD
qGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
