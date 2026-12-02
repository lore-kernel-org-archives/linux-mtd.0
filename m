Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AF1606A322
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 11:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AVpU2KlR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=c2dvZ+da
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WyvELvNblDxDJ5KEV7kCR6a+63vwiRel+lRscpO4VwQ=; b=AVpU2KlR2Nnf0G1j+twtZbYouf
	6WSnS75dd6lKCp2yl6/wgVdg9CLAwK7Cr7JPLpZ7DaQ7MMp1Ga5+yTHnA0JT/y/nQ16yhunzy7Bsw
	KNwjtlAgi/zMPUvXoBj3nOzgp6i5kTDX+BsbaXzyXK69camd0SD7aaoQEBPSd8XzblvYtfku3i6RK
	Kit83ShknAK4bSBufmH0j5TF4UBQ1Mh0dtMVcOL4E5TUmAZAA41bINfECaFdumcwafXyBMcQRaFaV
	28mDaS8gF8z42xMLB3bnBzlbE4KIWQ+rZz/u7dHCIkqAEBOCBwQHG9vrZhpEfphPJIGMwuoAAa31r
	llP3S+RA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiTC-0000000BIgs-0u1Z;
	Wed, 02 Dec 2026 11:25:54 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiT9-0000000BIfZ-2EnA
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 11:25:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5EF191A18DD;
	Wed,  2 Dec 2026 11:25:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 25A136075F;
	Wed,  2 Dec 2026 11:25:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8EB5511EA2A4E;
	Wed, 02 Dec 2026 12:25:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796210743; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NnqC9MEABjmx8T2mFqOZz3y0/5tZqMwa0x9AJngIlTM=;
	b=c2dvZ+dat1EV2MIaEU8PWOfqVewPoLhGF6S9uYyf0rPuwLyldLIlFTudg/7bWbzG7JYnjC
	oYhLRGpAPwSs9lO1WrA8PhLxQ/PUh3FUTGxjdjH8G0gjO9+4iH54+YNED3e+bq+IPA7koA
	/ukHt7XUCwy2JvohFXogkLRk4n6OMN2SCu80biz2HTW6MEliwS21hbCZRtVIBTmeFfLH3A
	ncTm2nRyI2Y3vk2kg/+10K8WL1bixg3ZKDoOdFW4S2CeYkF8t/voc4k/yOeMsA730N2kUJ
	SB+26AtTSfs0tm724twS91MJ+Db4OeW7+QZFaRZWBs1XheIuTBkd9AosBc/Pww==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org,  Eric Curtin <eric.curtin@docker.com>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org
Subject: Re: [RFC PATCH v2 02/13] mtd: mtdswap: Initialise mtdswap_ops with
 a page size variable
In-Reply-To: <20261202031647.1690622-3-ericcurtin17@gmail.com> (Eric Curtin's
	message of "Wed, 2 Dec 2026 03:16:23 +0000")
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
	<20261202031647.1690622-3-ericcurtin17@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:25:41 +0100
Message-ID: <87a4mnorey.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_032551_713339_A8870389 
X-CRM114-Status: GOOD (  10.30  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDIvMTIvMjAyNiBhdCAwMzoxNjoyMyBHTVQsIEVyaWMgQ3VydGluIDxlcmljY3VydGluMTdA
Z21haWwuY29tPiB3cm90ZToKCj4gRnJvbTogRXJpYyBDdXJ0aW4gPGVyaWMuY3VydGluQGRvY2tl
ci5jb20+Cj4KPiBXaXRoIGFybTY0IGJvb3QtdGltZSBwYWdlIHNpemUgc2VsZWN0aW9uIFBBR0Vf
U0laRSBpcyBub3QgYQo+IGNvbXBpbGUtdGltZSBjb25zdGFudCwgc28gaXQgY2Fubm90IGJlIHVz
ZWQgaW4gdGhlIHN0YXRpYyBpbml0aWFsaXNlcgo+IG9mIG10ZHN3YXBfb3BzLCB3aG9zZSAuYmxr
c2l6ZSBpcyBQQUdFX1NJWkUuCj4KPiBEZWZpbmUgdGhlIHN0cnVjdHVyZSB3aXRoIERFRklORV9H
TE9CQUxfUEFHRV9TSVpFX1ZBUigpLCB3aGljaAo+IGluaXRpYWxpc2VzIGl0IGF0IGJvb3Qgd2hl
biB0aGUgcGFnZSBzaXplIGlzIG5vdCBmaXhlZCBhbmQgaXMgYW4KPiBvcmRpbmFyeSBzdGF0aWMg
aW5pdGlhbGlzZXIgb3RoZXJ3aXNlLgo+Cj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2UgZm9yIGNvbXBp
bGUtdGltZSBwYWdlIHNpemVzLgo+Cj4gU2lnbmVkLW9mZi1ieTogRXJpYyBDdXJ0aW4gPGVyaWMu
Y3VydGluQGRvY2tlci5jb20+CgpBY2tlZC1ieTogTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5h
bEBib290bGluLmNvbT4KCkkgYmVsaWV2ZSB0aGlzIHBhdGNoIGhhcyB2ZXJ5IGxpdHRsZSBjaGFu
Y2UgdG8gY29uZmxpY3Qgd2l0aCB0aGUgTVRECnRyZWUsIHNvIGl0IGNhbiBiZSBjYXJyaWVkIHRo
cm91Z2ggdGhlIG1tIHRyZWUgb25jZSB0aGUgc2VyaWVzIHdpbGwgYmUKYXBwbGllZC4KClRoYW5r
cywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
