Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE392606A31A
	for <linux-mtd@archiver.kernel.org>; Wed, 23 Dec 2026 15:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n7nHCI8h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CyIWq7ec
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hLu2JpE6LkyyMrH6BLb2ElYOl0CMKxhv1esCEAz0uq8=; b=n7nHCI8hqVf8gee1DJ/wjnhF1q
	M6xTAWwUp/hC9L8vypGa88OxcI/tWwACIoKUTdBVNGmRU9ckUMfqG1wcEbqtPwpYRHq3+493DKWWA
	+YglYzUa4bpG0CcjogpN5Hju2psVwFjSaCYBfKriRjuY/bQ0yYK+Lce4ytmJyEIZz9tN52MmuD08B
	tRxOk2J7n26Bzv1f1zbMD/AoeMwZLwh9WzEUFAcJObqv1PbMwVYLPzvi2mytM0LF5atxrFsUUsUIW
	KQa0+WnJENijXZvdV1YLR+crosNMEJPlMH3G9HnbAdruzxi2ekAmHB0yNHdyqDbuIxffByfiuiw3k
	gQWj2nxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgO6Z-0000000Dhtu-4854;
	Wed, 23 Dec 2026 15:18:15 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgO6S-0000000Dht3-3Gt4
	for linux-mtd@lists.infradead.org;
	Wed, 23 Dec 2026 15:18:13 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5602FC0D60A;
	Wed, 23 Dec 2026 15:18:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 141A36088F;
	Wed, 23 Dec 2026 15:18:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EEF73103C1210;
	Wed, 23 Dec 2026 16:18:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798039084; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eolwls5oWYs8aqDM+61xuqfPhIW+Y79iqI/59AGp7HI=;
	b=CyIWq7ec8PRhbajm0Qq+Qvft7cthfr4BaIwd1thO5bULJuEzGaF/y38EWAPvqKZB8OVaqB
	53PYHwR6NzyzDN4NEWCaIPjEiLkWbbCnLQfo8zpj2hhvhbgscxOxwn0DqLxK69zjdqRaYF
	3cFan8Cf0/Hk/CZJtWp0ldPWvAymS/Pc7lFCe4wngEFQ4hDpr+DH/xfuzjJjry8ajA/RJh
	+d8xjjEtIoNKu+jYiv2CLpHEStoob0+437XgqDw7LPuneEZ0fQ4pF2iA11icoNG/NELw8S
	Fe44Jcci1WBVpZFnD5fWBxPmSlos0i8b6LWW2O3Az6DvgbwP32X0KAnMiB4ySg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  stable@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
In-Reply-To: <20261223070729.105593-1-zihengw03@163.com> (Ziheng Wei's message
	of "Wed, 23 Dec 2026 15:07:29 +0800")
References: <20261223070729.105593-1-zihengw03@163.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 23 Dec 2026 16:17:59 +0100
Message-ID: <87ld5g58m0.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_071808_968594_A5EFEF8B 
X-CRM114-Status: GOOD (  10.10  )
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgo+IC0JCWNvbnN0IHN0cnVjdCBuYW5kX3Nkcl90aW1pbmdzICpzZHIgPQo+IC0JCQluYW5k
X2dldF9zZHJfdGltaW5ncyhuYW5kX2dldF9pbnRlcmZhY2VfY29uZmlnKGNoaXApKTsKPiArCQlj
b25zdCBzdHJ1Y3QgbmFuZF9pbnRlcmZhY2VfY29uZmlnICpjb25mID0KPiArCQkJbmFuZF9nZXRf
aW50ZXJmYWNlX2NvbmZpZyhjaGlwKTsKPiArCQlib29sIG52ZGRyID0gbmFuZF9pbnRlcmZhY2Vf
aXNfbnZkZHIoY29uZik7Cj4gIAkJc3RydWN0IG5hbmRfb3BfaW5zdHIgaW5zdHJzW10gPSB7Cj4g
IAkJCU5BTkRfT1BfQ01EKFRPU0hJQkFfTkFORF9DTURfRUNDX1NUQVRVU19SRUFELAo+IC0JCQkJ
ICAgIFBTRUNfVE9fTlNFQyhzZHItPnRBRExfbWluKSksCj4gLQkJCU5BTkRfT1BfOEJJVF9EQVRB
X0lOKGNoaXAtPmVjYy5zdGVwcywgZWNjX3N0YXR1cywgMCksCj4gKwkJCQkgICAgTkFORF9DT01N
T05fVElNSU5HX05TKGNvbmYsIHRBRExfbWluKSksCj4gKwkJCU5BTkRfT1BfOEJJVF9EQVRBX0lO
KDAsIHN0YXR1c19idWYsIDApLAo+ICAJCX07Cj4gIAkJc3RydWN0IG5hbmRfb3BlcmF0aW9uIG9w
ID0gTkFORF9PUEVSQVRJT04oY2hpcC0+Y3VyX2NzLCBpbnN0cnMpOwo+ICsJCWludCBpLCByZXQ7
Cj4gKwo+ICsJCWlmICghc3RhdHVzX2J1ZiB8fCBjaGlwLT5lY2Muc3RlcHMgPD0gMCB8fAo+ICsJ
CSAgICBjaGlwLT5lY2Muc3RlcHMgPiBUT1NISUJBX05BTkRfTUFYX0VDQ19TVEVQUykKPiArCQkJ
cmV0dXJuIC1FT1BOT1RTVVBQOwoKTm9uZSBvZiB0aGVzZSBjb25kaXRpb25zIGNhbiBoYXBwZW4g
YXQgdGhpcyBzdGFnZS4gVGhleSBhcmUKcmVkdW5kYW50LiBJZiBpdCdzIG5vdCB0b28gZWFybHkg
eW91IGNhbiBjaGVjayB0aGVtIGluIHRoZSBpbml0LCBvbmNlLApidXQgZXZlbiB0aGVyZSBJIGRv
bid0IGJlbGlldmUgaXQgaXMgcmVsZXZhbnQuCgo+ICsJCS8qIEVDQyBzdGF0dXMgYnl0ZXMgYXJl
IHJlY2VpdmVkIHR3aWNlIGluIE5WLUREUiBtb2RlICovCj4gKwkJaW5zdHJzWzFdLmN0eC5kYXRh
LmxlbiA9IG52ZGRyID8gY2hpcC0+ZWNjLnN0ZXBzICogMiA6Cj4gKwkJCQkJCSBjaGlwLT5lY2Mu
c3RlcHM7Cj4gKwo+ICsJCXJldCA9IG5hbmRfZXhlY19vcChjaGlwLCAmb3ApOwo+ICsJCWlmIChy
ZXQpCj4gKwkJCXJldHVybiByZXQ7CgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
