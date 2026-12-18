Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C1C606A33C
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w70a/wih;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zOM7xuP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7xRW1kWJlJee8ivww1YK8NO3udHzSSe22Hc5Nkqyzm8=; b=w70a/wih8Bkr/nL9ryHggdy7oH
	lop5c2P7BK3GCpjuXmnsBVfkcSqIKwkNCsonhHhF6eNG5pfJmtqDHYX0wnRK8RVSs6dDUNB1RS3mO
	7/zxT591STJRQGGQcOSR8BBNH7J/qNFV2kqPPAbDNC6vkQY/iz1NsKrAmH2Q8K9h/WcP7JYd62p0v
	9FGofun682YyTHIEhPa6LgCFKWPRMbPEfpSPyS+462nno9u6du6BJHf2S0CZ1YaFImAlYWAwiLe3m
	cu22FNaBiimkKWRWhpfjhrUMlQP9t1PgdhtOh2aBrhYf35XavxTIPJKbiyW4oe+zYzHu/fGZDa6lr
	27Pi6qSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUv5-00000001yqp-1WNk;
	Fri, 18 Dec 2026 10:10:35 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUv0-00000001yoJ-01og;
	Fri, 18 Dec 2026 10:10:33 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AB15E1A1B1B;
	Fri, 18 Dec 2026 10:10:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76D266054E;
	Fri, 18 Dec 2026 10:10:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 87D9F103C1D10;
	Fri, 18 Dec 2026 11:10:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588624; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IX2IVU5cAyc5UR+kd4D9W0s60PbI5+RVTVLiypLOkJg=;
	b=zOM7xuP/RlIKIgI6guCrE2HV7zawueUrSbp0r1OaEtPSASEhkv/+1oYMR5hpkBdwE9BC6R
	RdVvszd7qOCx6WsdcTzmcFFHAlHhurV/V74xmNoC8KXaMWVoiOrzPUOHJfA6k6kGRU58oE
	ibOSrqqrBnxBXMA2YYxRg+TeZzIAVH0JOTdGIZueCxhsmsc11A2zEGgPP6ZwmJ0xiBYf/S
	1D6htqiOkDrEj0OnNt2nXoViPCpW3YbBH0yJlg/oQVi6qv9SykwsbTyaMBmxBECJ0kDfOI
	Y+e8k+SJb8AL9LHAg73gju8MYU7glIx7cMrurtr2Ltps4OwIT9eLQDW1TOruvA==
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
In-Reply-To: <DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 10:56:53 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 11:10:06 +0100
Message-ID: <87ld5mc329.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021030_182310_6D238408 
X-CRM114-Status: GOOD (  20.22  )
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

