Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206B4606A33C
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 00:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xba/m//y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/YySyl2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dGskYEAE3pjD4AjbSAz+mx9SH/1AlEiwAcS01MvS36k=; b=Xba/m//yBl2uE35M14adS85gqG
	jgWD764RHE/BA+xjHnuaj5KZ/PiQhqlob+NCYyT0itR68ev7XXnaAcwNh0gK6V56hZwlPb1fUxgkZ
	n4xpmRUVF4a0xweBU7G1OvPd/m+wWKRx2VF8SF/DBjNXziRUFtYzpSmvmNQS+v7CRZm7hWBHR5YyD
	R33OqGy9nz57hqVX9UuafqN1FQRXLYYNlNzbS93gl/LtwlR8rrqjkz/7aefYG3jWqpcNEgN8DXpK8
	j4rAPrZiKb1Wrm7AyFg+6uVXVa7srnZcicvZ5B0WonQhd24A5KcerFTIoaskxxNMW1muG+EHd83Dp
	edTWSWdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoy2-00000002erl-2VCd;
	Mon, 30 Nov 2026 00:10:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoy1-00000002erd-3T5A
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 00:10:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A8EE44856
	for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 00:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2707E1F00927
	for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 00:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997400;
	bh=4GWhJY/PxIamlI1HZ3Arip3kLsDzMJpo15xqNozbozQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W/YySyl2Jwzr3McK4+uUzGNWIEKPZZyG5yzKn5cPNPcDXVSu3hGIFp1PLaLAv81Fg
	 SCP8WicUGvdkE56wz1AoknUx7ttdnF0lUTDiMNWPO5Bxb6jrX84/CHrzWJAhaLit18
	 yUoiRk4ZsN7fIF0hMVYWrqf6xqEte+c58FHryT8LHUf5UHtf43DlqxHKsrxD1jDlrF
	 KBYHhCdYmkdzAsCu8OY2/K5t5jKySTg1fFwJTf7c/z3LwTGtxL2RfWtwlJXyKqRe0X
	 4MEKwTC33uOdZEpsaml5tdzPZFTENQxeX0pL6SP3Lp32yxB6+Eikz4m4hYY0hB4x7C
	 T9QC1N2ogYgAw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso5180401e87.3
        for <linux-mtd@lists.infradead.org>; Sun, 29 Nov 2026 16:10:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE7M+23W9F0j477WpWPTXquOJ0Y4Ogk3aq3/L7JO1iAC8/iLfmkzqxWgI2zfCOG6lKOXMAVlj6JmSM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8MozjIqrh0dyayRb+yPyHAPS9eMrvVqD5g9ZS/jpqH78oJeSLn
	kkY1Tjp+kPX1fomkhuLHCAsWeFBx1wk2sXJwpbYojBCS80suk74PXTTwSuQaaOaRDw7y5agGlsk
	ULufJmObJerR6zakdW41JEhUFQGZEuNA=
X-Received: by 2002:a05:6512:2312:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c1bc7cf9d7mr8534574e87.24.1795997398733; Sun, 29 Nov 2026
 16:09:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117214141.3826637-1-orgads@gmail.com>
In-Reply-To: <20261117214141.3826637-1-orgads@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:09:46 +0100
X-Gmail-Original-Message-ID: <CAD++jLm9jg80-W+OFZwEwzG289mS+s-_MbVy+DqBFDqCwWbibg@mail.gmail.com>
X-Gm-Features: Aa3M54pAkBBNJFhqi4D392X6gKmfc5E-NNPr0K8s288KqTJNnYYr-hVGvNeHCz4
Message-ID: <CAD++jLm9jg80-W+OFZwEwzG289mS+s-_MbVy+DqBFDqCwWbibg@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] mtd: point() for cfi_cmdset_0002, on simple maps only
To: Orgad Shaneh <orgads@gmail.com>
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	tsbogend@alpha.franken.de, linux-mtd@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, kaloz@kernel.org, 
	ulli.kroll@googlemail.com, john@phrozen.org, nico@fluxnic.net, 
	dwmw2@infradead.org, corbet@lwn.net, linux-doc@vger.kernel.org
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMTcsIDIwMjYgYXQgMTA6NDHigK9QTSBPcmdhZCBTaGFuZWggPG9yZ2Fkc0Bn
bWFpbC5jb20+IHdyb3RlOgoKPiBqZmZzMiBzY2FucyBhIGZsYXNoIGluIHBsYWNlIHRocm91Z2gg
bXRkX3BvaW50KCkgd2hlbiB0aGUgY2hpcCBkcml2ZXIKPiBvZmZlcnMgaXQsIGFuZCBjb3BpZXMg
ZXZlcnkgdXNlZCBlcmFzZWJsb2NrIG90aGVyd2lzZS4gY2ZpX2NtZHNldF8wMDAyCj4gaGFzIG5v
IHBvaW50KCksIHNvIGFuIE9jdGVvbiBDTjY2MzUgYm9hcmQgd2l0aCBhIDEwMCBNQiBqZmZzMgo+
IHBhcnRpdGlvbiBvbiBhbiA4LWJpdCBNMjlFVyBzcGVuZHMgMTUtMzAgcyBtb3VudGluZyBpdCBh
dCBldmVyeSBib290Lgo+Cj4gMS80IGxldHMgcG9pbnQoKSB0aHJvdWdoIG9ubHkgZm9yIG1hcHMg
cmVhZCB0aHJvdWdoIHRoZSBzaW1wbGUKPiBhY2Nlc3NvcnM7IGNmaV9jbWRzZXRfMDAwMSwgbHBk
ZHIsIG1hcF9yYW0gYW5kIG1hcF9yb20gcG9pbnQgdG9kYXkgYXQKPiBtYXBzIHdob3NlIG93biBh
Y2Nlc3NvcnMgc3dhcCBieXRlcywgc3dpdGNoIHBpbnMgb3IgbG9jayB0aGUgYnVzLgo+IDIvNCBh
ZGRzIHBvaW50KCkgdG8gY2ZpX2NtZHNldF8wMDAyIGJlaGluZCB0aGF0IGdhdGUuCj4gMy80IGdp
dmVzIGVhY2ggT2N0ZW9uIGZsYXNoIGRldmljZSBpdHMgb3duIG1hcC4KPiA0LzQgbGV0cyB0aGF0
IG1hcCB1c2UgdGhlIHNpbXBsZSBhY2Nlc3NvcnMgd2hlbiBubyBlTU1DIHNoYXJlcyB0aGUKPiBi
b290IGJ1cy4gMy80IGFuZCA0LzQgYnVpbGQgYWxvbmUsIGJ1dCA0LzQgb25seSBwYXlzIG9mZiB3
aXRoIDEvNCBhbmQKPiAyLzQsIHNvIHRha2luZyBhbGwgZm91ciB0aHJvdWdoIG10ZCB3aXRoIGFu
IGFjayBmcm9tIFRob21hcyBzZWVtcwo+IHNpbXBsZXN0LgoKSSBndWVzcyBJIHNob3VsZCB0ZXN0
IHRoaXMgb24gdGhlIGl4cDR4eCBidXQgZG9uJ3QgaGF2ZSB0aW1lIHJpZ2h0Cm5vdywgdGhlIHBh
dGNoZXMgc2VlbSBzb3VuZCBzbzoKQWNrZWQtYnk6IExpbnVzIFdhbGxlaWogPGxpbnVzd0BrZXJu
ZWwub3JnPgoKWW91cnMsCkxpbnVzIFdhbGxlaWoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5n
IGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1t
dGQvCg==
