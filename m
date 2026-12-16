Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B3E606A320
	for <linux-mtd@archiver.kernel.org>; Wed, 16 Dec 2026 16:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FkvoEW/P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vCP1e6tS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=79nW0qLRzhUCwMm8f3B4Jd8mOuslp8VEZMBIah49HjQ=; b=FkvoEW/PW1RTTaPE3IUa1UPF6D
	r92eAgb0IBCUm0O/tHqDlhFgGgNrx65iOAoRwJguWUHnS8d3Oh3p2feF3B2qfO6gv836SMudSX10v
	q5fT4lBzIgq1SSuQf3OAAacyuzdpXZupPo3nVeTWrLw9icA8gavN/yMM9AXhupGP5AU+pTuW3e1Rp
	VMGIspX+yQYH/ifKuRtdF1EXQSZIywXmhIJakibiYxcd/5hnWVYQM5uHCXlz7kcehzNHRxb/ZLGCC
	YkrU9lhw6T3M+2MUB5fX5kAwww99UpulzdXKMTIgjDJS+V0h/zEPRDLuh/lV7YKazajTs+lhp20ty
	F5gWyjMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrfh-0000000EL6a-2TO6;
	Wed, 16 Dec 2026 16:16:05 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrfd-0000000EL62-32tn
	for linux-mtd@lists.infradead.org;
	Wed, 16 Dec 2026 16:16:03 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 963A54E419E2;
	Wed, 16 Dec 2026 16:15:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6B0AA60887;
	Wed, 16 Dec 2026 16:15:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE751103C1F82;
	Wed, 16 Dec 2026 17:15:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797437757; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=sLsy8WPdEgQpEscLgQqRJgqf2muf4RreTo0xJ3zRKhQ=;
	b=vCP1e6tS8pMvFsHLmgNoTNy3sALRWouG+0C3DhOgAQzAA74TLBd9X0lcG4jzUX/R90+eMz
	Uwm2VCdTbVYiHYXaDRQpKTCbPpVtrQIpfM4m3d1yGUoqTTP/VOO9pE2AsoqKgO/8PTINre
	FgX+FV8SfTmLUifWA8bF6yIPCZcFe+ULDGPaiWspc5Ek+JEbRRJpwEvcxBOg/Q5Lq/9Y6T
	5WPHz3lMGVT/iZEg2MV1WVfm6ggBTJUO9FBWZLmiogd4FMK4yEyPxXfkUlMLALeHlnuOiw
	SpgqWdbzjkr6PmxFJavsJGKzP4drS1iJsH2AZ9OfXlHskvAC1dwfsuyYgpbJPQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: sashiko-reviews@lists.linux.dev,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Kees Cook <kees@kernel.org>,
  Tony Luck <tony.luck@intel.com>,  "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,  WeiXiong Liao <gmpy.liaowx@gmail.com>,
  linux-mtd@lists.infradead.org
Subject: Re: mtd: mtdpstore: dumps corrupted or lost when zones are reused
In-Reply-To: <20261216153730.323489-2-aambrozewicz@nvidia.com> (Adrian
	Ambrozewicz's message of "Wed, 16 Dec 2026 16:37:31 +0100")
References: <20261216131424.3587061-2-aambrozewicz@nvidia.com>
	<sashiko-outbox-273072@kernel.org>
	<20261216142836.712601-2-aambrozewicz@nvidia.com>
	<87zeu58e3o.fsf@bootlin.com>
	<20261216153730.323489-2-aambrozewicz@nvidia.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 17:15:53 +0100
Message-ID: <87sdzx6w1y.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081601_900058_C84BFB78 
X-CRM114-Status: GOOD (  11.25  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTYvMTIvMjAyNiBhdCAxNjozNzozMSArMDEsIEFkcmlhbiBBbWJyb3pld2ljeiA8YWFtYnJv
emV3aWN6QG52aWRpYS5jb20+IHdyb3RlOgoKPiBIaSBNaXF1w6hsLAo+Cj4gT24gV2VkLCBEZWMg
MTYsIDIwMjYgYXQgMDQ6MDA6NDNQTSArMDEwMCwgTWlxdWVsIFJheW5hbCB3cm90ZToKPj4gVGhh
bmtzIGZvciB0aGUgYnVnIHJlcG9ydCwgbWF5YmUgc29tZW9uZSB3aWxsIHBpY2sgdGhpcyB1cCwg
YnV0IHNpbmNlCj4+IHRoaXMgaGFzIGFscmVhZHkgYmVlbiB0aHJvdWdoIGEgbnVtYmVyIG9mIGN5
Y2xlcyBvbiB5b3VyIHNpZGUsIHdoeSBub3QKPj4gc3VibWl0dGluZyBhIHByb3BlciBzZXJpZXM/
IEkgZG9uJ3QgbWluZCBpZiBub3QgYWxsIGlzc3VlcyBhcmUgcmVzb2x2ZWQsCj4+IGJ1dCB0aGUg
b25lcyB0aGF0IHlvdSBjYW4gZml4IGFyZSB3ZWxjb21lLgo+Cj4gVGhhbmsgeW91LCB0aGF0IGlz
IGtpbmQgb2YgeW91LCBhbmQgYSBwYXJ0aWFsIHNlcmllcyBtYWtlcyBpdCBtdWNoCj4gZWFzaWVy
IGZvciBtZS4gSSBwbGFuIHRvIHR1cm4gdGhlIGZpeGVzIEkgY2FuIHRlc3QgaW50byBhIHByb3Bl
cgo+IHNlcmllcywgYW5kIHRoZSBjb3ZlciBsZXR0ZXIgd2lsbCBsaXN0IHRoZSBpc3N1ZXMgaXQg
bGVhdmVzIG9wZW4uCj4KPiBQbGVhc2UgZXhwZWN0IGEgZmV3IHdlZWtzIG9mIHNpbGVuY2UgZmly
c3QsIHRob3VnaC4gVGhlIGhvbGlkYXkgYnJlYWsKPiBpcyBjbG9zZSBhbmQgb3RoZXIgcHJpb3Jp
dGllcyBjb21lIGZpcnN0IHVudGlsIHRoZW4sIHNvIEkgZXhwZWN0IHRvCj4gZ2V0IGJhY2sgdG8g
dGhpcyBpbiBKYW51YXJ5LgoKWWVzLCBubyBwcm9ibGVtLgoKQ2hlZXJzLApNaXF1w6hsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgg
TVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
