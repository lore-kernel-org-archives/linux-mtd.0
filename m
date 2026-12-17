Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF3B606A332
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 11:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mr2RXma6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d39+NjLr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rxdnIdrOvuSSIMVBhS4MFDU49X5WfziNss6Yly0gOus=; b=Mr2RXma6IDQap1Rgn6a5X7WoH8
	lhAUv+/mroJhlfD7Ydq05Mwy/weD5yTpd+++nRZdcXJGawyWoaCibMtx65tFZcM8v+OU0D70jvN1Q
	T3r6eSxYORpGhQnWQXMUHkOmjnuhQPrcU70e0fdKoro72HixHN7RvNZ5CjZEsIUVhzG5HOXBdLtFN
	aVKyFg/kYrL9RlZ/1axebhoXb59EFmZnx7ANOjLuGPc3cZ/MZsFoctBF/6CshqT/gHEZ6E87Dl2C4
	fLNHZN3K9Ze/e7erBZyGTZsCfNFdCS7VYzrMBYGMJXobXPDhsBS6Jz0rM0MnWDkkSpw095NRhIeFY
	fVeSn2SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cL-0000000GYO8-0SS8;
	Thu, 17 Dec 2026 11:25:49 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9cH-0000000GYMh-4AsK
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 11:25:47 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 531351A1AF6;
	Thu, 17 Dec 2026 11:25:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21EEE604ED;
	Thu, 17 Dec 2026 11:25:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 86EBC103C0B34;
	Thu, 17 Dec 2026 12:25:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797506737; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xWo6JkRR8+ua3dnaTCj/1B+Yy0T5kL0IoXnAGRMDWYE=;
	b=d39+NjLr6CSxMjRjVdX2BEQUdXSu91+/7sDH42wvoB8rKYROCF9C4SVK9PJOMG0pFbNEL+
	h5i4eQorE9ujjAdP32YEve+Tz0Z8zmzaB25HdFikheYGnAfakOU588834sAyGUrWtacnDG
	UBRzPJ+NuIo7pMQYWugXvXZpQNXOD4Zrdfjg2AoRCigtTYi2lKyjZMUgVZ5KE0RiDT/p9L
	xEdV36Ess124EKzsSeklbm3G2kxcQCa3rQrE5i/MQ8MGk3TxvOCLRyGifCHdw/deNMVDyS
	ybNj80NXZTPVTBKGWtkXZ3enxYjzwcGH8iv1fL8aC6mcRzqfxOR+EH7GZxC/Dw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 linux-arm-kernel@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abhishek Sahu <absahu@codeaurora.org>, 
 Andy Gross <agross@codeaurora.org>, Archit Taneja <architt@codeaurora.org>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>, 
 Bastian Hecht <hechtb@googlemail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, Gabor Juhos <j4g8y7@gmail.com>, 
 Guennadi Liakhovetski <g.liakhovetski@gmx.de>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Hui-Ping Chen <hpchen0nvt@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-mtd@lists.infradead.org, Manivannan Sadhasivam <mani@kernel.org>, 
 Md Sadre Alam <quic_mdalam@quicinc.com>, 
 Paul Cercueil <paul@crapouillou.net>, Richard Weinberger <richard@nod.at>, 
 Stephen Boyd <sboyd@codeaurora.org>, 
 Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Vipin Kumar <vipin.kumar@st.com>
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
Subject: Re: [PATCH v2 00/10] mtd: nand: Fix Critical and High issues
 reported by Sashiko
Message-Id: <179750673033.120437.2727359542153670614.b4-ty@bootlin.com>
Date: Thu, 17 Dec 2026 12:25:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032546_709153_5BEA514D 
X-CRM114-Status: UNSURE (   8.58  )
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

