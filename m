Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26AD606A69A
	for <linux-mtd@archiver.kernel.org>; Tue,  8 Dec 2026 18:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P9HpIwLi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i+kcRR6B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VrMAGElEkg7ikzj8lucx8Uytk2jJbUxR+gk/WIzKAcw=; b=P9HpIwLictX/nS/XWkvHCguLfb
	RSMvrroDLaE7p6nh6nwF3U8Tb7oaYGVonNvLekRnPvBxXA3/A0q0gkSsM+hZYf4PWiTe5R/UR63MN
	e7yg7fIGk9qrQ7EfUSxi0rYkjY3+MeddLh/wgAJLX5JUHsi1DjHHMimCb5yWjj7yBZuNrewa6CiWa
	pmGSc/6yIu0Cba0sTsy4V+vitra3jkCUR7QSmJEFcz9JXnbYkTlhVlTaHXzESbRQKHH8kvKX2ROkb
	yljnLLAck3ugm6yOiaqisw0g+vN8O0fXf4Lc2pCGR9sszAVPyWLUx9YXkzJdrPZNFeeqxIWehq5yY
	l9mOne9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazsS-00000009yBC-0KHu;
	Tue, 08 Dec 2026 18:25:24 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazsK-00000009y8t-1X2J
	for linux-mtd@lists.infradead.org;
	Tue, 08 Dec 2026 18:25:19 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 67BA6C08C98;
	Tue,  8 Dec 2026 18:25:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70F9660259;
	Tue,  8 Dec 2026 18:25:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DF19111ED0085;
	Tue, 08 Dec 2026 19:24:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796754306; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=S0iYqrY7cJcEEmp0HxKkI78n8Xbz/REmb8z1E63q7jI=;
	b=i+kcRR6BKvQkjdj4rCEP6VJOiis/onKs2U+l4/4tOWwkOklIRR2uvNpVThQImV58zv+Z8n
	vLrZtoxqdg39vQNY9t/M8bfBe5ERb27YI2jcHuN6JpZoOBGInHI99qf2psjzgcc4X/Date
	URMsAh82cf3urAElrHxUJCptLptEJbV5qA1m0u7H1cHQdUzaPLDtRib1nZnQcHgU2mCjWA
	5PbNlHdSWzpVvZY50JxXVpp882hoJDYoXL7Stl+o7Tb4FqOPl9HtMkoP5bADB8T6UhDerT
	f3yUan+4B2ow91nJ0+UPex2FY8MyVzvhTpnTTHp7LlE9L9j4Br2nS17tq3QkSQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  linux-arm-kernel@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Abhishek Sahu <absahu@codeaurora.org>,
  Andy Gross <agross@codeaurora.org>,  Archit Taneja
 <architt@codeaurora.org>,  Artem Bityutskiy
 <artem.bityutskiy@linux.intel.com>,  Bastian Hecht
 <hechtb@googlemail.com>,  Boris Brezillon <bbrezillon@kernel.org>,  Brian
 Norris <computersforpeace@gmail.com>,  David Woodhouse
 <David.Woodhouse@intel.com>,  Gabor Juhos <j4g8y7@gmail.com>,  Guennadi
 Liakhovetski <g.liakhovetski@gmx.de>,  Harvey Hunt
 <harveyhuntnexus@gmail.com>,  Hui-Ping Chen <hpchen0nvt@gmail.com>,  Kees
 Cook <kees+treewide@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-mips@vger.kernel.org,  linux-mtd@lists.infradead.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Md Sadre Alam <quic_mdalam@quicinc.com>,
  Paul Cercueil <paul@crapouillou.net>,  Richard Weinberger
 <richard@nod.at>,  Stephen Boyd <sboyd@codeaurora.org>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Vipin Kumar <vipin.kumar@st.com>,  Viresh
 Kumar <vireshk@kernel.org>
Subject: Re: [PATCH 00/10] mtd: nand: Fix 10 critical and high bugs across
 NAND drivers
In-Reply-To: <20261208140620.GW12361@kernel.org> (Lee Jones's message of "Tue,
	8 Dec 2026 14:06:20 +0000")
References: <20261207133948.3527519-1-lee@kernel.org>
	<87se086p5y.fsf@bootlin.com> <20261208140620.GW12361@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 19:24:54 +0100
Message-ID: <87bj6v7hqh.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102517_392643_D1D0CA15 
X-CRM114-Status: GOOD (  12.71  )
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

T24gMDgvMTIvMjAyNiBhdCAxNDowNjoyMCBHTVQsIExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+
IHdyb3RlOgoKPiBPbiBUdWUsIDA4IERlYyAyMDI2LCBNaXF1ZWwgUmF5bmFsIHdyb3RlOgo+Cj4+
IEhpIExlZSwKPj4gCj4+IE9uIDA3LzEyLzIwMjYgYXQgMTM6Mzg6NTMgR01ULCBMZWUgSm9uZXMg
PGxlZUBrZXJuZWwub3JnPiB3cm90ZToKPj4gCj4+ID4gVGhlc2UgaXNzdWVzIHdlcmUgcmVwb3J0
ZWQgYnkgU2FzaGlrby4KPj4gPgo+PiA+IFRoaXMgc2VyaWVzIGFkZHJlc3NlcyB0ZW4gY3JpdGlj
YWwgYW5kIGhpZ2ggaXNzdWVzIGFjcm9zcyBJbmdlbmljLAo+PiA+IFF1YWxjb21tLCBRUElDLCBS
ZW5lc2FzIEZMQ1RMLCBGU01DLCBhbmQgTnV2b3RvbiBNQTM1RDEgTkFORCBkcml2ZXJzLAo+PiA+
IGdyb3VwZWQgYnkgZHJpdmVyLiAgVGhlIGZpeGVzIGNvdmVyIEVDQyByZWdpc3RlciBvZmZzZXRz
LCByZXR1cm4gY29kZXMsCj4+ID4gYW5kIGJ1ZmZlciBib3VuZHMsIHJhdyByZWFkIGFuZCBiYWQt
YmxvY2sgZXJyb3IgaGFuZGxpbmcsIGNvbW1hbmQKPj4gPiBkZXNjcmlwdG9yIHZhbGlkYXRpb24s
IERNQSBjb21wbGV0aW9uIGFuZCB1bm1hcCBwYXRocywgYW5kIHBlci1jaGlwCj4+ID4gc3VicGFn
ZSBidWZmZXIgYWxsb2NhdGlvbi4KPj4gCj4+IFRoYW5rcyBmb3IgYWRkcmVzc2luZyB0aG9zZS4g
SSBiZWxpZXZlIHBhdGNoZXMgMiwgNCwgNSwgNywgOCBhcmUgZmluZQo+PiAoYXQgbGVhc3QpLCB0
aGVyZSBpcyBhIGJpdCBvZiByZXdvcmsgcmVxdWlyZWQgb24gdGhlIG90aGVycyBzbyBJJ2xsIGxl
dAo+PiB5b3Ugc2V0IHVwIGEgdjIgZm9yIHRoYXQuCj4KPiBXb3VsZCB5b3UgbGlrZSBtZSB0byBz
dWJtaXQgdGhlIHdob2xlIHNldCBhZ2Fpbiwgb3IganVzdCB0aGUgcmV3b3JrZWQgb25lcz8KCkkg
aGF2ZW4ndCBwaWNrZWQgdXAgYW55IG9mIHRob3NlIHBhdGNoZXMgeWV0LCBzbyBwbGVhc2UgcmVz
ZW5kIHRoZSB3aG9sZQpzZXJpZXMuCgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
