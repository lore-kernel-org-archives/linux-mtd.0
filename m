Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6770E606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w1PSCs/O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ms7jomm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=umqGqLiRXYVSLM4AHxvRoh6aSc4jsEIKk9Mb14Wh+AY=; b=w1PSCs/O6KiaJYTGDx5Bgfc4Ur
	WXUih2ll6sUTwQLRpmbvSOM8YrBf+fOxo0TrEiU+APsoUvXM68povXg+XN8sNPY5ZOQgAHieXzlbj
	/ky5B0A9NQAXNCTgrl+mXc0eEpE++yFq9QFh/rdEGlcC/mvqe2SkoHFx9EjMGPZX6Yq3BQ5H1OEOe
	b4yXG7iFaSyEc5zYeW7SGDULxnWDyRomz4uz3GGtQy57g3/adfyXmtZIPIDoZm/nr1jnRjutnVEO2
	yChMr214oUkIV2+IZHBXpWvopefCQPFRT2Nfmd69A8nrn9lGi5nJVs2DDW257ZKyhb2/l2gIKJglk
	6fbjWhaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9c7-0000000GYKV-3jy2;
	Thu, 17 Dec 2026 11:25:35 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9c4-0000000GYK5-3b0F
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:25:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 000484E4198B;
	Thu, 17 Dec 2026 11:25:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB2AF604ED;
	Thu, 17 Dec 2026 11:25:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D6FD103C1DBC;
	Thu, 17 Dec 2026 12:25:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506726; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=t+4u95ER84/IYjNA8cElbAPZfibFZG2cpOrwp+uG0sE=;
	b=ms7jomm58YL7b9DkhkP1PkKiwQXgF1jzAuTMc9Vaj3S4et+oY5VHdf8D0Q435Rt83rij80
	KwWb1MuAvvUHex+3OHghZ58ri6eijEeEXhxFAZpaBfkhqobzqPnvHaEeaJaPt55e5G2G0W
	ZvKjQNrWmN9nx37bSCvJHSHg80Qe1gH109lg2c3gy2X9AwcRtHTzNOIt96fpm/YJFMNLe9
	uvxOvpIKoueLWa5aYdMz+h1OnTCoReBATV1tecjsBw8p1NPdi5QK+meECyTmHTCZzxnbnA
	K58ltjYK0zJtb3rJ67YJ5dtnPOsPylgPZ6P6SjgffEr7Aj24OSYghhmIrzsZ8w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
References: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-c783ab628c0d@gmail.com>
Subject: Re: [PATCH] mtd: rawnand: match the full ID of the Toshiba
 TC58NVG1S3H
Message-Id: <179750672399.120437.7478731562428941854.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032533_034048_5CCC6708 
X-CRM114-Status: UNSURE (   7.36  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAwOSBEZWMgMjAyNiAxMzozOTowNSAtMDcwMCwgSmFtZXMgSGlsbGlhcmQgd3JvdGU6
Cj4gT2xkZXIgVG9zaGliYSAyIEdiaXQgU0xDIE5BTkQgY2hpcHMgcmV0dXJuIHRoZSBzYW1lIGZp
cnN0IGZpdmUgSUQgYnl0ZXMKPiBhcyB0aGUgVEM1OE5WRzFTM0gsIGFuZCBhcmUgdGhlcmVmb3Jl
IGlkZW50aWZpZWQgYXMgb25lLiBUaGUgNDMgbm0gY2hpcAo+IG9uIHRoZSBTZWFnYXRlIEdvRmxl
eCBIb21lLCB3aGljaCByZXR1cm5zIDk4IGRhIDkwIDE1IDc2IDE0IDAzIDAwLCBpcwo+IHRoZW4g
c2V0IHVwIHdpdGggYSAxMjgtYnl0ZSBPT0IgYW5kIGFuIDgtYml0IEVDQyByZXF1aXJlbWVudCBp
bnN0ZWFkIG9mCj4gdGhlIDY0LWJ5dGUgT09CIGFuZCAxLWJpdCByZXF1aXJlbWVudCB0aGUgVG9z
aGliYSBleHRlbmRlZC1JRCBkZWNvZGVyCj4gZGVyaXZlcyBmb3IgaXQuIERhdGEgd3JpdHRlbiB3
aXRoIHRoZSBwcmV2aW91cyBsYXlvdXQgY2FuIHRoZW4gZmFpbCB0bwo+IHJlYWQgYmFjay4KPiAK
PiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQsIHRoYW5rcyEKClsxLzFdIG10ZDogcmF3bmFu
ZDogbWF0Y2ggdGhlIGZ1bGwgSUQgb2YgdGhlIFRvc2hpYmEgVEM1OE5WRzFTM0gKICAgICAgY29t
bWl0OiA2NmViODRiM2M0NzIyMDYwZWE5ZjJjZWVhYjU2OGNlM2MxOTlhODQ4CgpQYXRjaGUocykg
c2hvdWxkIGJlIGF2YWlsYWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2Yg
dGhlIG5leHQgUFIgKHByb3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoK
S2luZCByZWdhcmRzLApNaXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
