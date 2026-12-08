Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E19606A32D
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 09:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M52k8ZNA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i7qqsbqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6oClL7Fc2reklkxojWzo/29Db9n7A2Sqpy6Hk9l5D5w=; b=M52k8ZNAzSExiLpNYVM3A0eTna
	42LohKsfWiH03QnqYGg3TfrMSYVUBET8A5cHZNNxDom0Mofcuvz20RSK5/AaDDIxpa0Sr9iV1H7An
	0SDNuUUZg/kSuAt2BuQTfbnSlZ6aS7qNgpM7Y6Ns6DowtsimhgMMkGGiKOqUseIt6YLw2WnSAvmxu
	YuS5OqH/lue+carGk1v41JZHY34JoJDA6dAwj+CEAYdvk09U0M6NRSDBvyYLZQ5ALRy/JHIpy1itX
	RDYaKt/zWVa4/SBXZ4EWDylcPPLxxULPQVSo0gLjvIoUxgmwNz55UfWeh98H74gKm7oGJiFjrGSd7
	aLeSzmjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarpg-00000008fRg-3PPe;
	Tue, 08 Dec 2026 09:50:00 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarpd-00000008fRM-3F3s
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 09:49:59 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A8D9E1A199E;
	Tue,  8 Dec 2026 09:49:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 735AA60259;
	Tue,  8 Dec 2026 09:49:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0B2F11EA0A2C;
	Tue, 08 Dec 2026 10:49:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796723394; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=BbNOjGTrQuyR95sIB3gsJfao483ApkpU3VNPr02wp60=;
	b=i7qqsbqi1cCl1N6fZ0uZfXXeenJpiUNpt/eti1S3DdCNZxRIZqwsM3HEtMMzPDaNDqGScy
	4c2E7LaSQieg8c2SDvhEGTDfryylNsthK3Z4kHREb8QB7BGtfU2rem9jSZyI9j22ZV/Z8P
	Vd4spdvY9Agwk41wjNxXQT+XPgxF0Dik1F+O8W5GMkivy4psm66FNRrpYULyrHsSCcvEF7
	3jLC9vH48xxR6Oy6JGF1r1hbpRaLFX1+QsjSN5Vp6hppb5tlInRi1evLt57JOXInpYzu9k
	YbiOutr0Yrz+extHUheJ2CdtNwzjPB8o6Kc+AcSpKgScHtxBgny/YCb+vjEP6Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Cercueil <paul@crapouillou.net>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  linux-mips@vger.kernel.org,
  linux-mtd@lists.infradead.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH 03/10] mtd: rawnand: ingenic: Bound byte offset in
 jz_nand_correct_data()
In-Reply-To: <20261207133948.3527519-4-lee@kernel.org> (Lee Jones's message of
	"Mon, 7 Dec 2026 13:38:56 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<20261207133948.3527519-4-lee@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 10:49:51 +0100
Message-ID: <87fqw885kw.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014957_988717_81248585 
X-CRM114-Status: UNSURE (   9.24  )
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjAyNiBhdCAxMzozODo1NiBHTVQsIExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+
IHdyb3RlOgoKPiBqejQ3NDBfZWNjX2NvcnJlY3QoKSBjb21wYXJlcyB0aGUgOS1iaXQgUmVlZC1T
b2xvbW9uIHN5bWJvbCBpbmRleAo+IGFnYWluc3QgcGFyYW1zLT5zaXplIGJlZm9yZSBqel9uYW5k
X2NvcnJlY3RfZGF0YSgpIGNvbnZlcnRzIHRoZSBzeW1ib2wKPiBpbmRleCBpbnRvIGEgYnl0ZSBv
ZmZzZXQgdmlhIGluZGV4ICs9IChpbmRleCA+PiAzKSBhbmQgYWNjZXNzZXMgYm90aAo+IGJ1Zltp
bmRleF0gYW5kIGJ1ZltpbmRleCArIDFdLiAgRm9yIHN5bWJvbCBpbmRpY2VzIDQ1NS4uNTEwLCB0
aGUgc2NhbGVkCj4gYnl0ZSBvZmZzZXQgcmVhY2hlcyBvciBleGNlZWRzIHBhcmFtcy0+c2l6ZSBh
bmQgcmVhZHMgYW5kIHdyaXRlcyBwYXN0Cj4gdGhlIGVuZCBvZiBidWYuCj4KPiBQYXNzIHBhcmFt
cy0+c2l6ZSBpbnRvIGp6X25hbmRfY29ycmVjdF9kYXRhKCkgYW5kIHZhbGlkYXRlIGJvdGggaW5k
ZXgKPiBhbmQgaW5kZXggKyAxIGFmdGVyIGNvbXB1dGluZyB0aGUgYnl0ZSBvZmZzZXQuCgpCdXQg
aG93IGlzIHRoYXQgcG9zc2libGU/IElzbid0IHRoaXMgb25lIG9mIHRoZSBjYXNlcyB3aGVyZSBB
SSBpcyBqdXN0CnRyeWluZyB0byBjb3ZlciAxMDAlIG9mIHRoZSB0aGVvcmV0aWNhbCBjYXNlcyBl
dmVuIHRob3VnaCB0aGV5IGp1c3QKY2Fubm90IGhhcHBlbj8gSSBkb24ndCBrbm93IHRoZSBSUyBt
YXRocyBhcyB3ZWxsIGFzIHRoZSBIYW1taW5nIG1hdGhzLApidXQgd2l0aCB0aGlzIG90aGVyIGFs
Z29yaXRobSBpdCdzIG5vdCBwb3NzaWJsZSwgZG93biBoZXJlIChpbnNpZGUgdGhlCmNvcnJlY3Qg
aG9vayksIHRvIGRlcml2ZSBhIHBvc2l0aW9uIHRoYXQgZG9lcyBub3QgZXhpc3QuCgpJIGd1ZXNz
IGl0IGRvZXNuJ3QgaHVydCwgYmVzaWRlcyB0aGUgZGVjcmVhc2UgaW4gcmVhZGFiaWxpdHkuCgpU
aGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
