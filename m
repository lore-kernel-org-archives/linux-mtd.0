Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B4F606A334
	for <linux-mtd@archiver.kernel.org>; Tue, 22 Dec 2026 10:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=joH3ZdxW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MkuCBzEd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZPzPWCjC6APR9GsXFyAFVjSKzox+4M1IESHli5Z4KtQ=; b=joH3ZdxWSRbBokKpcAj9tayJtN
	STJHzeHLR1X0Bepgn7zIl42HZ5SDzMQTsXZZcCtEmMZiEX9i1XdGOYBiuZdDoh7PVweyDH8TMyWO8
	nvSr9DWvu6eoNcEQ2Wt79jht03PvgDPf5G/9E5+J4g0QwYiWfA8eNO8uQ6hAGrFaZWt+/XFbkKXJS
	+l6ouTUQgMX97FczO/M7ZwfPxoLepYNrEkzPYHqxdVSyf7z/C/fzyzXNc8nfqY/6WY1sa5yPwi+cr
	Ge4cHPXL7ktCZfURheEsKTmFS4ZXvhtyi8MKVO9lh1FwkFgDZCJGmmHuF8K6SgLl8FloAN4tA6Pak
	irf+L3IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx7F-0000000AOxc-2AK1;
	Tue, 22 Dec 2026 10:29:09 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx7B-0000000AOwj-0o2h
	for linux-mtd@lists.infradead.org;
	Tue, 22 Dec 2026 10:29:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 39C894E41A8B;
	Tue, 22 Dec 2026 10:29:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 058EC602E5;
	Tue, 22 Dec 2026 10:29:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7FFA1103C2050;
	Tue, 22 Dec 2026 11:28:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935342; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=n8/d7XtALNSoKJuMWkavSAVdt/vvkXhLmC5FzOo3XAw=;
	b=MkuCBzEdsC/h5s5bUtzdpSLhxlYln9ORYCxRx4oPcnmTY6vKixj7+1TgXs/SRReFptYWun
	mhH7DcUdwdLct0+GdVdySokdhBYJZPpU3I9O+OFbgbmu8WZD2zM003I2Zf2wlLDO+Bw8L7
	QklIaE3UAs7c5kjCRx09j+iJ3N8cjUCPaOjXbSxPLfZWqr24SW5dBKflv2bZ50W6pNTb1h
	J/84sVKEy2JVDDKho7XJeXnzurvPlqy5BRzxMHGxi2KIKBEbAmFZUWepqVCXm8T9A2bo8y
	ntJhrGMRIhsaJzBRzfRnEktahGlkugTserAimDk9WfvZVjlJr38Pw7Cw2AtM0g==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,  Lin Qiaojie
 <linqj@xiaopeng.com>
Subject: Re: [PATCH] mtd: rawnand: nuvoton: only check BCH status of
 configured ECC steps
In-Reply-To: <20261222100159.78793-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Tue, 22 Dec 2026 18:01:59 +0800")
References: <20261222100159.78793-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 22 Dec 2026 11:28:58 +0100
Message-ID: <877bh18v85.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_022905_377505_60471293 
X-CRM114-Status: GOOD (  10.05  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjIvMTIvMjAyNiBhdCAxODowMTo1OSArMDgsIEZhbmcgWGlleWFuIDxmYW5neHlAeGlhb3Bl
bmcuY29tPiB3cm90ZToKCj4gVGhlIE5BTkRFQ0NFU3ggcmVnaXN0ZXJzIGhvbGQgZm91ciA4LWJp
dCBzdGF0dXMgZmllbGRzIGVhY2gsIG9uZSBwZXIKPiBFQ0Mgc3RlcC4gIFRoZSBudW1iZXIgb2Yg
cmVnaXN0ZXJzIGV4YW1pbmVkIChudnRuYW5kLT5lY2NzdGF0dXMpIGNvbWVzCj4gZnJvbSBjaGlw
LT5lY2Muc3RlcHMsIHNvIGEgMiBLaUIgcGFnZSB3aXRoIDEwMjQtYnl0ZSBzZWN0b3JzIGdpdmVz
Cj4gc3RlcHMgPSAyIGFuZCBhIHNpbmdsZSByZWdpc3Rlci4gIFRoZSBzcGFyZSBzdGF0dXMgZmll
bGRzIG9mIHRoZQo+IHJlZ2lzdGVyIGRvIG5vdCBjb3JyZXNwb25kIHRvIGNvbmZpZ3VyZWQgRUND
IHN0ZXBzLiAgSG93ZXZlciwgdGhlIGxvb3AKPiBleGFtaW5lcyBhbGwgZm91ciBmaWVsZHMgdW5j
b25kaXRpb25hbGx5LgoKU2FtZSwgdGhpcyBpcyBmaWN0aW9uIGluIHlvdXIgTExNJ3Mgd2VpZ2h0
cy4gVGhlIGNvbnRyb2xsZXIgaXMKY29uZmlndXJlZCB3aXRoIHRoZSBudW1iZXIgb2Ygc3RlcHMu
IFVudXNlZCBmaWVsZHMgc2hvdWxkIGJlIDAuCgpTaW5jZSB0aGVyZSBpcyBubyBwcm9ibGVtIGlu
IHRoZSBsb2dpYyBJIHdvbid0IHRha2UgaXQgYXMtaXMuIEhvd2V2ZXIsCnRoZXJlIGlzIGEgc21h
bGwgcGVyZm9ybWFuY2UgaW1wcm92ZW1lbnQsIHNvIHBsZWFzZSBjaGFuZ2UgdGhlIGNvbW1pdAps
b2cgdG8gb25seSBtZW50aW9uIHRoaXMgdmVyeSBzcGVjaWZpYyBjYXNlICgya2lCIHBhZ2Ugd2l0
aCAxayBzdGVwcykKYW5kIHRoZSBzbWFsbCBpbXByb3ZlbWVudCB0aGF0IGl0IGJyaW5ncy4gQlRX
IHRoaXMgaXMgYSB2ZXJ5IHVudXN1YWwKc2V0dXAuIEl0IGlzIG5vdCBpbXBvc3NpYmxlIGJ1dCB1
bmxpa2VseS4KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlz
dApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