T24gVGh1LCAxMCBEZWMgMjAyNiAxMjowMzoyNCArMDAwMCwgTGVlIEpvbmVzIHdyb3RlOgo+IFRo
ZXNlIGlzc3VlcyB3ZXJlIHJlcG9ydGVkIGJ5IFNhc2hpa28uCj4gCj4gVGhpcyBzZXJpZXMgYWRk
cmVzc2VzIHRlbiBDcml0aWNhbCBhbmQgSGlnaCBzZXZlcml0eSByZXBvcnRzIGFjcm9zcyB0aGUK
PiBNVEQgcmF3IE5BTkQgYW5kIFFQSUMgZHJpdmVycywgcmViYXNlZCBvbnRvIG10ZC9uYW5kL25l
eHQuICBUaGUgZml4ZXMKPiBjb3ZlciBJbmdlbmljIEJDSCByZWdpc3RlciBvZmZzZXQgYW5kIEVD
QyBlcnJvci1jb3JyZWN0aW9uIGJvdW5kcywKPiBRdWFsY29tbSBOQU5EIHJhdyBjb2Rld29yZCBs
ZW5ndGgsIGJhZC1ibG9jayBlcnJvciBwcm9wYWdhdGlvbiwgYW5kIEJBTQo+IERNQSBkZXNjcmlw
dG9yIGxpZmVjeWNsZSwgUmVuZXNhcyBTSCBGTENUTCBETUEgY29tcGxldGlvbiBhbmQgdW5tYXAK
PiBoYW5kbGluZywgRlNNQyBkZWFkIERNQSByZW1vdmFsLCBhbmQgTnV2b3RvbiBNQTM1IGNvbnRy
b2xsZXIgc3VicGFnZQo+IGJ1ZmZlciBzaXppbmcuCj4gCj4gWy4uLl0KCkFwcGxpZWQgdG8gbmFu
ZC9uZXh0LCB0aGFua3MhCgpbMDEvMTBdIG10ZDogcmF3bmFuZDogaW5nZW5pYzogRml4IEJDSF9C
SEVSUm4gcmVnaXN0ZXIgb2Zmc2V0IGluIGp6NDcyNWJfY29ycmVjdCgpCiAgICAgICAgY29tbWl0
OiA5MjU1ODAzZjA2YTdhM2Y3ZDJhN2I5ZjU4OTNmOGY3YjI3Mjg5NTdkClswMi8xMF0gbXRkOiBy
YXduYW5kOiBpbmdlbmljOiBSZXR1cm4gY29ycmVjdGVkIGJpdGZsaXAgY291bnQgaW4gano0NzI1
Yl9jb3JyZWN0KCkKICAgICAgICBjb21taXQ6IDdiMTk1MmYyNzI5NTk3MjY4Y2NkYzI5OGQwNDYw
MTU2YTk0OTg4N2IKWzAzLzEwXSBtdGQ6IHJhd25hbmQ6IGluZ2VuaWM6IEJvdW5kIGJ5dGUgb2Zm
c2V0IGluIGp6X25hbmRfY29ycmVjdF9kYXRhKCkKICAgICAgICBjb21taXQ6IDE4NGNkN2FlNDVj
NjgxYTNiNTAzOGUyM2I0ODFhZTlhZWI2MzFhNmQKWzA0LzEwXSBtdGQ6IHJhd25hbmQ6IHFjb206
IFBhc3MgcmF3X2N3IHRvIG5hbmRjX3NldF9yZWFkX2xvYygpIG9uIHJhdyByZWFkcwogICAgICAg
IGNvbW1pdDogN2I3Y2E3ZjhhYzNkOTQ4ZjUzNzE3NGYyZTBlNDRhNmQ5YzE5N2ExNgpbMDUvMTBd
IG10ZDogcmF3bmFuZDogcWNvbTogUHJvcGFnYXRlIHJlYWQgZXJyb3JzIGluIHFjb21fbmFuZGNf
YmxvY2tfYmFkKCkKICAgICAgICBjb21taXQ6IGIxNTM5NTJkZmY4ZDU4MjhlMjdmNTAzNzAyOGYx
NmEzNTdmNDE1ZDEKWzA2LzEwXSBtdGQ6IG5hbmQ6IHFwaWNfY29tbW9uOiBDbGVhciBhbmQgdmFs
aWRhdGUgbGFzdF9jbWRfZGVzYyBiZWZvcmUgc3VibWlzc2lvbgogICAgICAgIGNvbW1pdDogMGEz
NDAyODM4OGQ3OGVmYjYzZmJkZWMxOTkzNmYxYThkYzQ5OGQ2ZApbMDcvMTBdIG10ZDogcmF3bmFu
ZDogc2hfZmxjdGw6IFJlaW5pdGlhbGlzZSBkbWFfY29tcGxldGUgYmVmb3JlIERNQSBzdWJtaXNz
aW9uCiAgICAgICAgY29tbWl0OiA5MmYyMmE0NDhmZDZjOWE5Y2U3ODRmMDhlNDQyMGJhYWFjODQy
OGVlClswOC8xMF0gbXRkOiByYXduYW5kOiBzaF9mbGN0bDogRml4IERNQSB1bm1hcCBvbiBtYXBw
aW5nIGFuZCBwcmVwIGVycm9ycwogICAgICAgIGNvbW1pdDogOTAwYzQ5NDRmNWMzY2QxYTA2MDU2
NzE4ZmMwZTU4NjU2MmU3NGI3ZgpbMDkvMTBdIG10ZDogcmF3bmFuZDogZnNtYzogUmVtb3ZlIHVu
cmVhY2hhYmxlIERNQSBzdXBwb3J0CiAgICAgICAgY29tbWl0OiAzY2JkZjY4N2IxZjg5ZjY4YzYz
Njg1YjA5YWYyODE1ZTQzOWFmZTIzClsxMC8xMF0gbXRkOiByYXduYW5kOiBudXZvdG9uOiBHcm93
IGNvbnRyb2xsZXIgc3VicGFnZSBidWZmZXIgZm9yIGxhcmdlciBjaGlwcwogICAgICAgIChubyBj
b21taXQgaW5mbykKClBhdGNoZShzKSBzaG91bGQgYmUgYXZhaWxhYmxlIG9uIG10ZC9saW51eC5n
aXQgYW5kIHdpbGwgYmUKcGFydCBvZiB0aGUgbmV4dCBQUiAocHJvdmlkZWQgdGhhdCBubyByb2Jv
dCBjb21wbGFpbnMgYnkgdGhlbikuCgpLaW5kIHJlZ2FyZHMsCk1pcXXDqGwKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRp
c2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtbXRkLwo=
