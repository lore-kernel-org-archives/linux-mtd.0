Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA09A606A325
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 21:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lHLB5aZc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzkrYhVx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t1Q5xWQY/S8JOhpGIYCFXlxZg5DrNBFZPCVoX4wGQJ8=; b=lHLB5aZc8mxWsIL0dCqXXTuSkA
	4S37Qq1SihSUXagUv0Sz5DjPWX9XchA/sm0X1klc8+GLfj/F+j9YFyrf/MPAPZaOHKOZ6ZC/iAl4n
	Vix+y8b2qWaf5+sMmOhVwoBp+pcJKT0saShJAcYjisRFdDvpxL1xqEmGB1FzXsyfbEEf4rADRCDVh
	Ku91MipB9wwYPcyV6cFg13nhMImohYDiFe3zlBkMUfUde6uOCFgYSroy1p/5iW3MPxdgUjWR11tPq
	PjXqKggNDL+DMAwWJnVXqmwTXqQFrFn/eE1lFJzeKc102wPet8y5uzd9XrESqKRfZJSlTo+X6fuf/
	xGMkQR7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblQk-0000000GekT-288F;
	Thu, 10 Dec 2026 21:11:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblQi-0000000GekM-3LDI
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 21:11:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C29545A03
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 21:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6757D1F00A10
	for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 21:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937116;
	bh=lFnScWIkmFyZ3hjVu41izKo2Sy9DfRbZiVpYLLL6FSA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SzkrYhVxpssaqGX7vmPip6UI7RFdkWbJV5Hh6hKMowNlJcM7K0/sCpQHUdtMP53Nf
	 487MJs2o13tHqbPVZWe+OtcgWKUOYCjcT1oQQCJ7Q1hpjYBjT3VeqEl50wqwCEcgc7
	 F3RGPYMteVgrvgTAPqSC4NLy+ZzwB+OZ4upbKv0+JqjQlhS4vgsQ+uq4jS0rt/dD+R
	 jWUDznR07W/D/cn4CmLHZCK/tt03bIHCq/aiidJuyqPubW7wstbQiHGsx8H7tfbv+V
	 SI1iKndM1dnAGfdeRq7NFEml00A8z2vtjoAPoz/boBXLH5pYb1uVM4PDAqr+7axU1s
	 GZumhA7b99TbQ==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso142991e87.0
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 13:11:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFSQgmGPD3vtd8uYx4x0AblodyQgW49UvbkYkz2fp5Yl/Q1eh2lCcrIr+auLnZavUAXQU5UJHmTHHo=@lists.infradead.org
X-Gm-Message-State: AB4q+uGMu4uc9MhYwagYVP8Exm/lTLfyV5d7v6W6psgWL993qrDZE5Zk
	lhcqLFURknv0cH5yFGf3/dMx+riRT5Sh9aa9OoM9HtLAbpfObrBRkSW8i3B0tBVnF6i2E95GlIF
	qV9iLcaDgfxPdyjEXesIBgZq3UAA1aFw=
X-Received: by 2002:a05:6512:4017:b0:5c3:b25f:2c36 with SMTP id
 2adb3069b0e04-5c50556281dmr91408e87.66.1796937115221; Thu, 10 Dec 2026
 13:11:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn> <20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
In-Reply-To: <20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:11:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
X-Gm-Features: Aa3M54q3VSuQZaiup1NHuVfsqj8dOnxSnALGIWwgfuZI6JDg5Z4bqGr3x5LayDg
Message-ID: <CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
Subject: Re: [PATCH 4/4] mtd: parsers: redboot: avoid NULL dereference for an
 empty FIS table
To: shao.mingyin@zte.com.cn
Cc: miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, 
	linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, pengpeng@iscas.ac.cn, fthain@linux-m68k.org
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

T24gTW9uLCBEZWMgNywgMjAyNiBhdCAzOjMz4oCvUE0gPHNoYW8ubWluZ3lpbkB6dGUuY29tLmNu
PiB3cm90ZToKCj4gRnJvbTogU2hhbyBNaW5neWluIDxzaGFvLm1pbmd5aW5AenRlLmNvbS5jbj4K
Pgo+IFdoZW4gQ09ORklHX01URF9SRURCT09UX1BBUlRTX1VOQUxMT0NBVEVEIGlzIGVuYWJsZWQs
Cj4gcGFyc2VfcmVkYm9vdF9wYXJ0aXRpb25zKCkgZGVyZWZlcmVuY2VzIHRoZSBoZWFkIG9mIHRo
ZSBwYXJzZWQgaW1hZ2UgbGlzdAo+IHRvIGFkZCB0aGUgbGVhZGluZyB1bmFsbG9jYXRlZCBwYXJ0
aXRpb24uICBUaGUgbGlzdCBpcyBlbXB0eSB3aGVuIHRoZSBGSVMKPiBkaXJlY3RvcnkgZW50cnkg
aXMgcHJlc2VudCBidXQgdGhlIGZpcnN0IHNsb3Qgb2YgdGhlIHRhYmxlIGlzIHRoZQo+IDB4ZmYs
MHhmZiBlbmQtb2YtdGFibGUgbWFya2VyLCBzbyBmbCBpcyBOVUxMIGFuZCB0aGUgZGVyZWZlcmVu
Y2UgZmF1bHRzCj4gZHVyaW5nIGJvb3QuCj4KPiBSZXBvcnQgbm8gcGFydGl0aW9ucyBmb3IgYW4g
ZW1wdHkgdGFibGUgaW5zdGVhZCBvZiBkZXJlZmVyZW5jaW5nIHRoZQo+IGxpc3QuCj4KPiBGaXhl
czogMWRhMTc3ZTRjM2Y0ICgiTGludXgtMi42LjEyLXJjMiIpCj4gQ2M6IHN0YWJsZUB2Z2VyLmtl
cm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBTaGFvIE1pbmd5aW4gPHNoYW8ubWluZ3lpbkB6dGUu
Y29tLmNuPgoKVGhhbmtzIGZvciBmaXhpbmcgdGhpcyBTaGFvIQpSZXZpZXdlZC1ieTogTGludXMg
V2FsbGVpaiA8bGludXN3QGtlcm5lbC5vcmc+CgpZb3VycywKTGludXMgV2FsbGVpagoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
