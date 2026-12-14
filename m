Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD3F606A6B0
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 10:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AMIxn0IO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rFqaZ6cM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RaTpV3M1mZXn4hoki4q4P9s6G1tjeU2zM5kwfznWssc=; b=AMIxn0IOc2sHoeEuHZL3mRopwo
	3UtXWSoZI+IGdC/BN5ZjqkdhS/P6mHlv4yNQgpjHmA23lXK6H/oBdWs6gh4JNGR43z9aUo9+42yJW
	tQttRd7yHX7xDl4A8cvS/EWL9m96MwlR3r0t5o+fYgSRO19I4npiIlSUSaC3Y7E1Q5FhUlwQIslTE
	6YiVA+L/bCW86GK/BYobCfgaC/CFYG6qUqZ1uqoEfqWWVyLYtIuhgnrcf4Ink6GKrouTeDNhKnr6/
	5fMTxy1c6Xsda8SQNCp3rTpgF9HEiXSKd7wqHMFY8rW0OYzXiatTqYVzRv9Bq3GUiNve/u0HRccjC
	WLOoLWiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Tb-000000078NR-0ouS;
	Mon, 14 Dec 2026 10:40:15 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3TX-000000078LE-43PL
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 10:40:13 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 47C38C0A2B3;
	Mon, 14 Dec 2026 10:40:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F0F5060223;
	Mon, 14 Dec 2026 10:40:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AFEB611ED2C68;
	Mon, 14 Dec 2026 11:40:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797244806; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zibnovdKZGnYV5b7ihw1y7xTK5LDzoYmuN5/8aSTqbU=;
	b=rFqaZ6cMuRrmmjuTA717aW7eMp4L0qIMZRosIutQLKR8/oX2+XiWIr5djV2FWXIsQKQpFD
	8Ou8G4Ob3CtAaFYDHmgE1rlpHXc2IFcbAiydnUw1H91sETyzKZJLyOP+uQxJy9mba4D5z9
	k66RuEvTsP0Jnn5gYBNS0G2MZS8jmlL+qtq6+iccyaZoEWLZAJzbZRlOaU1eH1sq3NUnDY
	z1yI/LSKjzV/csf56/5271s9XMYbDwlRbvhM4FaUba+M2q4JhfdnXAIKHWeLTyRALhv1a2
	3yjKG+ifflp9Nq7i0y1TRxN6+eUK3w/3H2vqUWbO4uZedwi9TnIqyUG9HxP2kA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Xinyu Wang" <xywang2018@pku.edu.cn>
Cc: "Richard Weinberger" <richard@nod.at>,  "Vignesh Raghavendra"
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,
  yuanfuxie@stu.pku.edu.cn
Subject: Re: [PATCH] mtd: nand: mtk-ecc: disable the IRQ before gating the
 clock
In-Reply-To: <7a9fd12a.412d4.1a26a6d9c34.Coremail.xywang2018@pku.edu.cn>
	(Xinyu Wang's message of "Sat, 12 Dec 2026 21:24:58 +0800
	(GMT+08:00)")
References: <7a9fd12a.412d4.1a26a6d9c34.Coremail.xywang2018@pku.edu.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 14 Dec 2026 11:39:59 +0100
Message-ID: <878q1sgn7k.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024012_159463_0EFD246C 
X-CRM114-Status: UNSURE (   4.60  )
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

T24gMTIvMTIvMjAyNiBhdCAyMToyNDo1OCArMDgsICJYaW55dSBXYW5nIiA8eHl3YW5nMjAxOEBw
a3UuZWR1LmNuPiB3cm90ZToKCj4gbXRrX2VjY19yZWxlYXNlKCkgZGlzYWJsZXMgdGhlIEVDQyBj
bG9jayB3aXRob3V0IGRpc2FibGluZyBvciBzeW5jaHJvbml6aW5nCj4gdGhlIGludGVycnVwdCB0
aGF0IHRoZSBFQ0MgcGxhdGZvcm0gZGV2aWNlIHJlcXVlc3RlZCBpbiBtdGtfZWNjX3Byb2JlKCku
Cj4gQSBwZW5kaW5nIEVDQyBpbnRlcnJ1cHQgZnJvbSB0aGUgbGFzdCBvcGVyYXRpb24gY2FuIHRo
ZXJlZm9yZSBydW4KPiBtdGtfZWNjX2lycSgpIGFmdGVyIHRoZSBjbG9jayBoYXMgYmVlbiBnYXRl
ZCBhbmQgcmVhZCB0aGUgRUNDIHJlZ2lzdGVycy4KClBsZWFzZSBncm91cCBhbGwgdGhlIGlkZW50
aWNhbCBjb250cmlidXRpb25zIGluIGEgc2luZ2xlIHBlci1zdWJzeXN0ZW0Kc2VyaWVzLgoKVGhh
bmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
