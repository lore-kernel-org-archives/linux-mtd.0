Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8802606A32D
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 09:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PUVSScHO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Z/OHSF8M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nSDlJvCs2B1APjGzzoByz6m1orBC/1FE+vdOtcXhnuE=; b=PUVSScHO1hKyNO3+6RSbxiuPyw
	D1h8zVaByt72hWtYoufLY/NBZGpWHZOkkaBM8/eBVD0mZ7Uw4QQX5UNODLRliqHS5Sw4zHM0symwZ
	X4/lfjzqYNoWUXoB63oMOT5EYBD6tlQg1SqQE+kY9CVc6oZVcrIKnNeTQtD8WVY7DEbyAtWqK+JXY
	fb18uvbqp19UKELO9IXx4iRacUyjY739Ggkfs5GQcQ9cknNO4bU8b21nLDqvOIwjV0pPEyRSJNIpk
	Yrl+6sQCr/kGFNLGpCKjwbPvPMUHDJ/MA67yl/jaNtsYjaU8Eu+aGa3nk3yZiTUVM1PPYBvhs5NXF
	I9GJcO6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ31F-0000000DyI8-3CVK;
	Thu, 03 Dec 2026 09:22:25 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ31D-0000000DyHQ-1Fj7
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 09:22:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CCD9AC2AC55;
	Thu,  3 Dec 2026 09:22:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70F3D604ED;
	Thu,  3 Dec 2026 09:22:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1249011EA1F3B;
	Thu, 03 Dec 2026 10:22:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796289740; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=QtMuDfPEhD/WPy0rVJlwUYsygj+uquQuqjT6ir+s8aI=;
	b=Z/OHSF8MfWTlqUs6GNE99ISDdgO9+M8uZ85NxhHWVTajIV5UJ40utL3kNjdNgziWn4Ymj8
	EMejrlazw0y8SlDQ3kdeXPJC2T1vhYMQ+HTJ118WzClQMRnjd64fl49kgHn9snVSodwBia
	2gromJ77p6vCqTEPF+6SlyY3hHsr3wHTsQuhz7qbBpiD69kd/Cld6VfY/t3giEe6CXtW4D
	Z6p2DiTy4rlbbQYed2rpSa/oCz7eJOspahPSKsMvrKkDpUSMP0p0Q3/OxchzxZ/+rbepd4
	e1nRu9Rv8ClwnjGf7sWaUyTm8YyllTfmE3bbn218VuTVpUfCMuXV/MPdrBm9UA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: <Takahiro.Kuwano@infineon.com>
Cc: <naresh.solanki.2011@gmail.com>,  <pratyush@kernel.org>,
  <mwalle@kernel.org>,  <richard@nod.at>,  <vigneshr@ti.com>,
  <linux-mtd@lists.infradead.org>,  <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mtd: spi-nor: spansion: add SPI_NOR_HAS_LOCK to s25fl064k
