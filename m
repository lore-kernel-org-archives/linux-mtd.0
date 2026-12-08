Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E63606A687
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 08:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nyLTfsC1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yc78EOvB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ge39kt+LQ1NpLZxpYY5eFHY2j92rIkDsUkl3NnxW77w=; b=nyLTfsC1zrRPduh1smDrNacxKQ
	NH4/yKLXqVfwLNtfoiNfUw2ts5qLNgZ3DHcJ9HSj7oxFGwAEhxq6X5zACp/rdGAp0+3tEZbVDdSWz
	gfAMsF3EuwASbMbVs05k5J2VbF2CNSeasgn7aEyrQ+8Ff25xT2d+XGVAHaDuu+0bty6vq5Uf9q0xQ
	1W7WOlaPrSRj7b/HgCtKRVKQ+aknZTnE52ANky91/eOFPxAB71Ec8sa9rHl0bkJbTXOd9z3qksXZm
	5jg76Jm6shawoGxRSx7QYQWgNHOAPPf8GJSwQt6+sZys26GW0AL/mZFbhW1gTCIbn3TptSglImRJS
	ncxWgFWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqfv-00000008WS4-2pUr;
	Tue, 08 Dec 2026 08:35:51 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqfr-00000008WQT-26t3
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 08:35:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F08544E41903;
	Tue,  8 Dec 2026 08:35:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BD2D460259;
	Tue,  8 Dec 2026 08:35:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 19AA111EA0A2C;
	Tue, 08 Dec 2026 09:35:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796718940; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WmECYV1g1O1+meplEOoHBxmHPaQQ8WFc9vpHagLpSmc=;
	b=Yc78EOvBvYs6DUKzXAQ61Udi7gQ7uF5yHRG67Ul7aC0qsohZ4kURAonBMHGv+yzGSx+Kxg
	46pqwChOPSrXiYxWMPMnYMoG1wAOJ/vCmgjJAj0wFS1lC4VXDYBZV4/ak5l7GPSf+8nx+Y
	ufvhfRWJ6dxRrkOCzbPngP98fed6dkd6AxhKk7S1QpVYYnTFbVZJyLnW0DHtIH2WMhxxB8
	JtMPB7PbiWhctguItOLL7I8504j/qRfkw//2OIUph2VxRPXgIhDslL6feGhj4o517zOycm
	ScdwZydxJFb2BKfRoR3rl3tCaeLs21eMeJHYAeEZjV/5iSgWOdJBiFiRrVnAbQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>,  Frank Li <Frank.Li@kernel.org>,
  Jonathan Corbet <corbet@lwn.net>,  Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  dmaengine@vger.kernel.org,  linux-doc@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-arm-msm@vger.kernel.org,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dmaengine: bam_dma: Move control-word flags out
 of the generic API
In-Reply-To: <20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
	(Nickolay Goppen's message of "Mon, 07 Dec 2026 14:27:50 +0300")
References: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
	<20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 09:35:36 +0100
Message-ID: <87bj6w9nl3.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_003547_679198_8774AF26 
X-CRM114-Status: UNSURE (   5.49  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgo+ICBkcml2ZXJzL210ZC9uYW5kL3FwaWNfY29tbW9uLmMgICAgICAgICAgICAgICAg
ICB8ICA1ICsrKy0tCgpUaGUgZHJpdmVyIGhhcyByZWNlaXZlZCBxdWl0ZSBhIGZldyBjaGFuZ2Vz
IHRoaXMgY3ljbGUgYWxyZWFkeSwgY2FuIHlvdQpwbGVhc2Ugc3BsaXQgdGhlIGNvbW1pdCBzbyB0
aGF0IHRoZSBtdGQgY2hhbmdlcyBjb21lIGluIG9uZSByZWxlYXNlCmxhdGVyPwoKVGhhbmtzLApN
aXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
