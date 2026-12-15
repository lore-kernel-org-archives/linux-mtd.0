Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69818606A31D
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 08:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zTlo0M3I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmZpZeG5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MvaPxNDZQ8SSXi1EPYo48eCgGI+pGqUuoBdkch7gvak=; b=zTlo0M3IiBkMlqb7mkFNux2pBk
	/diSaYPmmwrO6VlvDhYuuEOj6qmJre1QzgLjiBEa36c7480PjVsM0M7/BQM/D6Zjm80O87q6P6hEx
	Zmi0zaKMpOS5yHHXLFUYGCLJajCUfJl90P1TIRuf47j+kJ0kZeF336xfLu+4vvIilWeey3ZLP1Q4v
	OYrn4liDh4CG4aznps+KkzS0f1IWldsBD642d+Xg63pAzT2sZ4430UyJlUhjXCMIPoZLRMDVmT8P/
	4L0GXxFYVDmp0eLiTz5K7DBSmePssXcIcYCl5FW1H1ItfmtlzkrIdFgiIER0jC6N5JPQWpZvTzgo4
	fYNCZPfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOHb-00000009xK5-3cL8;
	Tue, 15 Dec 2026 08:53:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOHb-00000009xJj-0c7K
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 08:53:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B5076141B;
	Tue, 15 Dec 2026 08:53:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22931F00936;
	Tue, 15 Dec 2026 08:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324793;
	bh=jT5tcWMpWkJJcJqQj2MfJPBcc18UDv3H6qdNtjwWYQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PmZpZeG5Cr0DWsoJmypy3uTXEbPfUkJioKg6KmP16xBJ4XHeC8HtXBzSdvMAgNYkl
	 Bs8JL98futrqNAYWGypN3k1FVjQOafG376/Wg3/ekTPCCvRPlsJ6k4Ygu4uleBU8ch
	 PMVnziETXgmHm6aC2oZUmDv/vrsTngZlgfs5B2jC3j1LH/ePa46oh5FZHQ2LGk2l2Q
	 P0YETlM/zyLhR+K+RjQAgZ4BqghGvxC0267dxqr7o6t2zsv3Zqv2zVgn2wtsJ6nGvf
	 GY4snuLSFXBSxBGefaDHANzDrvLMv0TrUH5QC3QZr0M3bTt/Xh/IXKf5sGfelpxw9H
	 kd9VOONEQ+qyg==
Message-ID: <sashiko-outbox-270244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] mtd: spinand: gigadevice: place GD5F1GM9 entries
 before GD5F1GM7
To: "Teng Wu" <gigadevice2025@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, "Tudor Ambarus" <tudor.ambarus@linaro.org>, teng.wu@gigadevice.com
In-Reply-To: <ayD9v6FulR6A3dXo@gigadevice>
References: <919d62a832ad49a38ebc6bff4fb469e0@gmail.com>
 <ayD9v6FulR6A3dXo@gigadevice>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:53:13 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gbXRkOiBzcGluYW5kOiBGaXhl
cyB0YWcgY2l0ZXMgNDliOTI1NDIxNzA0IGluc3RlYWQgb2YKICBmZGZiMDQwZDBiYzUKLS0KCmNv
bW1pdCAwZGM0MWZkYzRiNzU2Mzk3MTIxN2E1MTNiMzZhNWM5OTliNjUyNzVmCkF1dGhvcjogVGVu
ZyBXdSA8Z2lnYWRldmljZTIwMjVAZ21haWwuY29tPgoKPiBtdGQ6IHNwaW5hbmQ6IGdpZ2FkZXZp
Y2U6IHBsYWNlIEdENUYxR005IGVudHJpZXMgYmVmb3JlIEdENUYxR003Cj4KPiBHRDVGMUdNNyB1
c2VzIGEgMS1ieXRlIGRldmljZSBJRCAoMHg5MSAvIDB4ODEpLCB3aGVyZWFzIEdENUYxR005IHVz
ZXMgYQo+IDItYnl0ZSBkZXZpY2UgSUQgc2hhcmluZyB0aGUgc2FtZSBmaXJzdCBieXRlICgweDkx
IDB4MDEgLyAweDgxIDB4MDEpLgo+IEJlY2F1c2Ugc3BpbmFuZF9tYXRjaF9hbmRfaW5pdCgpIG1h
dGNoZXMgdGFibGUgZW50cmllcyBpbiBvcmRlciB1c2luZwo+IGVhY2ggZW50cnkncyBkZXZpZCBs
ZW5ndGgsIEdENUYxR003IHNoYWRvd2VkIEdENUYxR005IGFuZCBwcmV2ZW50ZWQKPiBjb250aW51
b3VzIHJlYWQgZnJvbSBiZWluZyBlbmFibGVkLgo+Cj4gTW92ZSBHRDVGMUdNOVVFeHhHIGFuZCBH
RDVGMUdNOVJFeHhHIGJlZm9yZSBHRDVGMUdNN1VFeHhHIHNvIHRoZSBsb25nZXIKPiAyLWJ5dGUg
SURzIGFyZSBtYXRjaGVkIGZpcnN0Lgo+Cj4gRml4ZXM6IDQ5YjkyNTQyMTcwNCAoIm10ZDogc3Bp
bmFuZDogZ2lnYWRldmljZTogQWRkIGNvbnRpbnVvdXMgcmVhZCBzdXBwb3J0IikKPiBTaWduZWQt
b2ZmLWJ5OiBUZW5nIFd1IDxnaWdhZGV2aWNlMjAyNUBnbWFpbC5jb20+CgpbU2V2ZXJpdHk6IExv
d10KU2hvdWxkIHRoZSBGaXhlcyB0YWcgcG9pbnQgdG8gZmRmYjA0MGQwYmM1ICgibXRkOiBzcGlu
YW5kOiBnaWdhZGV2aWNlOiBBZGQKc3VwcG9ydCBmb3IgR0Q1RjFHTTkgY2hpcHMiKSBpbnN0ZWFk
IG9mIDQ5YjkyNTQyMTcwNCAoIm10ZDogc3BpbmFuZDoKZ2lnYWRldmljZTogQWRkIGNvbnRpbnVv
dXMgcmVhZCBzdXBwb3J0Iik/CgpUaGUgR0Q1RjFHTTkgZW50cmllcyB3ZXJlIGFwcGVuZGVkIGFm
dGVyIEdENUYxR003IGluCmdpZ2FkZXZpY2Vfc3BpbmFuZF90YWJsZVtdIHdoZW4gY2hpcCBzdXBw
b3J0IHdhcyBmaXJzdCBhZGRlZCwgc28gdGhleSB3ZXJlCnNoYWRvd2VkIGZyb20gdGhlIHN0YXJ0
IHdoaWxlIHRoZSBjb250aW51b3VzIHJlYWQgY29tbWl0IG9ubHkgZWRpdGVkIHRoZW0gaW4KcGxh
Y2UuICBDaXRpbmcgdGhlIHdyb25nIGNvbW1pdCBjYW4gbWlzZGlyZWN0IHN0YWJsZSBiYWNrcG9y
dCBzZWxlY3Rpb24uCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzkxOWQ2MmE4MzJhZDQ5YTM4ZWJjNmJmZjRmYjQ2OWUwQGdtYWlsLmNvbT9w
YXJ0PTMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
