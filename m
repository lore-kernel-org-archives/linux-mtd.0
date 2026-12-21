Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB997606A336
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 16:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0JyS73i3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bx2HzUC6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pjH1rxAE/vpUs7Ian23jTEkmStmAd2D2OuiXavH4hVI=; b=0JyS73i3ONOD0ECk/jdJEh9NxR
	SOYbLhnsoL4Uaqpqt5SVBNHXeMEgI0VxlVmkJYC4/1CdbrMkjd9rd5PoR1FrfHYFedjOPL7Zk4pam
	jGfD2+honX+3GzU4b4u7eTnUhTcM2fJZeQUEc/d4QC8VtXw5xqP9Q87wXgehJ7zY0CuWeQXi++ZS+
	ky7AJHgBPQNMTtfLsJwnxxSFFJ3b2/ipQTZj6uRWOzdOX5LV/gFwMa32FhtwQdvtYLUjVifur2yzY
	PS20lMjgYHg+AkZpIWxaQAXl9kTX86czS02VS35O60BoitTeoD25ZDCrYha4QxZAq5Wul4EY0t3YQ
	VNyx74gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffoN-00000008WXj-4Bn6;
	Mon, 21 Dec 2026 16:00:32 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffoI-00000008WWI-2vT2;
	Mon, 21 Dec 2026 16:00:30 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 627934E41A74;
	Mon, 21 Dec 2026 16:00:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 27BD560360;
	Mon, 21 Dec 2026 16:00:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E7FBB103C10FE;
	Mon, 21 Dec 2026 16:59:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797868817; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/6fQ+ibrHnTmXbkqR8++KvBMsNkMnCztmrNW6msHah8=;
	b=Bx2HzUC6P6cB0iW/YTueqKTqI9ELf1nDVC0Ftjq2tlCSveJylH7AesSw1zXgf5DYLPHSW8
	5OulSigpVxv0PhDJtj0pNZJcqDTScjMenpMnlh8QF6D+tkGLrpcGUJO97eL8r/WygDA3bp
	jmZhNivupM9pvW43wGfGw8inWVob7mSJ9Wib1dhJcKrlhCRAlgeuegMW5sYPxonuuDWIs0
	Q7dywYI5a8zAaLTCJeFYYNVOhY3IRT58GkLFmD3uRYiQ2fudbivjW6FKAqP+t9R+GdqDnq
	pEAD7H3xiHHVd4IeJxyCTLQrn2Rss9rDzbWOp89cI8LpaA2j4dou9EMwQZYEsA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
  Xianwei Zhao <xianwei.zhao@amlogic.com>,  Han Xu <han.xu@nxp.com>,  Conor
 Dooley <conor.dooley@microchip.com>,  Valentina Fernandez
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
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk> (Mark
	Brown's message of "Thu, 17 Dec 2026 18:22:50 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<d95e931f-0521-42db-85ac-a4d1fc4018fd@sirena.org.uk>
	<878q1nddxf.fsf@bootlin.com>
	<2a1bbc4a-63f9-40cd-89dc-91ea4f07b25e@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 16:59:56 +0100
Message-ID: <878q1iaakj.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_080026_896086_286846CD 
X-CRM114-Status: GOOD (  15.21  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTcvMTIvMjAyNiBhdCAxODoyMjo1MCBHTVQsIE1hcmsgQnJvd24gPGJyb29uaWVAa2VybmVs
Lm9yZz4gd3JvdGU6Cgo+IE9uIFRodSwgRGVjIDE3LCAyMDI2IGF0IDA2OjE3OjQ4UE0gKzAxMDAs
IE1pcXVlbCBSYXluYWwgd3JvdGU6Cj4KPj4gPiBQbGVhc2UgZG8gbm90IHN0YWNrIHNlcmllc2Vz
IG9uIHRvcCBvZiBvZiBlYWNoIG90aGVyIGxpa2UgdGhpcywKPj4gPiBlc3BlY2lhbGx5IG5vdCBl
bm9ybW91cyBvbmVzIGxpa2UgdGhpcy4gIEl0IG1ha2VzIGl0IGZhciB0b28gZGlmZmljdWx0Cj4+
ID4gdG8gdHJhY2sgd2hhdCBpcyBnb2luZyBvbi4KPgo+PiBUaGVzZSB3ZXJlIG1hcmtlZCBSRkMs
IEkgZGlkbid0IHRob3VnaHQgeW91IHdvdWxkIHRyeSB0byBhcHBseSB0aGVtLCBJCj4+IGluc3Rl
YWQgd2FudGVkIHRvIHNob3cgb2ZmIHdoYXQgd2FzIGdvaW5nIG9uIHNpbmNlIGl0IGlzIGEgcHJl
dHR5Cj4+IGltcGFjdGluZyBzZXJpZXMuCj4KPiBJIHRyYWNrIGV2ZXJ5dGhpbmcgd2l0aCBiNCBy
ZXZpZXcgd2hpY2ggd29ya3Mgd2l0aCB0aGluZ3MgaW4gZ2l0LCBhbmQKPiBmcmFua2x5IHNvIG1h
bnkgcGVvcGxlIGFyZSBzZW5kaW5nIHRoaW5ncyBpbiB2YXJpb3VzIHN0YXRlcyB3aGljaCBjYW4n
dAo+IGJlIGFwcGxpZWQgdGhhdCBJJ20ganVzdCBnZXR0aW5nIGluY3JlZGlibHkgZnJ1c3RyYXRl
ZCB3aXRoIHRoZSB3aG9sZQo+IGlkZWEgYW55d2F5IGluZGVwZW5kZW50bHkgb2YgYW55IGdpdmVu
IHNlcmllcy4KCkkgaGF2ZW4ndCB0cmFuc2l0aW9uZWQgdG8gYjQtcmV2aWV3IHlldCwgbG9va3Mg
bGlrZSBhIGdyZWF0IHRvb2wKdGhvdWdoLiBNYXliZSBpdCB3b3VsZCBiZSB3b3J0aCBhc2tpbmcg
S29uc3RhbnRpbiBmb3Igc29tZSBtYWdpYyBmZWF0dXJlCnRoYXQgc2VuZHMgYSBtZXNzYWdlIHRv
IHRoZSBhdXRob3Igb2YgYSBzZXJpZXMgeW91IGNhbm5vdCBhcHBseSBhbmQKdGhlcmVmb3JlIGJy
ZWFrcyB5b3VyIHdvcmtmbG93PyBMV04gc2hvd3MgeW91J3ZlIGJlZW4gdmVyeSAqKnZlcnkqKiBi
dXN5CmR1cmluZyB0aGUgNy40IGN5Y2xlIGJ5IHRoZSB3YXksIGNvbmdyYXR1bGF0aW9ucyEKClNv
IEkgZ3Vlc3MgSSdsbCBhbnl3YXkgdHJ5IHNlbmRpbmcgdGhpcyBtYXNzaXZlIDcwLXBhdGNoIGNv
bnZlcnNpb24Kc2VyaWVzIChzdGlsbCB3b3JraW5nIG9uIGl0KSwgeW91J2xsIHRlbGwgbWUgaWYg
eW91IHdhbnQgaXQgdG8gYmUKaGFuZGxlZCBkaWZmZXJlbnRseS4KCkhhcHB5IGVuZCBvZiB5ZWFy
IGNlbGVicmF0aW9ucywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
