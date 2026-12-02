Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D49606A31A
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 11:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=beBez9nA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1EGg0uI7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WuSIf7TNWdyYv1y1QVu2I8ZR4YpbNS9j8N3b6PiRuSo=; b=beBez9nANWRxI+GOxSqo5hgmvt
	CexGhNL+ocND+JTubWZJKWmits3f29L6inbDKbjtC8lBi2g1DPLshi45F65ErN/nVX5dshY5eKwx/
	wvk+D2N7XGGWa1pagm5MEUPzjWOtRI4phfBi7UpJnKpg1w+vZSzzh4zRla6pimcevGqUOVLL1O1Y6
	LhWfoobWOWg8Nprn6qTMvm+3u2ExAPD/5XpEUUPln0PnjxxKP+D3wkwc4Ek0P+kJuZYni8uaAiiHJ
	y6WyGc8pfRaJYlaNIO5kPXzx9M0Aj9i+5rMz+MeUPsAUqzwY1aUmXWOOLPw6EaWzb6YrpU8jGZdnu
	SiGleVxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiv5-0000000BN3L-2JhE;
	Wed, 02 Dec 2026 11:54:43 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiv1-0000000BN0y-466W
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 11:54:41 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1C669C2AC48;
	Wed,  2 Dec 2026 11:54:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F10D56075F;
	Wed,  2 Dec 2026 11:54:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6807311EA1797;
	Wed, 02 Dec 2026 12:54:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796212469; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aJAATmRqAEyZC5JjGORjzIlMfd297oGDtM8IdC5AIHc=;
	b=1EGg0uI7bGYnpgYIMFYCN2Ik+wsHkCuMRboGfmAcMtmThBlKPoQhdnzwz4ThZVj7ARZshP
	JcRNkXA29RGBJUvuygLp4TP8AlB0Tc1PMNcEEp/shA/LTrtk0tqmV4+mVtEd6Od7r/zFyY
	lE9N7sfswBqBO0FmHOl3DZv7/y5wMcWyK5mkL8+pNZHYYnnSV9bLxucCxne84ijND20Y2z
	iBTJC0Su4chistChIhxuokJo/JGpR6wTAnfiJeamUWtZAzbQPYshgH02rvQTtleMQh1NWy
	NZgdYCvjVY4CWhWuZnfH4HgySSq4eb92vyy1BY/1uvx06IKFOKLU1yTPeK6J4Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: Mark Brown <broonie@kernel.org>,  Liang Yang <liang.yang@amlogic.com>,
  Feng Chen <feng.chen@amlogic.com>,  Xianwei Zhao
 <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor Dooley
 <conor.dooley@microchip.com>,  Valentina Fernandez
 <valentina.fernandezalanis@microchip.com>,  Daire McNamara
 <daire.mcnamara@microchip.com>,  Haibo Chen <haibo.chen@nxp.com>,  Jyan
 Chou <jyanchou@realtek.com>,  Yu-Chun Lin <eleanor.lin@realtek.com>,
  Maxime Coquelin <mcoquelin.stm32@gmail.com>,  Alexandre Torgue
 <alexandre.torgue@foss.st.com>,  Pratyush Yadav <pratyush@kernel.org>,
  Michael Walle <mwalle@kernel.org>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  Richard Weinberger <richard@nod.at>,
  Vignesh Raghavendra <vigneshr@ti.com>,  Tudor Ambarus
 <tudor.ambarus@linaro.org>,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Nicolas Ferre
 <nicolas.ferre@microchip.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Matthias Brugger <matthias.bgg@gmail.com>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Yogesh Gaur <yogeshgaur.83@gmail.com>,  Chris Packham
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  Michal Simek <michal.simek@amd.com>,  Thomas
 Petazzoni <thomas.petazzoni@bootlin.com>,  Alvin Zhou
 <alvinzhou@mxic.com.tw>,  Cheng Ming Lin <chengminglin@mxic.com.tw>,
  linux-spi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-riscv@lists.infradead.org,
  linux-stm32@st-md-mailman.stormreply.com,
  linux-arm-kernel@lists.infradead.org,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  linux-mediatek@lists.infradead.org,
  openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 15/35] spi: fsl-qspi: Consume dummy cycles directly
In-Reply-To: <20261130112408.koedt4v4jkh5gyh2@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 19:24:08 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-15-5c93f5e5d630@bootlin.com>
	<20261130112408.koedt4v4jkh5gyh2@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:54:10 +0100
Message-ID: <87v75bnbj1.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035440_160056_297D6323 
X-CRM114-Status: UNSURE (   9.40  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMzAvMTEvMjAyNiBhdCAxOToyNDowOCArMDgsIEJvdWdoIENoZW4gPGhhaWJvLmNoZW5Ab3Nz
Lm54cC5jb20+IHdyb3RlOgoKPiBPbiBGcmksIE5vdiAyNywgMjAyNiBhdCAwMzoyMjozN1BNICsw
MTAwLCBNaXF1ZWwgUmF5bmFsIHdyb3RlOgo+PiBUaGUgY29udHJvbGxlciBwcm9ncmFtcyB0aGUg
ZHVtbXkgcGhhc2UgaW4gY2xvY2sgY3ljbGVzLCBidXQgdGhlIGRyaXZlcgo+PiBjb252ZXJ0cyB0
aGUgbGVnYWN5IGR1bW15IGJ5dGUgY291bnQgaW50byBjeWNsZXMuIEFkdmVydGlzZSB0aGUKPj4g
ZHVtbXlfY3ljbGVzIGNhcGFiaWxpdHkgYW5kIHVzZSBvcC0+ZHVtbXkubmN5Y2xlcyBkaXJlY3Rs
eS4KPj4gCj4+IFNpZ25lZC1vZmYtYnk6IE1pcXVlbCBSYXluYWwgPG1pcXVlbC5yYXluYWxAYm9v
dGxpbi5jb20+Cj4KPiBUZXN0IG9uIGlteDZ1bGwtMTR4MTQgZXZrIGJvYXJkIHdpdGggb25lIDQg
Yml0IHNwaS1ub3Igd2l0aCB0aGUgZm9sbG93aW5nIHBhcmFtczoKPiBTbzogCj4gUmV2aWV3ZWQt
YW5kLVRlc3RlZC1ieTogSGFpYm8gQ2hlbiA8aGFpYm8uY2hlbkBueHAuY29tPgoKTmljZSEgVGhh
bmsgeW91IHZlcnkgbXVjaCBmb3IgdGVzdGluZyAoYW5kIHJldmlld2luZykhCgpJJ20gbm90IHN1
cmUgdGhpcyBkb3VibGUgdGFnIGV4aXN0cy4gSSB3aWxsIGluc3RlYWQgcGljay11cDoKUmV2aWV3
ZWQtYnk6IEhhaWJvIENoZW4gPGhhaWJvLmNoZW5AbnhwLmNvbT4KVGVzdGVkLWJ5OiBIYWlibyBD
aGVuIDxoYWliby5jaGVuQG54cC5jb20+CgpUaGFua3MsCk1pcXXDqGwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vz
c2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1tdGQvCg==
