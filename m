Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8565D606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vyfMwt5V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YIPotvnl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xu+giDCjPMMBY8uKnd7vaYH0yZyz7LEwHB53KXV0O7g=; b=vyfMwt5V1f+Rz93fUQ0zCujsqF
	Z4Iey2FFgeZb12wAzpYAQJi2AmRMeu/6PAdQ6VzASTqeR4M/WiyEuaLHB4msR4BpGtLRGJ1Edpoed
	9bPUSFQQQ4rulSSrhgYwwOVqd//sxW9YjQ5nZU2txYh8WxgmhfTMYJRlEY68Dx/Z79TkjNPta+B32
	Zo8v86AvpgiPVIoGl8m8cS+oERXOwiocVKPspDF99EiS9jfP6xKS6KW+p+qLEUH9FW0mOTt9gV20B
	g6Zh+UwjPq0lpyhUD+10v7ImGMAWKQrBrrRAGHIDR9qid8l86FJ667oCO0xSDEUhMSUtSGF0DHNgF
	ZR/9fVow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Lu-0000000GVg6-1pVQ;
	Thu, 17 Dec 2026 11:08:50 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9Lr-0000000GVfQ-2gLF
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:08:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CBB441A1AF4;
	Thu, 17 Dec 2026 11:08:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 970F2604ED;
	Thu, 17 Dec 2026 11:08:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD8A0103C1DBC;
	Thu, 17 Dec 2026 12:08:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505723; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2mkSYyjf5eMH9Q9BOrokDoo7R8Bx+NPWacmJJxEWTOM=;
	b=YIPotvnlwF1RVgGlb3ElgYq+l/KUu+PSnENzolGBvwJ1QhwvqWxVCGaE2fDxn0V4c/lK8R
	ZbRPy5f9vQfzoLeVZlPZDrrisWPWZKbcx7X0U5deNIKfq+zCK7U0b25XbNHad+/mCA+EMk
	I+ZXBE+Tr2S29Kfvmq313LKqbNfO+CDLgSCucFKwtygtjghv7Nz4E/dlcrr6bkxbIopPUR
	aasSqinfMhQR41QTAg1EQGnqDLHTTT5zKPRKcHsuoIxALNp5gYVLzr+d5hbcj9bsKwIVDZ
	KtYdN2elIeK/w5FTBLh280J3fhEjnwDixPA0QUtHW7yqp4Xxlz1jTLjzAkonIg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Linus Walleij <linusw@kernel.org>
Cc: shao.mingyin@zte.com.cn,  richard@nod.at,  vigneshr@ti.com,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org,  pengpeng@iscas.ac.cn,  fthain@linux-m68k.org
Subject: Re: [PATCH 4/4] mtd: parsers: redboot: avoid NULL dereference for
 an empty FIS table
In-Reply-To: <CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
	(Linus Walleij's message of "Thu, 10 Dec 2026 22:11:42 +0100")
References: <20261207223258926oB4WQHOpqHfx3OoF5FHCW@zte.com.cn>
	<20261207223308118bRGC9GnlHONX7K5EDzR--@zte.com.cn>
	<CAD++jLne=t6Off3pj5SoWNsdsoYcMZihHvhNFdduYY59Ci3Y8w@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 12:08:34 +0100
Message-ID: <878q1of9l9.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_030847_816118_6E15C99A 
X-CRM114-Status: UNSURE (   5.24  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gTGludXMsCgo+PiBGaXhlczogMWRhMTc3ZTRjM2Y0ICgiTGludXgtMi42LjEyLXJjMiIp
Cj4+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4+IFNpZ25lZC1vZmYtYnk6IFNoYW8gTWlu
Z3lpbiA8c2hhby5taW5neWluQHp0ZS5jb20uY24+Cj4KPiBUaGFua3MgZm9yIGZpeGluZyB0aGlz
IFNoYW8hCj4gUmV2aWV3ZWQtYnk6IExpbnVzIFdhbGxlaWogPGxpbnVzd0BrZXJuZWwub3JnPgoK
U2luY2UgSSBoYWQgdG8gZml4IHRvIG1pc3NpbmcgU29CIGluIG15IHRyZWUsIEkganVzdCBhbWVu
ZGVkIHRoZSBjb21taXRzCnRvIGluY2x1ZGUgeW91ciB0YWdzIGFzIHdlbGwuCgpUaGFua3MgZm9y
IHRoZSBmZWVkYmFjayEKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
