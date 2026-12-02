Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEBE606A322
	for <linux-mtd@archiver.kernel.org>; Wed,  2 Dec 2026 12:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jc5KzUnk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Uq9Sy6/x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yUoIqkhUksYpPZXWi2TJgrff+37gQ+8j4p63BVURn/4=; b=jc5KzUnkN6Jqq9nwQV31Y8NTYX
	kd+Svtoi2EPfbCLVwC9pCcFkXoEtW5ZRDvCiJ3AuC0/Mx2vXLA+xuIPOYvsZikufK3MZDGmry2m58
	W8qcf+qFd/Q5u1q/DljNfaMY505whvCpAYt8ESq8+M94x3tVjE5UXV6qmWtHTyxhbs5P3JOijYbxt
	M8U9oFxcD0D8q9gIjdIdmEQxmKh+KSRJn+09e8eLZwSXLiuIzQb6cmudIJ81uk03EtBstrxpHKHmi
	7lWJMLPwyw5GNBfNBerf2OZKskHFrwtxCq/Hgl2WX1U3p7th0CQg4LTM+e4s8pHYjNUazQPmYOOvH
	oqXQX5FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj6U-0000000BQ1X-4AlQ;
	Wed, 02 Dec 2026 12:06:30 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj6Q-0000000BQ0D-00nX;
	Wed, 02 Dec 2026 12:06:29 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E39A41A18D8;
	Wed,  2 Dec 2026 12:06:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B0A4D6075F;
	Wed,  2 Dec 2026 12:06:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 977F411EA0F0C;
	Wed, 02 Dec 2026 13:05:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796213176; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Ao2xVS3ur3mCwTkavXXyz/+1/qPySnjrq8ZgI/L+G3g=;
	b=Uq9Sy6/xxagTmrxtXuvPfAaka8IUPUAuIjDHWeO77Qit1tfDXvBQ/rNlJxBZNgpN5SSx+u
	rgLqnRJoNWOKrb8WlJWfUmAspEELhnGKqpkurASwKNtIi0FLLas+TOFqxsfqAdtmedw4eS
	Cen/0OC0jVkjOwaTLzTMO9dayVIzyLccfQt9MTFOI9yBMLDjJmxpgT1UwlJI0ainFfUkAn
	/E4jG9Fp3UuwgW925KVZxGGPNVgoPlL0CO0GZELJ9MJcuiSd1f55mp8886BjhiLm0TzZ1l
	K38yTY5kIYB6KIy8/BsJRgXkzGtpIgvbsDnaoK+WMWCg0BGt0FgupmluS264Ng==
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
Subject: Re: [PATCH RFC v2 22/35] spi: nxp-xspi: Reject mixed DTR modes
In-Reply-To: <20261130132047.igchvhjuku6hp3bq@shlinux89> (Bough Chen's message
	of "Mon, 30 Nov 2026 21:20:47 +0800")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<20261127-macronix-upstreaming-spi-mem-cycles-v2-22-5c93f5e5d630@bootlin.com>
	<sashiko-outbox-237651@kernel.org>
	<20261130132047.igchvhjuku6hp3bq@shlinux89>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 02 Dec 2026 13:05:58 +0100
Message-ID: <87jylrnazd.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_040626_221184_BB02947D 
X-CRM114-Status: GOOD (  19.19  )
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

