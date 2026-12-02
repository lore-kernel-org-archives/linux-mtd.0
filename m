Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B86A606A322
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 11:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwXdL/hy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NeksnabE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fmdwpmw4u0qgIYZdJ+Y2O54k6GxqhY2eTBjq+8r3Ki0=; b=SwXdL/hysn5SC4vyyx+a47Z1K3
	63e4HsvQYjGbkKZ1r3I7ZXJZqhfBWej+eM5RMoMEDeBsf08UjQm/UXGnFv3rKhpUsoXWcTLWPOc8d
	h4QYPNcAlqar3YVXtv0+UsIabqFNH10Wyzc+x250I9rusxXVBDO5XzyEK2SFyXQu+ot768ZbC/dFE
	eJrxlCtgsq7VUql/4OsAwchPDXGgyxOOiSk8BD4MlIADaNpU4m54cFPolrRKj6+ftz7ri0OGtLGUR
	NV9wWMMItwd/pKznQDdY9o1KyIBFk1rz0/1e5lRd+QIH6nPfVY9aov3VSXO6KNmEFDlaoGTrN+S8Q
	Sb0huShg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiyJ-0000000BODb-2RVh;
	Wed, 02 Dec 2026 11:58:03 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiyD-0000000BOBR-2Qae
	for linux-mtd@lists.infradead.org;
	Wed, 02 Dec 2026 11:58:02 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E8FB7C2AC48;
	Wed,  2 Dec 2026 11:58:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D13846075F;
	Wed,  2 Dec 2026 11:57:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EB73511EA17C3;
	Wed, 02 Dec 2026 12:57:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796212668; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GWsy+PUsp8vxv+2fkU45mFlmJ+m3uZlGDGh1lvTCVoA=;
	b=NeksnabEsCXg6c5dha49oaHx7NT/78hL0AhsLDHOUsmeB+TNz7kvJN14oDhn3YsXllk35c
	jfuJkwtPkodCXJA7/Z2dzZFdWWOdmblT++iKgrCYO+7DIM0izseGPv3R3oroNklH/9pWi8
	WZw17OtzN5ltsZLLGiW8KRbAW8usn/CjAG3XiUdVnbc4go9GCy0E4tFT42nfEMVRWehGUC
	YpUYMAEY2e6zQopdjfr24KuMuWDVnreu7qYn7Np1fug1L5CTR1/283tz/Oi/uaVGCdNKW6
	N5+DOlXJOlT+Isux6bbfV9tvG+MZ7nq+H6PFyyI1NbeC4w4Y//GnuSJaR+kYDQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Bough Chen <haibo.chen@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev,  Mark Brown <broonie@kernel.org>,
  Liang Yang <liang.yang@amlogic.com>,  Feng Chen <feng.chen@amlogic.com>,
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
  linux-amlogic@lists.infradead.org,  imx@lists.linux.dev,
  linux-stm32@st-md-mailman.stormreply.com,  linux-mtd@lists.infradead.org,
  linux-trace-kernel@vger.kernel.org,  Frank.Li@kernel.org,
  neil.armstrong@linaro.org
Subject: Re: [PATCH RFC v2 18/35] spi: nxp-fspi: Consume dummy cycles directly
In-Reply-To: <20261130113125.v73uwhnmr2p65crc@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 19:31:25 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-18-5c93f5e5d630@bootlin.com>
	<sashiko-outbox-237610@kernel.org>
	<20261130113125.v73uwhnmr2p65crc@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 12:57:36 +0100
