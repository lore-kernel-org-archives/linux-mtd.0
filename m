Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77944606A31D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fgJPfUdN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gPFXM6Fv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M0c/93PZ5DffwkeARNvoTSd1rHI8BWkzww9sayM8Fk8=; b=fgJPfUdN0qVXII9uAbSlYI15iL
	0bCAwr5Pb13rAmHOYWmQE4bm3nQo6rukbOEgJelkC88Gund/Rzbyfg7l0Cusli06y6u2jTwZPsLm8
	pBui40qDIINtqQTHFzZg50a7VSiqCRMX8bmVa/Xhrs7RHzPeL7a/3WXejEoMIQ1igqYYEY6eTnsKO
	DlRd357jHiKQaMahR7C06GegbfkGKQMr5Pb60V1JJ+xyfJAb+96AQeNDPOjkSbN3D1NuEqm76gG9g
	9+M6Mc5lHFuNaAGlzlYOeD2IkFpSzo+qSKBOh6s+sJizCrdEyuhDGGmT0K+zu+4F3+/Smz4y/jVZ7
	29Lf02UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMU-0000000Bi0z-0iX7;
	Wed, 09 Dec 2026 10:57:26 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMI-0000000BhpU-2kbe
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:57:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A6D644E4192B;
	Wed,  9 Dec 2026 10:57:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B9B9601DE;
	Wed,  9 Dec 2026 10:57:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BC93211ED0A45;
	Wed, 09 Dec 2026 11:57:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813831; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Cb831iIBKuR7jSO5h+s+XSjsVUr/pfX2JMw2L9OOD6k=;
	b=gPFXM6Fvf7Rj8FWZUMX9+DOx1qnLrN2FpQcE4dsQQ2h+LlL7SQ/7pf9HLuppf5m58nuZk7
	nBIDV5+ZpdjNhEGzlRGEOB7WCe0RVYHjPOyHIVTuoes0DNFdpUzi1JxGtJwPUQ4Xtc73+C
	9HZfvRdbC6iibrbLtshzNcVNPCFF6Bcl5szEKjeWLGXS37kyGIuH/s5ty5SVRx0px6Nr1s
	6WKCD+UzbB2p5YLJwLI3vDVk6dFq+SY56iRuuHBkYjXnGZAnLbJL59wmo5T9zkl733lkZU
	mu70fT5D3SKI42aGv1Vv73jr7rYBHWCgalmw/+uhFSKbeGF9faqMH/3x0FlIAA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: linux-mtd@lists.infradead.org, Pengji Li <wjjsn@qq.com>
Cc: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Daniel Palmer <daniel@0x0f.com>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <tencent_DC0BAFD4C669D2D7CCB436407E55E559F307@qq.com>
References: <tencent_DC0BAFD4C669D2D7CCB436407E55E559F307@qq.com>
Subject: Re: [PATCH v2] mtd: spinand: foresee: Add support for
 FS35ND01G-S1Y2
Message-Id: <179681382863.2410270.2501861559127816295.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025716_038675_9A5284BB 
X-CRM114-Status: UNSURE (   8.98  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAwNyBEZWMgMjAyNiAxNDowMjozMCArMDgwMCwgUGVuZ2ppIExpIHdyb3RlOgo+IERh
bmllbCBQYWxtZXIgPGRhbmllbEAweDBmLmNvbT4gd3JvdGUgdGhlIG9yaWdpbmFsIEZTMzVORDAx
RyBzdXBwb3J0Lgo+IFRoaXMgcGF0Y2ggY2FycmllcyBmb3J3YXJkIHRoZSBDRCBFQSAxMSBkZXZp
Y2UgSUQsIGdlb21ldHJ5IGFuZCBjYWNoZQo+IHJlYWQgb3BlcmF0aW9ucyBmcm9tIGhpcyBzdWJt
aXNzaW9uLiBSZXVzZSB0aGUgZXhpc3RpbmcgRk9SRVNFRQo+IHByb2dyYW0tbG9hZCBhbmQgY2Fj
aGUtdXBkYXRlIHZhcmlhbnRzIGZvciBzaW5nbGUgYW5kIHF1YWQgd3JpdGVzLgo+IAo+IExpc3Qg
dGhlIGRldmljZSdzIDB4MGIgZmFzdCBjYWNoZSByZWFkIGJlZm9yZSB0aGUgMHgwMyBmYWxsYmFj
ay4KPiBUaGUgUVBJQyBjb250cm9sbGVyIGFjY2VwdHMgdGhlIDB4MDMgb3BlcmF0aW9uIGR1cmlu
ZyBzZWxlY3Rpb24gYnV0Cj4gaXRzIHBhZ2UtcmVhZCBjb21tYW5kIG1hcHBpbmcgc3VwcG9ydHMg
b25seSAweDBiIGZvciBzaW5nbGUtYml0IGNhY2hlCj4gcmVhZHMuIFdoZW4gYm90aCBvcGVyYXRp
b25zIGhhdmUgdGhlIHNhbWUgZXN0aW1hdGVkIGR1cmF0aW9uLCB0aGUKPiBTUEktTkFORCBjb3Jl
IHNlbGVjdHMgdGhlIGZpcnN0IG9uZS4KPiAKPiBbLi4uXQoKQXBwbGllZCB0byBuYW5kL25leHQs
IHRoYW5rcyEKClsxLzFdIG10ZDogc3BpbmFuZDogZm9yZXNlZTogQWRkIHN1cHBvcnQgZm9yIEZT
MzVORDAxRy1TMVkyCiAgICAgIGNvbW1pdDogYjIzOWJjZWE5MjY5YjU3MGFkYjUxNTM4YmIyYjkw
ZGFmNjI4ZTA2NwoKUGF0Y2hlKHMpIHNob3VsZCBiZSBhdmFpbGFibGUgb24gbXRkL2xpbnV4Lmdp
dCBhbmQgd2lsbCBiZQpwYXJ0IG9mIHRoZSBuZXh0IFBSIChwcm92aWRlZCB0aGF0IG5vIHJvYm90
IGNvbXBsYWlucyBieSB0aGVuKS4KCktpbmQgcmVnYXJkcywKTWlxdcOobAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlz
Y3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1tdGQvCg==