T24gMTgvMTIvMjAyNiBhdCAxMDo1Njo1MyArMDEsICJNaWNoYWVsIFdhbGxlIiA8bXdhbGxlQGtl
cm5lbC5vcmc+IHdyb3RlOgoKPiBPbiBGcmkgRGVjIDE4LCAyMDI2IGF0IDEwOjI2IEFNIENFVCwg
TWlxdWVsIFJheW5hbCB3cm90ZToKPj4+IFRoYXQgYmVpbmcgc2FpZCwgdGhlcmUgaXMgYW5vdGhl
ciBhbmdsZSB0byB0aGlzOiBtb2RlIGJpdHMuIEF0IHRoZQo+Pj4gbW9tZW50LCBzcGktbm9yIGp1
c3QgY29uZmxhdGUgYm90aCBwaGFzZXMgaW50byB0aGUgZHVtbXkgcGhhc2UsCj4+PiBhc3N1bWlu
ZyB0aGV5IGFyZSBvbmx5IHVzZWQgZm9yIHhpcCwgd2hpY2ggd2UgZG9uJ3Qgc3VwcG9ydCBvciBl
dmVyCj4+PiBpbnRlbnQgdG8gc3VwcG9ydC4gKkJ1dCogdGhlIGplZGVjIHN0YW5kYXJkIHNheXMg
dGhlIGNvbnRyb2xsZXIKPj4+IHNoYWxsIHRyaXN0YXRlIHRoZWlyIG91dHB1dCBkdXJpbmcgZHVt
bXkgY3ljbGVzLCBzbyB0aGV5IGFyZSBub3QKPj4+IGp1c3Qgd2FpdCBzdGF0ZXMgYnV0IGFsc28g
YSB0dXJuYXJvdW5kIHRpbWUgZm9yIGJpZGlyZWN0aW9uYWwgc2lnbmFsCj4+PiBsaW5lcyAoc28g
eW91IGRvbid0IGhhdmUgdHdvIGRyaXZlcnMgb24gb25lIHNpZ25hbCBsaW5lKS4gU28gaWYgYQo+
Pj4gY29udHJvbGxlciB3aWxsIHRyaXN0YXRlIGl0J3Mgb3V0cHV0IHRoZSAoY29uZmxhdGVkKSBt
b2RlIGJpdHMgbWlnaHQKPj4+IHNhbXBsZSBhcyByYW5kb20gdmFsdWVzLiBUaHVzIEkgdGhpbmsg
d2UgbXVzdCBub3QgY29uZmxhdGUgdGhlIG1vZGUKPj4+IGN5Y2xlcyBhbmQgdGhlIGR1bW15IGN5
Y2xlcy4gRHVyaW5nIG1vZGUgY3ljbGVzIHRoZSBjb250cm9sbGVyIGhhcwo+Pj4gdG8gZHJpdmUg
YSBrbm93biB2YWx1ZSBvbiB0aGUgYnVzOyB0aGF0IGlzIGFsc28gd2hhdCB0aGUgc3RhbmRhcmQK
Pj4+IHNheXMuIElmIHlvdSBwcmVwYXJlIHN1Y2ggYSBsYXJnZSBzZXJpZXMsIEkgdGhpbmsgaXQg
bWFrZXMgc2Vuc2UgdG8KPj4+IHRoZW4gaGF2ZSBib3RoIGEgbmN5Y2xlcyBmb3IgZHVtbXkgYW5k
IG5jeWNsZXMgZm9yIHRoZSBtb2RlLiBGb3IKPj4+IGJvdGgsIGJ1c3dpZHRoIGFuZCBkdHIgc2hv
dWxkIGJlIGlnbm9yZWQuIElmIEkgcmVhZCB0aGUgc3RhbmRhcmQKPj4+IGNvcnJlY3QsIGl0IGFz
c3VtZXMgdGhlIG1vZGUgYml0IHdpZHRoIGZvbGxvd3MgdGhlIGJpdCB3aWR0aCBvZiB0aGUKPj4+
IGFkZHJlc3MgcGhhc2UuCj4+Cj4+IFRoZXJlIGFyZSBubyB1c2VycyBvZiB0aG9zZSBtb2RlIGJp
dHMsIHNvIEkgZGlkbid0IHBsYW4gdG8gZGVzY3JpYmUgdXNlCj4+IHRoZW0uIEJ1dCBpZiB3ZSBl
dmVyIGhhdmUgc3VjaCBhIG5lZWQsIHRoZSBjb252ZXJzaW9uIHdpbGwgYmUgbXVjaAo+PiBlYXNp
ZXIgdGhhbiB0b2RheS4gSSBhbSBhbHNvIG5vdCBhd2FyZSBvZiBhbnkgbW9kZSBiaXRzIGluIFNQ
SSBOQU5EIGF0Cj4+IHRoaXMgc3RhZ2UuCj4KPiBFdmVuIGlmIHRoZXJlIGFyZSBubyB1c2VycyBv
ZiB0aGUgbW9kZSBiaXRzLCB0aGV5IGFjdGl2ZWx5IGhhcyB0byBiZQo+IGRyaXZlbiBhcyBlaXRo
ZXIgMCBvciAxLiBXaGlsZSBkdXJpbmcgdGhlIGR1bW15IGN5Y2xlcyB0aGUgSU8gbGluZXMKPiBo
YXMgdG8gYmUgdHJpc3RhdGUuIFllcywgd2UgcHJvYmFibHkgZG9uJ3QgZG8gdGhpcyB0b2RheSBl
aXRoZXIgLQo+IG1heWJlIHNvbWUgY29udHJvbGxlcnMgZG8gc29tZSBtYWdpYyAtIGJ1dCB0aGF0
IGRvZXNuJ3QgbWVhbiBpdCBpcwo+IGNvcnJlY3QuIFRodXMgd2UgbmVlZCBkbyBkaXN0aW5ndWlz
aCBiZXR3ZWVuIHRoZSBkdW1teSBjeWNsZXMgYW5kCj4gdGhlIG1vZGUgY3ljbGVzLgoKWWVzLCBi
dXQgbWF5YmUgbm90IG5vdz8gSSBob25lc3RseSBkb24ndCB0aGluayBjb250cm9sbGVycyB0b2Rh
eSBtYWtlCmFueSB1c2Ugb2YgaXQsIGJlY2F1c2UgaXQgaXMgdG9vIGVhc3kgdG8ganVzdCB0dXJu
IHRoZSBsaW5lcyB0cmlzdGF0ZQpzb21ldGltZXMgZHVyaW5nIHRoZSBkdW1teSBwaGFzZS4gSWYg
d2UgZXZlciBuZWVkIHRoaXMsIHdlIGNhbiBhZGQgYQpzcGktbWVtIGNhcGFiaWxpdHkgJ21vZGUt
Yml0cycgYW5kIGFkZCBhIHNlY29uZCBmaWVsZCAnbm1vZGVzJyBuZXh0IHRvCiduY3ljbGVzJyBp
biB0aGUgZHVtbXkgc3RydWN0dXJlIGFuZCBmaWxsIHRob3NlIGZpZWxkcyBiYXNlZCBvbiBTUEkg
Tk9SClNGRFAgZGF0YS4KCkJ1dCBhdCB0aGlzIHN0YWdlIEkgd291bGQgbGlrZSB0byBzcGFyZSBt
eXNlbGYgdGhlIG5lZWQgdG8gdGhpbmsgYWJvdXQKdGhvc2Ugb3RoZXIgcG9zc2libGUgdXNlIGNh
c2VzLiBJdCdzIGFscmVhZHkgcXVpdGUgY29tcGxleCB0byBzdG9wIHVzaW5nCmJ5dGVzLCBidXMg
d2lkdGggYW5kIERUUiBpbmZvcm1hdGlvbiBldmVyeXdoZXJlIHdpdGhvdXQgYnJlYWtpbmcgYWxs
CnRob3NlIGNvbnRyb2xsZXIgZHJpdmVycy4gTGV0J3Mgbm90IGV4dGVuZCB0aGlzIDcwLXBhdGNo
IHNlcmllcyB3aXRoIGEKZmVhdHVyZSBub2JvZHkgdXNlcyB0b2RheT8KClRoYW5rcywKTWlxdcOo
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
