Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BD7606A32D
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 09:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XAHsnZGJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=g35JONmm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hj8Fo7AakJSPabmcYWJsUdye54eGXz+fucveSlJodpo=; b=XAHsnZGJRSjwcdZ6GCMJytF4oY
	sR6q8my015RIkYaWY9h8Od9OF3yj1sWgneXLKaGy7uXZilIbexIgMgXToNhKkd0mvmYoIMNL1wrya
	jTcpP7lLBAOOJOGwaU7oJLz2FCGQXVHdGhJkXwwTHxk5D43mlst3w+Utb7Sqmqhuj+WVp6Xry0GDo
	d4WJV9iB/aHXhlU9pJj/hE0xFXX/56kYpJrTnz0CXJI82eIJ3ZT6Y7mZQ+3n4gnkujNLFlWWaK8QS
	hFwOsJlX+wxvglR5EPORmjjnKjqIn+nx5avSuZvG5KjrqSg+wFV1BOp+Qhte7KfTVB2WdUYOd1rzn
	XhWDXtcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEf-00000001nHa-3CjL;
	Fri, 18 Dec 2026 09:26:45 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEc-00000001nFJ-0Mud;
	Fri, 18 Dec 2026 09:26:43 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 946BA4E41A14;
	Fri, 18 Dec 2026 09:26:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 51B2D6054E;
	Fri, 18 Dec 2026 09:26:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D761B103C11C5;
	Fri, 18 Dec 2026 10:26:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585995; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JR9lRlol3RJvZschoMKK9n9MGkh5EaCjG9UuSS+K20I=;
	b=g35JONmmLGyVRNFG7gzcyzeNyJ3+VaCfSEXxk7YnlXM6krIUh3Fo0XvohKqS0lH05smTbM
	GBzzLITEpQSqiKMZC7BO85w+6qt2GVlHRD4mYitJBJCEIAozjS/XWlaPxmW4PzGszB6n0X
	mzLY/qBHzNLBbp7JRP3cAog29GnmVjNNCe8EK3xUWyGgUXC88rVvpu0Tw/o3nh4qLflYo0
	e6u2qCfi1Fg4W1HftdKHA7Cg42t1qBfz/omxYMrUbC9ieQDVh2KUbRlkbaTCTs7XGfCk/s
	pEheyKnckxIOjEqH/yQFqhWRvuDEWlkZ581/wBcKcyv1MfnC05AQcKxjaaviIA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>,  "Liang Yang"
 <liang.yang@amlogic.com>,  "Feng Chen" <feng.chen@amlogic.com>,  "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>,  "Han Xu" <han.xu@nxp.com>,  "Conor
 Dooley" <conor.dooley@microchip.com>,  "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>,  "Daire McNamara"
 <daire.mcnamara@microchip.com>,  "Haibo Chen" <haibo.chen@nxp.com>,  "Jyan
 Chou" <jyanchou@realtek.com>,  "Yu-Chun Lin" <eleanor.lin@realtek.com>,
  "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,  "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>,  "Pratyush Yadav" <pratyush@kernel.org>,
  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Tudor
 Ambarus" <tudor.ambarus@linaro.org>,  "Steven Rostedt"
 <rostedt@goodmis.org>,  "Masami Hiramatsu" <mhiramat@kernel.org>,
  "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,  "Nicolas Ferre"
 <nicolas.ferre@microchip.com>,  "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>,  "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>,  "Matthias Brugger" <matthias.bgg@gmail.com>,
  "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
  "Yogesh Gaur" <yogeshgaur.83@gmail.com>,  "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  "Michal Simek" <michal.simek@amd.com>,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  "Alvin Zhou"
 <alvinzhou@mxic.com.tw>,  "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:16:36 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 10:26:18 +0100