Message-ID: <87pkvjnbdb.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035757_758910_370E31F9 
X-CRM114-Status: GOOD (  19.47  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMzAvMTEvMjAyNiBhdCAxOTozMToyNSArMDgsIEJvdWdoIENoZW4gPGhhaWJvLmNoZW5Ab3Nz
Lm54cC5jb20+IHdyb3RlOgoKPiBPbiBGcmksIE5vdiAyNywgMjAyNiBhdCAwMjo1MDozMVBNICsw
MDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOgo+PiBUaGFuayB5b3UgZm9yIHlvdXIg
Y29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+PiBpc3N1
ZSB0byBjb25zaWRlcjoKPj4gLSBbSGlnaF0gc3BpOiBueHAtZnNwaTogTFVUX0RVTU1ZX0REUiBv
cGVyYW5kIGhhbHZlZCBpbgo+PiAgIG54cF9mc3BpX3ByZXBhcmVfbHV0KCkKPj4gLS0KPj4gCj4+
IGNvbW1pdCAxNTk5MjI1MTU3YzY1MWRhN2MzNzI4MDVlYzMwY2Y3MmNmZThiNjljCj4+IEF1dGhv
cjogTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4KPj4gCj4+IHNwaTog
bnhwLWZzcGk6IENvbnN1bWUgZHVtbXkgY3ljbGVzIGRpcmVjdGx5Cj4+IAo+PiBUaGlzIGNvbW1p
dCBlbmFibGVzIHRoZSBkdW1teV9jeWNsZXMgY2FwYWJpbGl0eSBpbiB0aGUgTlhQIEZsZXhTUEkg
ZHJpdmVyCj4+IGFuZCByZXBsYWNlcyB0aGUgZHVtbXkgYnl0ZS10by1jeWNsZSBjb252ZXJzaW9u
cyB3aXRoIG9wLT5kdW1teS5uY3ljbGVzLgo+PiAKPj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9z
cGkvc3BpLW54cC1mc3BpLmMgYi9kcml2ZXJzL3NwaS9zcGktbnhwLWZzcGkuYwo+PiA+IGluZGV4
IDY2Y2I1OGY5NWZkYjEuLmU2ZmRkZWQ2N2EwMGUgMTAwNjQ0Cj4+ID4gLS0tIGEvZHJpdmVycy9z
cGkvc3BpLW54cC1mc3BpLmMKPj4gPiArKysgYi9kcml2ZXJzL3NwaS9zcGktbnhwLWZzcGkuYwo+
PiBbIC4uLiBdCj4+ID4gQEAgLTU2Nyw4ICs1NjcsNyBAQCBzdGF0aWMgYm9vbCBueHBfZnNwaV9z
dXBwb3J0c19vcChzdHJ1Y3Qgc3BpX21lbSAqbWVtLAo+PiA+ICAJCXJldHVybiBmYWxzZTsKPj4g
PiAgCj4+ID4gIAkvKiBNYXggNjQgZHVtbXkgY2xvY2sgY3ljbGVzIHN1cHBvcnRlZCAqLwo+PiA+
IC0JaWYgKG9wLT5kdW1teS5idXN3aWR0aCAmJgo+PiA+IC0JICAgIChvcC0+ZHVtbXkubmJ5dGVz
ICogOCAvIG9wLT5kdW1teS5idXN3aWR0aCA+IDY0KSkKPj4gPiArCWlmIChvcC0+ZHVtbXkubmN5
Y2xlcyA+IDY0KQo+PiA+ICAJCXJldHVybiBmYWxzZTsKPj4gPiAgCj4+ID4gIAkvKiBNYXggZGF0
YSBsZW5ndGgsIGNoZWNrIGNvbnRyb2xsZXIgbGltaXRzIGFuZCBhbGlnbm1lbnQgKi8KPj4gPiBA
QCAtNjUyLDE2ICs2NTEsMTUgQEAgc3RhdGljIHZvaWQgbnhwX2ZzcGlfcHJlcGFyZV9sdXQoc3Ry
dWN0IG54cF9mc3BpICpmLAo+PiA+ICAJCWx1dGlkeCsrOwo+PiA+ICAJfQo+PiA+ICAKPj4gPiAt
CS8qIGR1bW15IGJ5dGVzLCBpZiBuZWVkZWQgKi8KPj4gPiAtCWlmIChvcC0+ZHVtbXkubmJ5dGVz
KSB7Cj4+ID4gKwkvKiBkdW1teSBjeWNsZXMsIGlmIG5lZWRlZCAqLwo+PiA+ICsJaWYgKG9wLT5k
dW1teS5uY3ljbGVzKSB7Cj4+ID4gIAkJbHV0dmFsW2x1dGlkeCAvIDJdIHw9IExVVF9ERUYobHV0
aWR4LCBvcC0+ZHVtbXkuZHRyID8gTFVUX0RVTU1ZX0REUiA6IExVVF9EVU1NWSwKPj4gPiAgCQkv
Kgo+PiA+ICAJCSAqIER1ZSB0byBGbGV4U1BJIGNvbnRyb2xsZXIgbGltaXRhdGlvbiBudW1iZXIg
b2YgUEFEIGZvciBkdW1teQo+PiA+ICAJCSAqIGJ1c3dpZHRoIG5lZWRzIHRvIGJlIHByb2dyYW1t
ZWQgYXMgZXF1YWwgdG8gZGF0YSBidXN3aWR0aC4KPj4gPiAgCQkgKi8KPj4gPiAgCQkJCQkgICAg
ICBMVVRfUEFEKG9wLT5kYXRhLmJ1c3dpZHRoKSwKPj4gPiAtCQkJCQkgICAgICBvcC0+ZHVtbXku
bmJ5dGVzICogOCAvCj4+ID4gLQkJCQkJICAgICAgb3AtPmR1bW15LmJ1c3dpZHRoKTsKPj4gPiAr
CQkJCQkgICAgICBvcC0+ZHVtbXkubmN5Y2xlcyk7Cj4+ID4gIAkJbHV0aWR4Kys7Cj4+ID4gIAl9
Cj4+IAo+PiBbU2V2ZXJpdHk6IEhpZ2hdCj4+IERvZXMgcGFzc2luZyBvcC0+ZHVtbXkubmN5Y2xl
cyBkaXJlY3RseSB0byBMVVRfRFVNTVlfRERSIGhhbHZlIHRoZSBkdW1teQo+PiBjeWNsZXMgcHJv
Z3JhbW1lZCBpbiBEVFIgbW9kZT8KPj4gCj4+IEluIERUUiBtb2RlLCBGbGV4U1BJIHJ1bnMgdGhl
IHNlcmlhbCByb290IGNsb2NrIGF0IDJ4IHRoZSBmbGFzaCBTQ0xLIHJhdGUKPj4gYW5kIExVVF9E
VU1NWV9ERFIgY291bnRzIEREUiBoYWxmLWN5Y2xlcyAoMiAqIG5jeWNsZXMpLiAgUHJldmlvdXNs
eSwgRFRSCj4+IGNhbGxlcnMgZG91YmxlZCBvcC0+ZHVtbXkubmJ5dGVzIHRvIGFjY291bnQgZm9y
IHR3byB0cmFuc2ZlcnMgcGVyIGNsb2NrLAo+PiBhbmQgb3AtPmR1bW15Lm5ieXRlcyAqIDggLyBv
cC0+ZHVtbXkuYnVzd2lkdGggaW50ZW50aW9uYWxseSBkaWQgbm90IGRpdmlkZQo+PiBieSAyLCB5
aWVsZGluZyAyICogbmN5Y2xlcy4gIFdpdGggLmR1bW15X2N5Y2xlcyBzZXQsCj4+IHNwaV9tZW1f
ZHVtbXlfYnl0ZXNfdG9fY3ljbGVzKCkgZGl2aWRlcyBieSAyICogb3AtPmR1bW15LmJ1c3dpZHRo
IHdoZW4KPj4gb3AtPmR1bW15LmR0ciBpcyB0cnVlIChhbmQgZGlyZWN0IG5jeWNsZXMgY2FsbGVy
cyBwYXNzIGZ1bGwgU0NMSyBjeWNsZXMpLAo+PiBzbyBueHBfZnNwaV9wcmVwYXJlX2x1dCgpIG5v
dyBwcm9ncmFtcyBoYWxmIHRoZSByZXF1aXJlZCBMVVRfRFVNTVlfRERSCj4+IG9wZXJhbmQgYW5k
IGJyZWFrcyBEVFIgZmxhc2ggcmVhZHMuCj4KPiBDb3JyZWN0LCBJIGRvdWJsZSBjaGVjayB0aGUg
Uk0sIHRoZSB2YWx1ZSBoZXJlIGluIExVVCBzaG91bGQgYmUgMiAqIG9wLT5kdW1teS5uY3ljbGVz
LgoKSSB3aWxsIGNvcnJlY3QgaXQuCgo+IEJ1dCB0aGUgdmFsdWUgaGVyZSBkbyBub3QgaW1wYWN0
IHRoZSBzYW1wbGUgcmVzdWx0LCBiZWNhdXNlIGN1cnJlbnQgZmxleHNwaSB1c2UgZXh0ZXJuYWwK
PiBEUVMgdG8gc2FtcGxlIHRoZSBkYXRhIGZvciBPQ1QgRFRSIG1vZGUuCgpJIHNlbnQgYSBEUVMg
c2VyaWVzLCBtYXliZSB5b3Ugd291bGQgbGlrZSB0byBoYXZlIGEgbG9vayBhbmQgZW5hYmxlIHRo
ZQpEUVMgY2FwYWJpbGl0eSBmb3IgeW91IGNvbnRyb2xsZXJzIHRoZXJlLiBBcyBvZiB0b2RheSB0
aGVyZSBpcyBubwpvZmZpY2lhbCBoYW5kbGluZyBvZiBEUVMsIHNvIGNoaXBzIG1heSBvciBtYXkg
bm90IGVuYWJsZSBpdC4gVGhpcyBzZXJpZXMKY2xhcmlmaWVzIGl0LgoKaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvbGludXgtc3BpLzE3OTU1NDc2NDQzNy45NDczMDYuNzM4MzIyNjY2NjMyMjIyNzg3
MS5iNC10eUBiNC8KClRoYW5rcywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcg
bGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10
ZC8K