T24gMzAvMTEvMjAyNiBhdCAyMToyMDo0NyArMDgsIEJvdWdoIENoZW4gPGhhaWJvLmNoZW5Ab3Nz
Lm54cC5jb20+IHdyb3RlOgoKPiBPbiBGcmksIE5vdiAyNywgMjAyNiBhdCAwMjo1ODo1MVBNICsw
MDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3JnIHdyb3RlOgo+PiBUaGFuayB5b3UgZm9yIHlvdXIg
Y29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbAo+PiBpc3N1
ZSB0byBjb25zaWRlcjoKPj4gLSBbTWVkaXVtXSBzcGk6IG54cC14c3BpOiBpbmNvbnNpc3RlbnQg
RFRSIGRldGVjdGlvbiBpbgo+PiAgIG54cF94c3BpX3N1cHBvcnRzX29wKCkKPj4gLS0KPj4gCj4+
IGNvbW1pdCBjZThkN2EzZmY1ZmJlOWVjNTFhNmQzYTE3MmQ0Yjc4OTFhYWY2MmMxCj4+IEF1dGhv
cjogTWlxdWVsIFJheW5hbCA8bWlxdWVsLnJheW5hbEBib290bGluLmNvbT4KPj4gCj4+IHNwaTog
bnhwLXhzcGk6IFJlamVjdCBtaXhlZCBEVFIgbW9kZXMKPj4gCj4+IFRoaXMgY29tbWl0IHVwZGF0
ZXMgbnhwX3hzcGlfc3VwcG9ydHNfb3AoKSB0byByZWplY3QgU1BJIG1lbW9yeSBvcGVyYXRpb25z
Cj4+IHRoYXQgbWl4IERUUiBhbmQgU0RSIHBoYXNlcy4KPj4gCj4+ID4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvc3BpL3NwaS1ueHAteHNwaS5jIGIvZHJpdmVycy9zcGkvc3BpLW54cC14c3BpLmMKPj4g
PiBpbmRleCBjY2QwMGM3NDRkMTg2Li5mMmE4NDdiNWZkMjdkIDEwMDY0NAo+PiA+IC0tLSBhL2Ry
aXZlcnMvc3BpL3NwaS1ueHAteHNwaS5jCj4+ID4gKysrIGIvZHJpdmVycy9zcGkvc3BpLW54cC14
c3BpLmMKPj4gPiBAQCAtMzg1LDggKzM4NSwxOCBAQCBzdGF0aWMgYm9vbCBueHBfeHNwaV9zdXBw
b3J0c19vcChzdHJ1Y3Qgc3BpX21lbSAqbWVtLAo+PiA+ICAJCQkJIGNvbnN0IHN0cnVjdCBzcGlf
bWVtX29wICpvcCkKPj4gPiAgewo+PiA+ICAJc3RydWN0IG54cF94c3BpICp4c3BpID0gc3BpX2Nv
bnRyb2xsZXJfZ2V0X2RldmRhdGEobWVtLT5zcGktPmNvbnRyb2xsZXIpOwo+PiA+ICsJYm9vbCBh
bGxfdHJ1ZSwgYWxsX2ZhbHNlOwo+PiA+ICAJaW50IHJldDsKPj4gPiAgCj4+ID4gKwlhbGxfdHJ1
ZSA9IG9wLT5jbWQuZHRyICYmCj4+ID4gKwkJICAgKCFvcC0+YWRkci5uYnl0ZXMgfHwgb3AtPmFk
ZHIuZHRyKSAmJgo+PiA+ICsJCSAgICghb3AtPmRhdGEubmJ5dGVzIHx8IG9wLT5kYXRhLmR0cik7
Cj4+ID4gKwo+PiA+ICsJYWxsX2ZhbHNlID0gIW9wLT5jbWQuZHRyICYmICFvcC0+YWRkci5kdHIg
JiYgIW9wLT5kYXRhLmR0cjsKPj4gPiArCj4+ID4gKwlpZiAoIWFsbF90cnVlICYmICFhbGxfZmFs
c2UpCj4+ID4gKwkJcmV0dXJuIGZhbHNlOwo+PiAKPj4gW1NldmVyaXR5OiBNZWRpdW1dCj4+IERv
ZXMgdGhpcyBEVFIgY2hlY2sgbWF0Y2ggaG93IG54cF94c3BpX3NlbGVjdF9tZW0oKSBkZXRlY3Rz
IERUUiBvcGVyYXRpb25zCj4+IGFuZCBob3cgdGhlIGR1bW15IHBoYXNlIGlzIHZhbGlkYXRlZD8K
Pj4gCj4+IEluIG54cF94c3BpX3NlbGVjdF9tZW0oKSwgb3BfaXNfZHRyIHJlcXVpcmVzIGR0ciB0
byBiZSBzZXQgb24gYWxsIGZvdXIKPj4gcGhhc2VzIHVuY29uZGl0aW9uYWxseToKPj4gCj4+IGRy
aXZlcnMvc3BpL3NwaS1ueHAteHNwaS5jOm54cF94c3BpX3NlbGVjdF9tZW0oKSB7Cj4+ICAgICAu
Li4KPj4gCS8qIHhzcGkgb25seSBzdXBwb3J0IG9uZSBEVFIgbW9kZTogOEQtOEQtOEQgKi8KPj4g
CWJvb2wgb3BfaXNfZHRyID0gb3AtPmNtZC5kdHIgJiYgb3AtPmFkZHIuZHRyICYmIG9wLT5kdW1t
eS5kdHIgJiYgb3AtPmRhdGEuZHRyOwo+PiAgICAgLi4uCj4+IH0KPj4gCj4+IFN0YW5kYXJkIE9j
dGFsIERUUiB0ZW1wbGF0ZXMgdGhhdCBvbWl0IGFuIGFkZHJlc3MsIGR1bW15LCBvciBkYXRhIHBo
YXNlCj4+IChzdWNoIGFzIFNQSU5BTkRfUFJPR19MT0FEXzhEXzhEXzhEX09QIG9yIFNQSU5BTkRf
V1JfRU5fOERfMF8wX09QKSBsZWF2ZQo+PiBkdHIgYXMgZmFsc2Ugb24gdGhlIHVudXNlZCBwaGFz
ZSB2aWEgU1BJX01FTV9PUF9OT19EVU1NWSwKPj4gU1BJX01FTV9PUF9OT19BRERSLCBvciBTUElf
TUVNX09QX05PX0RBVEEuICBUaG9zZSBvcGVyYXRpb25zIHBhc3MKPj4gYWxsX3RydWUgaGVyZSwg
YW5kIG54cF94c3BpX3ByZXBhcmVfbHV0KCkgZW1pdHMgRERSIExVVCBpbnN0cnVjdGlvbnMgZm9y
Cj4+IHRoZSBhY3RpdmUgcGhhc2VzLCBidXQgbnhwX3hzcGlfc2VsZWN0X21lbSgpIGV2YWx1YXRl
cyBvcF9pc19kdHIgYXMgZmFsc2UKPj4gYW5kIGNhbGxzIG54cF94c3BpX2Rpc2FibGVfZGRyKCku
Cj4KPiBUaGlzIGlzIGEgcmVhbGx5IGdvb2QgY2F0Y2guIEkgZG91YmxlIGNoZWNrIHRoZSBzcGkg
bm9yLCBmb3Igc3BpIG5vciBXUl9FTiwKPiBpdCBpcyA4RC0wRC0wRC0wRCwgYWRkLmR0ciwgZHVt
bXkuZHRyIGFuZCBkYXRhLmR0ciBhcmUgYWxsIHRydWUuCj4geHNwaSBhbmQgZnNwaSBkbyBub3Qg
cnVuIGFueSBPQ1QgRFRSIHNwaS1uYW5kIGJlZm9yZSwgc28gdGhlIGJvb2wgb3BfaXNfZHRyCj4g
bWF5YmUgbm90IGNvcnJlY3QuCj4gQ2FuIHdlIGp1c3QgY2hhbmdlIHRoZSBzcGkgbmFuZCB0byBh
bGlnbiB3aXRoIHNwaSBub3I/CgpXaGlsZSBJIGFncmVlIHRoZXJlIGlzIGEgcHJvYmxlbSwgSSBk
b24ndCByZWFsbHkgbGlrZSB0aGlzIHByb3Bvc2FsLiBJZgp0aGVyZSBpcyAoZm9yIGV4ZW1wbGUp
IG5vIGFkZHJlc3MgcGhhc2UsIEkgZG8gbm90IGV4cGVjdCBhbnkgc2V0dGluZ3MgdG8KYmUgc2V0
IGZvciB0aGlzIHBoYXNlLiBGb3JjaW5nIERUUj10cnVlIHRoZXJlIHNlZW1zIHRoZSB3cm9uZyB3
YXkgdG8KdGFja2xlIHRoZSBwcm9ibGVtLiBFaXRoZXIgdGhlIGRyaXZlciBzaGFsbCBiZSBmaXhl
ZCAoZm9yIG5vdCBldmFsdWF0aW5nCm9wX2lzX2R0ciBhcyBmYWxzZSkgb3Igc3VwcG9ydHNfb3Ao
KSBzaGFsbCByZXR1cm4gZmFsc2UgaW4gc29tZSB3ZWxsCmNyYWZ0ZWQgY29uZGl0aW9ucy4KClRo
YW5rcywKTWlxdcOobAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
