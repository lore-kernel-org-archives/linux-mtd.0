Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503CD606A31A
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 09:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1+J2iPGb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S8bVXK+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8HIYHTUHnkw8Y6uDavl7LLIFfdPUCFnmui+/65yqROE=; b=1+J2iPGbahqClY3TECdQefJypE
	5pjkqp9drphKjK+BAFDyrkJSaInmhboqlNtm55zvMrflbjrQq88dZYKcRQX3ogRTm7d3FRNAtaL96
	NC7/oNf5Q97KFtqHg9d1gfp+kBTaappHIaYUFxNXtqKEzLR9h6cT9y95185u2kB0MEGyWwkbGWA/9
	007iSNA0qTf2rFQg9gceYAexyx3W4pNAoBSfLV0uDnR1QfMT3SqSamBBdZqJxvYNsl2zD4H3iyEwC
	2vZYXWKznLUWSUxi530+TWtFQFWLcV+iC0mtCrGDI2dkrOTZTXpEnMD2hLcgW6fSyBI4BYI+IG0Gb
	TPX+JhfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKEc-00000007Cpu-0kxN;
	Tue, 01 Dec 2026 09:33:14 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKEX-00000007Cns-0UMm
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 09:33:10 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D2B104E41781;
	Tue,  1 Dec 2026 09:32:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9C2A8603CB;
	Tue,  1 Dec 2026 09:32:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D63F11EA073A;
	Tue, 01 Dec 2026 10:32:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796117574; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1/GLHNs9XCP6L+5HO5bNrQKvdoTkvboK+nwOv87ymjM=;
	b=S8bVXK+MHKpP79i79+LepDsebB2o7o6ckbfhGkYoJg9xBAntLuf5ZOfObaFsJ+SYdiU/Z3
	vGpOOQrIPUS2fjqFo7Jw009UnidBntOU/CuOd9g3Ldwg9U8CzrFmIS/T2appoA/g0gIex7
	sxIc3LAMs81t3Lx9flemWLW1udidasyM4KRz7aVYwXsoO5MbFBCriC2F3mr0+aHmC7bzov
	TmKROXQhUPsSoujh3ftuvyyko6nwAip5q8l8sNwqLVqFxQOrgP9YuGMsL3XbA8Q5kgzA2V
	kpoR6CdmdldcrHM89o0AVkYknYvjaAJqOwhlzPzYUVncZ4AYRDekkIKHkJ7GUg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: sashiko-bot@kernel.org
Cc: =?utf-8?B?VsOtdCBLYXrDrWs=?= <vitkazik@vitkazik.cz>,  richard@nod.at,
  vigneshr@ti.com,
  sashiko-reviews@lists.linux.dev,  tudor.ambarus@linaro.org,
  m.felsch@pengutronix.de,  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2] mtd: spinand: micron: add support for MT29F1G01AAADD
In-Reply-To: <sashiko-outbox-238356@kernel.org> (sashiko-bot@kernel.org's
	message of "Fri, 27 Nov 2026 23:57:00 +0000")
References: <20261127234301.262679-1-vitkazik@vitkazik.cz>
	<sashiko-outbox-238356@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 01 Dec 2026 10:32:49 +0100
Message-ID: <87tskx1h32.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013309_293297_A836BFA5 
X-CRM114-Status: UNSURE (   6.06  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgo+IEluIHNwaW5hbmRfaW5pdCgpLCB3aGVuIG5hbmQtPmVjYy5lbmdpbmUgaXMgTlVM
TCwKPiBzcGluYW5kLT5lY2NpbmZvLm9vYmxheW91dCBpcyBzdGlsbCBpbnN0YWxsZWQgb24gbXRk
IHdoaWxlCj4gbmFuZGRldl9nZXRfZWNjX2NvbmYobmFuZCktPnN0ZXBfc2l6ZSBpcyAwLCBsZWF2
aW5nIG10ZC0+ZWNjX3N0ZXBfc2l6ZQo+IGFzIDAuICBEdXJpbmcgZGV2aWNlIHJlZ2lzdHJhdGlv
biBpbiBzcGluYW5kX3Byb2JlKCksCj4gbXRkX2RldmljZV9yZWdpc3RlcigpIC0+IGFkZF9tdGRf
ZGV2aWNlKCkgLT4gbXRkX2RlYnVnZnNfcG9wdWxhdGUoKQo+IGNhbGxzIG10ZF9vb2JsYXlvdXRf
ZWNjKG10ZCwgMCwgJnJlZ2lvbiksIGhpdHRpbmcKClRoaXMgaXMgdGhlIGNoYWluIHRoYXQgaXMg
cHJvYmxlbWF0aWMsIHdlIHNoYWxsIG5vdCBhdHRhY2ggdGhlIGhhcmR3YXJlCkVDQyBsYXlvdXQg
Zm9yIHRoZSBOT05FIG9yIFNXIGNhc2VzLiBUaGlzIHByb2JsZW0gaXMgb3J0aG9nb25hbCwgc28g
SQp3aWxsIGFueXdheSB0YWtlIHRoZSBwYXRjaC4KCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