Message-ID: <87qzffaqit.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012642_261264_90B80B68 
X-CRM114-Status: GOOD (  23.02  )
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWljaGFlbCwKCk9uIDE4LzEyLzIwMjYgYXQgMTA6MTY6MzYgKzAxLCAiTWljaGFlbCBXYWxs
ZSIgPG13YWxsZUBrZXJuZWwub3JnPiB3cm90ZToKCj4gT24gRnJpIE5vdiAyNywgMjAyNiBhdCAz
OjIyIFBNIENFVCwgTWlxdWVsIFJheW5hbCB3cm90ZToKPj4gU1BJIE5PUiBTRkRQIGRhdGEgZ2l2
ZXMgZHVtbXkgY3ljbGVzLiBTUEkgTkFORCBkZXZpY2VzIGV4cHJlc3MgdGhlIGR1bW15Cj4+IHBo
YXNlIHVzaW5nIGN5Y2xlcyBhcyB3ZWxsLiBUaG9zZSBudW1iZXJzIGFyZSBjb252ZXJ0ZWQgdG8g
Ynl0ZXMsIHRoZW4KPj4gcGFzc2VkIHRvIHRoZSBzcGkgYW5kIHNwaS1tZW0gY29udHJvbGxlciBk
cml2ZXJzLiBBIG5vbi1uZWdsaWdpYmxlCj4+IGFtb3VudCBvZiB0aG9zZSBjb250cm9sbGVyIGRy
aXZlcnMgY29udmVydCBieXRlcyBpbnRvIGN5Y2xlcyBiZWZvcmUKPj4gcHJvZ3JhbW1pbmcgdGhl
IHJlZ2lzdGVycy4KPj4KPj4gV2hlbiB0aGUgY29udmVyc2lvbnMgYXJlIGxvc3NsZXNzLCBpdCBp
cyBub3QgYSBiaWcgZGVhbCwganVzdCB0aW1lCj4+IHNwZW50LiBIb3dldmVyIHRoZXNlIHNpbGVu
dCBjb252ZXJzaW9ucyBzb21ldGltZXMgaGlkZSBidWdzIGFuZAo+PiBzb21ldGltZXMgYWxzbyBw
cmV2ZW50IHVzaW5nIGNlcnRhaW4gY2hpcHMvY29uZmlndXJhdGlvbnMsIGFzIHJlY2VudGx5Cj4+
IHJlcG9ydGVkIG9uIE1hY3Jvbml4IDEtMS04IGNoaXBzIHJlcXVpcmluZyAyMCBjeWNsZXMuIE5v
dCBhbGwKPj4gY29udHJvbGxlcnMgY2FuIGRvIHRoYXQsIGJ1dCB0aGUgb25lcyB0aGF0IGNhbiwg
d291bGQgYW55d2F5IHJlamVjdAo+PiB0aG9zZSBjaGlwcy4KPgo+IERpZCB5b3UgcmVhZCB0aGUg
cGFzdCBkaXNjdXNzaW9uIFsxXSBhYm91dCB0aGlzPyBJJ2QgbGlrZSB0byByZS1hc2sKPiB0aGUg
cXVlc3Rpb24gaWYgd2UgbmVlZCB0aGUgZHVtbXkgYnVzIHdpZHRoIGFuZCBkdHIgcHJvcGVydGll
cyBhdAo+IGFsbC4gSSdtIHN0aWxsIGNvbnZpbmNlZCB5b3Ugb25seSBuZWVkIHRoZSBudW1iZXIg
b2YgKGZ1bGwhKSBjbG9jawo+IGN5Y2xlcyBiZXR3ZWVuIHRoZSBhZGRyZXNzIGFuZCBkYXRhIHBo
YXNlLiBUaGUgc3RhbmRhcmQgc2F5cyB0aGF0Cj4gdGhlIGNvbnRyb2xsZXIgc2hhbGwgdHJpc3Rh
dGUgaXQncyBvdXRwdXRzIGR1cmluZyB0aGVzZSBjeWNsZXMuIElmCj4gSSdtIHVuZGVyc3RhbmRp
bmcgeW91ciBsYXN0IHJlcGx5IGhlcmUgY29ycmVjdCwgeW91J3JlIGFib3V0IHRvIGdvCj4gaW50
byB0aGF0IGRpcmVjdGlvbiwgcmlnaHQ/CgpZZXMgdGhhdCdzIGV4YWN0bHkgd2hhdCBJJ20gZG9p
bmcuIEdldHRpbmcgcmlkIG9mIGR1bW15Lm5ieXRlcywKZHVtbXkuYnVzd2lkdGggYW5kIGR1bW15
LmR0ci4gVGhleSB3aWxsIGFsbCBiZSByZXBsYWNlZCBieQpkdW1teS5uY3ljbGVzLiBBbmQgdGhh
dCdzIHdoeSBpdCdzIGJlY29taW5nIHN1Y2ggYSBiaWcgc2VyaWVzOiBhbGwKY29udHJvbGxlciBk
cml2ZXJzIGFyZSBpbXBhY3RlZC4gQnV0IEkgbXVzdCBzYXksIEkgdHJ1bHkgbGlrZSB0aGUgd2F5
IGl0Cmxvb2tzLCBiZWNhdXNlIGl0IHJlbW92ZXMgYSBsb3Qgb2YgdXNlbGVzcyBjaHVybnMgaW4g
bW9zdCBkcml2ZXJzLgoKPiBUaGF0IGJlaW5nIHNhaWQsIHRoZXJlIGlzIGFub3RoZXIgYW5nbGUg
dG8gdGhpczogbW9kZSBiaXRzLiBBdCB0aGUKPiBtb21lbnQsIHNwaS1ub3IganVzdCBjb25mbGF0
ZSBib3RoIHBoYXNlcyBpbnRvIHRoZSBkdW1teSBwaGFzZSwKPiBhc3N1bWluZyB0aGV5IGFyZSBv
bmx5IHVzZWQgZm9yIHhpcCwgd2hpY2ggd2UgZG9uJ3Qgc3VwcG9ydCBvciBldmVyCj4gaW50ZW50
IHRvIHN1cHBvcnQuICpCdXQqIHRoZSBqZWRlYyBzdGFuZGFyZCBzYXlzIHRoZSBjb250cm9sbGVy
Cj4gc2hhbGwgdHJpc3RhdGUgdGhlaXIgb3V0cHV0IGR1cmluZyBkdW1teSBjeWNsZXMsIHNvIHRo
ZXkgYXJlIG5vdAo+IGp1c3Qgd2FpdCBzdGF0ZXMgYnV0IGFsc28gYSB0dXJuYXJvdW5kIHRpbWUg
Zm9yIGJpZGlyZWN0aW9uYWwgc2lnbmFsCj4gbGluZXMgKHNvIHlvdSBkb24ndCBoYXZlIHR3byBk
cml2ZXJzIG9uIG9uZSBzaWduYWwgbGluZSkuIFNvIGlmIGEKPiBjb250cm9sbGVyIHdpbGwgdHJp
c3RhdGUgaXQncyBvdXRwdXQgdGhlIChjb25mbGF0ZWQpIG1vZGUgYml0cyBtaWdodAo+IHNhbXBs
ZSBhcyByYW5kb20gdmFsdWVzLiBUaHVzIEkgdGhpbmsgd2UgbXVzdCBub3QgY29uZmxhdGUgdGhl
IG1vZGUKPiBjeWNsZXMgYW5kIHRoZSBkdW1teSBjeWNsZXMuIER1cmluZyBtb2RlIGN5Y2xlcyB0
aGUgY29udHJvbGxlciBoYXMKPiB0byBkcml2ZSBhIGtub3duIHZhbHVlIG9uIHRoZSBidXM7IHRo
YXQgaXMgYWxzbyB3aGF0IHRoZSBzdGFuZGFyZAo+IHNheXMuIElmIHlvdSBwcmVwYXJlIHN1Y2gg
YSBsYXJnZSBzZXJpZXMsIEkgdGhpbmsgaXQgbWFrZXMgc2Vuc2UgdG8KPiB0aGVuIGhhdmUgYm90
aCBhIG5jeWNsZXMgZm9yIGR1bW15IGFuZCBuY3ljbGVzIGZvciB0aGUgbW9kZS4gRm9yCj4gYm90
aCwgYnVzd2lkdGggYW5kIGR0ciBzaG91bGQgYmUgaWdub3JlZC4gSWYgSSByZWFkIHRoZSBzdGFu
ZGFyZAo+IGNvcnJlY3QsIGl0IGFzc3VtZXMgdGhlIG1vZGUgYml0IHdpZHRoIGZvbGxvd3MgdGhl
IGJpdCB3aWR0aCBvZiB0aGUKPiBhZGRyZXNzIHBoYXNlLgoKVGhlcmUgYXJlIG5vIHVzZXJzIG9m
IHRob3NlIG1vZGUgYml0cywgc28gSSBkaWRuJ3QgcGxhbiB0byBkZXNjcmliZSB1c2UKdGhlbS4g
QnV0IGlmIHdlIGV2ZXIgaGF2ZSBzdWNoIGEgbmVlZCwgdGhlIGNvbnZlcnNpb24gd2lsbCBiZSBt
dWNoCmVhc2llciB0aGFuIHRvZGF5LiBJIGFtIGFsc28gbm90IGF3YXJlIG9mIGFueSBtb2RlIGJp
dHMgaW4gU1BJIE5BTkQgYXQKdGhpcyBzdGFnZS4KCkNoZWVycywKTWlxdcOobAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBk
aXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LW10ZC8K
