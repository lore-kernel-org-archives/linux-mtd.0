Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A112606A31D
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 15:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXoFSpVI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U6Svcfw4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q1zI8mRdindDJPnYmkiNjykxg+Lve+/Axjt3L6Y9kgk=; b=WXoFSpVI0g44gJoWu36QaXhq1E
	FNFZvJT44s9Wo2T7iUYtrrHsDObEIKalMFp8NmffvbONEEswdjRmqhf4r8FDzKghnnRf5A7Hiax4t
	/4/LjOKrMcIYsbcU1XoWYgzA2twbkJ+6mNnYJI9u8P/JGhJ7IQ183louE2vQB/UWezp34qRnK+YpA
	7tr5Ht9Hj//FwcqHdrePZv+VgtlrNYOWdbUUNvESOarYI345qVztKWnUoudThYzRKoCFcDfuDYYcn
	gS8XptmzNdzhfNKQZjUjSX8/ZpBi88Z0fma+U9A1zK7CSCbN2bVBmzRKH+gDH7ZQ7fvIM+ghkK2pP
	hemHWNsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqdU-0000000E91K-19wl;
	Wed, 16 Dec 2026 15:09:44 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqdP-0000000E8zz-27FH
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 15:09:42 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 05E031A1AE1;
	Wed, 16 Dec 2026 15:09:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3D7D60887;
	Wed, 16 Dec 2026 15:09:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA936103C1F43;
	Wed, 16 Dec 2026 16:09:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797433776; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9bqJupmuQTASs8Sa6dY9627Q4Yoyu43eV7jM6IoGOPk=;
	b=U6Svcfw4HjWKQZnN682BdTk2Nnq+7adAvP10ZsjCUebKBeDZSvcAj13Oke0y7UZ8ukouK3
	IyCJlLW6YcQ1BSVa7jlLUVC5KljGxiED//xwI09E7om5c6bXXOPIhH+8HJRbw3rzzvACNW
	rH2EU3GXWIAuqBYuBR5oGNhAOgdX4OyxSxaPU2qBBYM7tZ7OqDLI33pt8FQ5AliOY7HmUY
	GxlKfbPJLDQtCIC2F+d/V3zNDp1r4sSChKrirCL0bfME/urjZ9NJcb94L0KyWvPxhvcwVy
	UfJh0KrdjisAhiMz3k7CZshNuH9MkaiWsyjcZeyscYQIQ+6f1H2CG7q6krLaPA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Teng Wu <gigadevice2025@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Tudor Ambarus <tudor.ambarus@linaro.org>,
  teng.wu@gigadevice.com
Subject: Re: [PATCH 3/3] mtd: spinand: gigadevice: place GD5F1GM9 entries
 before GD5F1GM7
In-Reply-To: <ayD9v6FulR6A3dXo@gigadevice> (Teng Wu's message of "Tue, 15 Dec
	2026 16:43:43 +0800")
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
	<ayD9v6FulR6A3dXo@gigadevice>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 16:09:32 +0100
Message-ID: <87o6al8doz.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_070940_798235_8E738650 
X-CRM114-Status: UNSURE (   7.58  )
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

SGkgVGVuZywKCk9uIDE1LzEyLzIwMjYgYXQgMTY6NDM6NDMgKzA4LCBUZW5nIFd1IDxnaWdhZGV2
aWNlMjAyNUBnbWFpbC5jb20+IHdyb3RlOgoKPiBHRDVGMUdNNyB1c2VzIGEgMS1ieXRlIGRldmlj
ZSBJRCAoMHg5MSAvIDB4ODEpLCB3aGVyZWFzIEdENUYxR005IHVzZXMgYQo+IDItYnl0ZSBkZXZp
Y2UgSUQgc2hhcmluZyB0aGUgc2FtZSBmaXJzdCBieXRlICgweDkxIDB4MDEgLyAweDgxIDB4MDEp
Lgo+IEJlY2F1c2Ugc3BpbmFuZF9tYXRjaF9hbmRfaW5pdCgpIG1hdGNoZXMgdGFibGUgZW50cmll
cyBpbiBvcmRlciB1c2luZwo+IGVhY2ggZW50cnkncyBkZXZpZCBsZW5ndGgsIEdENUYxR003IHNo
YWRvd2VkIEdENUYxR005IGFuZCBwcmV2ZW50ZWQKPiBjb250aW51b3VzIHJlYWQgZnJvbSBiZWlu
ZyBlbmFibGVkLgo+Cj4gTW92ZSBHRDVGMUdNOVVFeHhHIGFuZCBHRDVGMUdNOVJFeHhHIGJlZm9y
ZSBHRDVGMUdNN1VFeHhHIHNvIHRoZSBsb25nZXIKPiAyLWJ5dGUgSURzIGFyZSBtYXRjaGVkIGZp
cnN0LgoKQ2FuIHlvdSBwbGVhc2UgYWRkIGEgY29tbWVudCB0byB0aGUgdGFibGUgc3BlY2lmeWlu
ZyB0aGlzPyBKdXN0IGEgb25lCmxpbmVyIGluZGljYXRpbmcgd2h5IHRoZSBvcmRlciBtYXR0ZXJz
LgoKVGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
