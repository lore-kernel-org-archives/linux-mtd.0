Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB27606A32F
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pJZqXsx8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wwsJ2/6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/DXasIfVtP3cAhJYtVFe81hoHh5FP43NXHTGUR5LY6k=; b=pJZqXsx8ppn6SnjM931XvvWZ++
	W4Vb0XOyaMHP4kGmhmlJND/nhfeEP27BkNcKH0M5MxqF3k5qkDI4dT0vapEpb2YFbsIRdZ4eJ42mv
	+baFr8T2rb5hmPl6ds7nmzXehyHQqQJQANVJMUX0+53af+4FbzplnjGLCXuv/6oa6or9BazBE1rUV
	Ehzh5L4WnM4JQZMwOBqVV7ofvlGM+e1ErVOV59tLB80EhsMuk9U24MF9dEE64Ju6XaQtmgFdKswJV
	lo3qEewxOcNK1jeptiQWUE2mFkx2XgaEz2PHcBON62ja0OKzAYoPRhwM7xFB//GD3KfqdY51RU+pA
	Rfozp5Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMU-0000000Bi1N-1Njh;
	Wed, 09 Dec 2026 10:57:26 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFMJ-0000000BhqT-2vDm
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 10:57:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 074E94E4192C;
	Wed,  9 Dec 2026 10:57:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C99DF601DE;
	Wed,  9 Dec 2026 10:57:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9090111ED0A3E;
	Wed, 09 Dec 2026 11:57:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796813833; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PLIi41PuWbz0tJE1BOVjhoU8/BxK5oENIwjAvUH7T+g=;
	b=wwsJ2/6RRtBzxIGwuphRJFX0ayXPxNxbLpxRhPtHHQB8P765bZS/7AtupZ0A6i50iBTeyh
	KCUQ3t3KD262MZywk7XCamNldLQkDBYdvjdazinrfwlT4de7jCflVXnotMSAg7xzOl3rm5
	mFtQiDNZlvmwAShyEdfruL5mQJDl1cbwl/7iMCdXiG8wXXmAwLxMvGEurap5ND0s8CmLEO
	eQOwwawdmMhwYhK+/NfTDW6/cRPSwLUDxlntM0LJ6Psn6zKcyTr+USYcGdqM+1bZMb9nRP
	aVBTqLDbXt55WSwev8fX+3dgsVMZSVLQx/JRXi4qN2TE5AlvvnEQijnoJE3zpQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Gabor Juhos <j4g8y7@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207-spinand-drop-status_ready-v1-1-e607ec3a3e0c@gmail.com>
References: <20261207-spinand-drop-status_ready-v1-1-e607ec3a3e0c@gmail.com>
Subject: Re: [PATCH] mtd: spinand: don't refer to the STATUS_READY bit
Message-Id: <179681383200.2410270.4071690520349221876.b4-ty@bootlin.com>
Date: Wed, 09 Dec 2026 11:57:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025716_130097_C5237323 
X-CRM114-Status: UNSURE (   8.92  )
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

T24gTW9uLCAwNyBEZWMgMjAyNiAxNjoyNDowNiArMDEwMCwgR2Fib3IgSnVob3Mgd3JvdGU6Cj4g
VGhlIHNwaW5hbmRfd2FpdCgpIGZ1bmN0aW9uIGNoZWNrcyB3aGV0aGVyIHRoZSBTVEFUVVNfQlVT
WSBiaXQgaXMgc2V0IGluCj4gdGhlIHN0YXR1cyByZWdpc3RlciwgaG93ZXZlciBhbiBpbnRlcm5h
bCBjb21tZW50IGFuZCB0aGUga2VybmVsZG9jIG9mIHRoZQo+IGZ1bmN0aW9uIHJlZmVycyB0byB0
aGUgU1RBVFVTX1JFQURZIGJpdCwgd2hpY2ggaXMgbm90IGRlZmluZWQgYW55d2hlcmUuCj4gCj4g
VXBkYXRlIGJvdGggdGhlIGRvYyBhbmQgdGhlIGNvbW1lbnQgdG8gcmVmZXJlbmNlIHRvIHRoZSBT
VEFUVVNfQlVTWSBiaXQuCj4gCj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2VzLgo+IAo+IFsuLi5dCgpB
cHBsaWVkIHRvIG5hbmQvbmV4dCwgdGhhbmtzIQoKWzEvMV0gbXRkOiBzcGluYW5kOiBkb24ndCBy
ZWZlciB0byB0aGUgU1RBVFVTX1JFQURZIGJpdAogICAgICBjb21taXQ6IDkxZDY3ZTljYjkwN2M4
NWFkMTllMjNiYmI1NjU3ZjQ2NzgzM2M1MzIKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxl
IG9uIG10ZC9saW51eC5naXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlk
ZWQgdGhhdCBubyByb2JvdCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXD
qGwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