In-Reply-To: <MA9PR03MB6724385A7275912DAC333B1EB4934B2@MA9PR03MB672438.eurprd03.prod.outlook.com>
	(Takahiro Kuwano's message of "Thu, 3 Dec 2026 06:40:40 +0000")
References: <20261201071521.216993-1-naresh.solanki.2011@gmail.com>
	<MA9PR03MB6724385A7275912DAC333B1EB4934B2@MA9PR03MB672438.eurprd03.prod.outlook.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 10:22:16 +0100
Message-ID: <874iculnw7.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012223_484308_ADBA9580 
X-CRM114-Status: GOOD (  14.30  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDMvMTIvMjAyNiBhdCAwNjo0MDo0MCBHTVQsIDxUYWthaGlyby5LdXdhbm9AaW5maW5lb24u
Y29tPiB3cm90ZToKCj4gSGksCj4KPj4gVGhlIHMyNWZsMDY0ayBlbnRyeSBhbHNvIG1hdGNoZXMg
dGhlIFdpbmJvbmQgVzI1UTY0LCB3aGljaCBoYXMgdGhlIHNhbWUKPj4gSUQuIEJvdGggcHJvdGVj
dCBibG9ja3Mgd2l0aCB0aGUgQlAwLTIgYW5kIFRCIGJpdHMgb2YgdGhlIHN0YXR1cwo+PiByZWdp
c3Rlci4gQ29tbWl0IDNiMWZiYTc0MzA2YiAoIm10ZDogc3BpLW5vcjogd2luYm9uZDogVzI1UTY0
SlYtUS9OOgo+PiBGaWxsIGxvY2tpbmcgaW5mb3JtYXRpb24iKSBzZXQgU1BJX05PUl9IQVNfTE9D
SyBhbmQgU1BJX05PUl9IQVNfVEIgb24KPj4gdGhlIHdpbmJvbmQgdzI1cTY0IGVudHJ5LCBidXQg
dGhhdCBlbnRyeSBpcyBuZXZlciB1c2VkIGZvciB0aGlzIElELCBhcwo+PiB0aGUgc3BhbnNpb24g
dGFibGUgaXMgc2VhcmNoZWQgZmlyc3QuIFNldCBib3RoIGZsYWdzIG9uIHRoZSBzMjVmbDA2NGsK
Pj4gZW50cnkgdG9vLgo+Cj4gV2h5IGRvbid0IHdlIHJlbW92ZSB0aGUgcmVkdW5kYW50IGVudHJ5
Pwo+IFdlIG5lZWQgdG8ga2VlcCAiczI1ZmwwNjRrIiBuYW1lIGFzIGl0IGlzIGluIHNwaV9ub3Jf
ZGV2X2lkc1tdLgo+Cj4+IAo+PiBXaXRob3V0IFNQSV9OT1JfSEFTX0xPQ0sgdGhlIGJsb2NrIHBy
b3RlY3Rpb24gaXMgbmV2ZXIgY2xlYXJlZCwgc28gb24gYQo+PiBXMjVRNjQgdGhhdCBzaGlwcyBm
dWxseSBwcm90ZWN0ZWQsIGVyYXNlcyBhbmQgd3JpdGVzIHNpbGVudGx5IGZhaWwuCj4+IAo+PiBT
aWduZWQtb2ZmLWJ5OiBOYXJlc2ggU29sYW5raSA8bmFyZXNoLnNvbGFua2kuMjAxMUBnbWFpbC5j
b20+CgpZZXMsIHRoYXQgaXMgdHJ1ZSBhbmQgSSBkb2N1bWVudGVkIGl0IGluIG15IHByZXZpb3Vz
IHNlcmllcy4gSSBhY3R1YWxseQpjb21tZW50ZWQgb3V0IHRoZSBTcGFuc2lvbiBwYXJ0IGZvciB0
aGUgdGVzdHMgSSBjb25kdWN0ZWQgb3RoZXJ3aXNlIHRoYXQKZW50cnkgd2FzIGluZGVlZCBwaWNr
ZWQtdXAgaW5zdGVhZC4gSSBmb3VuZCBubyB0aW1lIHRvIGNvdmVyIHRoaXMKcHJvYmxlbSB5ZXQu
Cgo+PiBAQCAtMTA2NSw2ICsxMDY1LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBmbGFzaF9pbmZv
IHNwYW5zaW9uX25vcl9wYXJ0c1tdID0gewo+PiAgICAgICAgICAgICAgICAgLmlkID0gU05PUl9J
RCgweGVmLCAweDQwLCAweDE3KSwKPj4gICAgICAgICAgICAgICAgIC5uYW1lID0gInMyNWZsMDY0
ayIsCj4+ICAgICAgICAgICAgICAgICAuc2l6ZSA9IFNaXzhNLAo+PiArICAgICAgICAgICAgICAg
LmZsYWdzID0gU1BJX05PUl9IQVNfTE9DSyB8IFNQSV9OT1JfSEFTX1RCLAo+Cj4gRG8gd2UgYWxz
byBuZWVkIHRvIGFkZCBIQVNfQ01QIGFuZCBRVUFEX1BQPwoKSSBkb24ndCB0aGluayB0aGUgU3Bh
bnNpb24gZW50cnkgc3VwcG9ydHMgQ01QLiBGb3IgUXVhZCBQUCwgaXQgZG9lcyBub3QKbWF0dGVy
IG11Y2ggc2luY2UgdGhlIGV4dHJhIGdhaW4gaXMgc21hbGwuCgpUaGFua3MsCk1pcXXDqGwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51
eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
