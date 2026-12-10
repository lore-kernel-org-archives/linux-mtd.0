Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31FA606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 20:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F8QbJRgV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXRLtQtl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YtnPBgdeOv4HGQ8KL5tCzxFVKA1CPTq3u6OZm1jYka0=; b=F8QbJRgV3IfCLwGPJKcg+oQtXS
	1BvWBuxvYSln8s1dWSfXGg9jKvaRHj42D7BqO24fzYYzWv3kc8anIGuH06jAiJo0tn/VJ2feN1UEx
	BNkWXn/6Q3aj0sstdKIdSMVcDTL8l8+70fgukdgTzuEOAEZW+snH4IeLBWNF1+FrqDdtbwLSz/mtG
	oEr6/yryTVhjC35XCX9lUaqO4LmI4XximqcxXTJWvI2GHwiDl829PIB43m2llsZ3RkRN1mAijx4T3
	4B9Y3/iGvgLa5mAhlD/slP2NMbXioM0tdMPGD+9lLoaqe+tBw8VnpKr/U2czRWEgxba5ML43jGFsc
	+Vl/Pd+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl1G-0000000Ga1P-0ocM;
	Thu, 10 Dec 2026 20:45:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl1F-0000000Ga19-06wW
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 20:45:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5A3FD457A6
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 20:45:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40B711F00A17
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 20:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935536;
	bh=56D0pyGbYjr7quOss4BBfNN1VC2ZCKVTTiUlGmKz5Tc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GXRLtQtlXYdo5YJxsMK+Tc7D8MJIS4qW62UjkAlurIG7BD7cbFIc3vKMT3oWGLsBS
	 kGEqlIC6xAvqoAAwMMgG6MCmT17O4IFiwLyDUgby1xqbihaeWIUZ5+3wBmNiHBIs8X
	 8vodu+G2/YPT2YZmCyOIXT1qsX+6IFD/2Ea8KTOwhLXu85VrPOPDie6oT+JD7EoMjY
	 OxI++Hqp93WFE9L93G2SrqYWO6KbkxilM3HiVE0ilTGH6LwMUutmIRfcLOq+chWNfB
	 dvCSdk0AjcrS0O0zkwZ+JT1Gicu8XSkSqmnJOwVFxI3qWg1YQ1tqV/iMyFSdPPbldD
	 Dhmf55TQFMWzg==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so93782e87.0
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 12:45:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGxpChopaTUKUXEpMwcxVFB4ujuv9c+7HkkdExY0DI3tjXE2K0k/AnUFEik8TBhuvN+j/UY/rFBsBo=@lists.infradead.org
X-Gm-Message-State: AB4q+uEV26XYh6lEpONqWFJXE8i2v+lf1v4p4dk6eO3guZRPo3LVWfbT
	YQPPViWcQyxGS9U7rfcIVUGyQSj8ntFNsKV6jaIK0i4Tu9ZZS0EtIcydlwOmp3O58ghpV8maLvX
	Mzq4R+9HubBD3BDVNKvkynSfUHXpVWb4=
X-Received: by 2002:a05:6512:b94:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c50552ac61mr94724e87.22.1796935535028; Thu, 10 Dec 2026
 12:45:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210120417.2190495-1-lee@kernel.org> <20261210120417.2190495-10-lee@kernel.org>
In-Reply-To: <20261210120417.2190495-10-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 21:45:22 +0100
X-Gmail-Original-Message-ID: <CAD++jLnqC45UYJCWxH6VbJr-H-sG=QVeA49p=izJ2d4rUWQYbw@mail.gmail.com>
X-Gm-Features: Aa3M54rKjiSLoinqBZHE7EjQ5pQwog6Ts_yodaR2YTml0iMtG0tSkf1cIR3RvL0
Message-ID: <CAD++jLnqC45UYJCWxH6VbJr-H-sG=QVeA49p=izJ2d4rUWQYbw@mail.gmail.com>
Subject: Re: [PATCH v2 09/10] mtd: rawnand: fsmc: Remove unreachable DMA support
To: Lee Jones <lee@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Vipin Kumar <vipin.kumar@st.com>, 
	Boris Brezillon <bbrezillon@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org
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

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMTowNeKAr1BNIExlZSBKb25lcyA8bGVlQGtlcm5lbC5v
cmc+IHdyb3RlOgoKPiBTaW5jZSBjb21taXQgYTFiMWUxZDViZGZlICgibXRkOiBuYW5kOiBmc21j
OiBmaW5hbGx5IHJlbW92ZQo+IGZzbWNfbmFuZF9wbGF0Zm9ybV9kYXRhIiksIG5vdGhpbmcgYXNz
aWducyBob3N0LT5tb2RlLCBsZWF2aW5nIGl0Cj4gcGVybWFuZW50bHkgemVyby1pbml0aWFsaXNl
ZC4gIEJlY2F1c2UgVVNFX0RNQV9BQ0NFU1MgaXMgMSwgYWxsIERNQQo+IGNoYW5uZWwgYWxsb2Nh
dGlvbiwgdGVhcmRvd24sIGFuZCB0cmFuc2ZlciBwYXRocyAoaW5jbHVkaW5nIGRtYV94ZmVyKCkK
PiBhbmQgaXRzIGJ1Z2d5IHRpbWVvdXQgaGFuZGxpbmcpIGFyZSB1bnJlYWNoYWJsZSBkZWFkIGNv
ZGUuCj4KPiBSZW1vdmUgdGhlIHVudXNlZCBETUEgc3VwcG9ydCwgc3RydWN0IGZpZWxkcywgaGVs
cGVyIGZ1bmN0aW9ucywgYW5kCj4gaGVhZGVyIGluY2x1ZGVzLgo+Cj4gRml4ZXM6IGExYjFlMWQ1
YmRmZSAoIm10ZDogbmFuZDogZnNtYzogZmluYWxseSByZW1vdmUgZnNtY19uYW5kX3BsYXRmb3Jt
X2RhdGEiKQo+IENsb3NlczogaHR0cHM6Ly9zYXNoaWtvLmRldi8jL2J1Zy9saW51eC1kNmEzNzQ5
Ny01ZTE0LTRkNmUtOTNiZS1kNTkwMTdjODM3YzkKPiBTdWdnZXN0ZWQtYnk6IE1pcXVlbCBSYXlu
YWwgPG1pcXVlbC5yYXluYWxAYm9vdGxpbi5jb20+Cj4gU2lnbmVkLW9mZi1ieTogTGVlIEpvbmVz
IDxsZWVAa2VybmVsLm9yZz4KCkdvb2QgcmlkZGFuY2UsClJldmlld2VkLWJ5OiBMaW51cyBXYWxs
ZWlqIDxsaW51c3dAa2VybmVsLm9yZz4KCkkgdGhpbmsgdGhpcyBjYW4gYmUgZG9uZSBwcm9wZXJs
eSwgYnV0IGl0IGNhbiBjZXJ0YWlubHkgYmUgZG9uZSBiYXNlZCBvbgpnb29kIGRldmljZSB0cmVl
IHN1cHBvcnQgaW4gdGhhdCBjYXNlIGFuZCB0aGUgRlNNQyBiaW5kaW5ncyBhcmUKYSB0ZXh0Zmls
ZSBhbmQgZG9lcyBub3QgZXZlbiBpbmNsdWRlIERNQSBjaGFubmVscy4KCllvdXJzLApMaW51cyBX
YWxsZWlqCgpZb3VycywKTGludXMgV2FsbGVpagoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
