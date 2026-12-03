Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9527D606A322
	for <linux-mtd@archiver.kernel.org>; Thu,  3 Dec 2026 10:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JySR+t7f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UybTi4ef
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0i59bwLXtVGlOfVujfFTvgWrTfWZ9+unAW5he7XKwYM=; b=JySR+t7f/oYDOiCwUjqt0XNdWT
	ucGW8XplMlgaCoimRS7Ac1prOSRJOzEEWO2FpX9eRZSF728b56jkk38PtHglxTRdSPT6UT+n5Ex9/
	/YthiIKj0I9bLMW0XGQz9G3BNWIrBV4hdsuyuRxc2uSF7myW9qrhfinRR4D/1eWHXzT4GM/sJWu00
	Gv57aGokR74pz75rGpv5ncCqtjmFtnUR2G/P6we/d5IyzWEIc3JmUfShaK4mNo6opQ/0zXUhZH/Do
	eadNUgO4bduj0KinOF3XsLR97OcEcmEGgQQ9sbFAB0hP4jqE0GWFEvaUH11or9MJ54V5QzuLA6WXx
	HdnuICmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Kz-0000000ECx5-0tQM;
	Thu, 03 Dec 2026 10:46:53 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Ku-0000000ECrN-0VUQ
	for linux-mtd@lists.infradead.org;
	Thu, 03 Dec 2026 10:46:49 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9EBBF4E4185C;
	Thu,  3 Dec 2026 10:46:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 55BF6604ED;
	Thu,  3 Dec 2026 10:46:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CC87211EA04BD;
	Thu, 03 Dec 2026 11:46:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796294801; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FXFIt1ZcNiolGFAfGp2fXz1N2/eeEFstnTi03NpC18A=;
	b=UybTi4eflF4xsfECjYh6vCkjYLQITA5rta8x3XuKmefafr+0DD8i3a5/1hP5waYHwFfSXB
	zh7uzunl54rxPvCZPlhu5/GvAMJ0nK0nr56uWH5rqLB8DEbhXHiB19T8b/f7JnOx+E13jx
	KwWYuOyQS+zAwP1GD/yLI6eQIbP+gJVQUE1/9w88M6IGhkmE5cNJbV6N9l6pGpl4H0qH9b
	LUpbIkJU2J0EtIGjjYyoWZCEOfVUl/fA+xi/y8MdkamEfi18CXqWNGJI80bI74Q+GkRgus
	qM+dK7QcFIgUlLQ/NV2+tS+6OtPaNb/iPe8yR2voeFPEnHvVS0Npmn/rzFbPDA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Srinivas Kandagatla <srini@kernel.org>,
  Tze Yee Ng <tze.yee.ng@altera.com>,  Richard Cochran
 <richardcochran@gmail.com>,  Jonathan Lemon <jonathan.lemon@gmail.com>,
  Vadim Fedorenko <vadim.fedorenko@linux.dev>,  Yuqiang Sun
 <izaiahsun@gmail.com>,  Amit Kumar Mahapatra
 <amit.kumar-mahapatra@amd.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  Bernhard Frauendienst
 <kernel@nospam.obeliks.de>,  "Gustavo A. R. Silva"
 <gustavoars@kernel.org>,  Kees Cook <kees@kernel.org>,
  linux-hardening@vger.kernel.org,  Arseniy Krasnov
 <AVKrasnov@sberdevices.ru>,  Boris Brezillon <bbrezillon@kernel.org>,
  Brian Norris <computersforpeace@gmail.com>,  Jernej Skrabec
 <jernej.skrabec@gmail.com>,  linux-arm-kernel@lists.infradead.org,
  linux-sunxi@lists.linux.dev,  Samuel Holland <samuel@sholland.org>,
  Chen-Yu Tsai <wens@kernel.org>,  David Woodhouse <dwmw2@infradead.org>,
  Thomas Gleixner <tglx@kernel.org>,  Vitaly Wool <vitalywool@gmail.com>,
  David Woodhouse <David.Woodhouse@intel.com>,  Russell King
 <rmk+kernel@arm.linux.org.uk>,  Mike Rapoport <rppt@kernel.org>,
  Alexandre Torgue <alexandre.torgue@foss.st.com>,  Christophe Kerello
 <christophe.kerello@st.com>,  Maxime Coquelin <mcoquelin.stm32@gmail.com>,
  Jason Roberts <jason.e.roberts@intel.com>,  Boris Brezillon
 <boris.brezillon@collabora.com>,  Michal Simek <michal.simek@amd.com>,
  Mason Yang <masonccyang@mxic.com.tw>,  Ramuthevar Vadivel Murugan
 <vadivel.muruganx.ramuthevar@linux.intel.com>,  Lucas Stach
 <dev@lynxeye.de>,  Dmitry Osipenko <digetx@gmail.com>,  Jonathan Hunter
 <jonathanh@nvidia.com>,  linux-tegra@vger.kernel.org,  Stefan Agner
 <stefan@agner.ch>,  Thierry Reding <thierry.reding@kernel.org>,
  AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
  Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
  linux-mediatek@lists.infradead.org,  Matthias Brugger
 <matthias.bgg@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,
  linux-rockchip@lists.infradead.org,  Yifeng Zhao
 <yifeng.zhao@rock-chips.com>,  Alexandre Belloni
 <alexandre.belloni@bootlin.com>,  Claudiu Beznea
 <claudiu.beznea@tuxon.dev>,  Nicolas Ferre <nicolas.ferre@microchip.com>,
  Keguang Zhang <keguang.zhang@gmail.com>,  linux-mips@vger.kernel.org,
  Shan-Chun Hung <schung@nuvoton.com>,  Jacky Huang <ychuang3@nuvoton.com>,
  Fabio Estevam <festevam@gmail.com>,  Frank Li <Frank.Li@nxp.com>,
  imx@lists.linux.dev,  Pengutronix Kernel Team <kernel@pengutronix.de>,
  Sascha Hauer <s.hauer@pengutronix.de>,  Han Xu <han.xu@nxp.com>,
  linux-renesas-soc@vger.kernel.org,  Wolfram Sang
 <wsa+renesas@sang-engineering.com>,  Jerome Brunet <jbrunet@baylibre.com>,
  Kevin Hilman <khilman@baylibre.com>,  Liang Yang
 <liang.yang@amlogic.com>,  linux-amlogic@lists.infradead.org,  Martin
 Blumenstingl <martin.blumenstingl@googlemail.com>,  Neil Armstrong
 <neil.armstrong@linaro.org>,  linux-arm-msm@vger.kernel.org,  Manivannan
 Sadhasivam <mani@kernel.org>,  Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,  Kamal Dasu
 <kamal.dasu@broadcom.com>,  Piotr Wojtaszczyk
 <piotr.wojtaszczyk@timesys.com>,  Vladimir Zapolskiy <vz@mleia.com>,
  Harvey Hunt <harveyhuntnexus@gmail.com>,  Paul Cercueil
 <paul@crapouillou.net>,  Maxim Levitsky <maximlevitsky@gmail.com>
Subject: Re: [PATCH v5 00/58] mtd: rawnand: retain chip and controller state
 across removal
In-Reply-To: <CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
	(James Hilliard's message of "Sat, 21 Nov 2026 13:41:14 -0700")
References: <20261115-submit-rawnand-retained-handle-lifetime-v1-v5-0-cbc49c5c5e74@gmail.com>
	<87v75tc7i5.fsf@bootlin.com>
	<CADvTj4opS_oL0AZjL=eBArgpbqtyH-MQxxSC1KdTxDm88OXpKw@mail.gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 03 Dec 2026 11:46:07 +0100
Message-ID: <878q26k5g0.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_024648_480138_4EF3D979 
X-CRM114-Status: GOOD (  26.66  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgo+PiBNYXliZSB0aGUgcHJvYmxlbSBpcyBNVEQgcmVmY291bnRpbmc/IE1heWJlIHRoZSBw
cm9ibGVtIGlzIHRoZSBkZXZtXwo+PiBvcmRlcmdpbmc/IEkgZG9uJ3Qga25vdywgSSBoYXZlbid0
IGxvb2tlZCBpbiBkZXB0aCBhdCBhbGwgdGhlCj4+IHBhdGNoZXMuIEJ1dCB0aGUgY3VycmVudCBh
cHByb2FjaCBpcyBjbGVhcmx5IG5vdCBhY2NlcHRhYmxlLgo+Cj4gVGhlIGlzc3VlIGlzIHdoYXQg
dGhlIE1URCByZWZlcmVuY2Ugb3ducy4gVGhlIGNoYW5nZSBpbiBbMV0gZGVmZXJzIE1URAo+IGNv
cmUgY2xlYW51cCB1bnRpbCB0aGUgbGFzdCByZWZlcmVuY2UgaXMgZHJvcHBlZC4gSW4gcmF3IE5B
TkQsIHRob3VnaCwKPiB0aGUgbXRkX2luZm8gaXMgZW1iZWRkZWQgaW4gdGhlIG5hbmRfY2hpcC4g
QW4gTVREIHJlZmVyZW5jZSBkb2Vzbid0Cj4ga2VlcCB0aGUgZHJpdmVyJ3MgYWxsb2NhdGlvbiBj
b250YWluaW5nIHRoYXQgY2hpcCBhbGl2ZS4gUmVvcmRlcmluZwo+IGRldnJlcyBjbGVhbnVwIGNh
bid0IHByb3RlY3QgYSBjbG9zZSB0aGF0IGhhcHBlbnMgYWZ0ZXIgZGV0YWNoLgo+Cj4gT25lIHdh
eSB0byBrZWVwIHRoZSBmaXggaW4gdGhlIGNvcmUgd291bGQgYmUgdG8gZ2l2ZSBjb25zdW1lcnMg
YW4gTVRECj4gb2JqZWN0IHdob3NlIHN0b3JhZ2UgaXMgc2VwYXJhdGUgZnJvbSB0aGUgY2hpcC4g
QXQgdW5yZWdpc3RlciwgdGhlIGNvcmUKPiBjb3VsZCBkaXNjb25uZWN0IHRoYXQgb2JqZWN0IGZy
b20gdGhlIGRyaXZlciBhbmQgZHJhaW4gb3BlcmF0aW9ucyB0aGF0Cj4gYWxyZWFkeSBoYXZlIGFj
Y2VzcyB0byBpdCwgbXVjaCBsaWtlIE5WTUVNIGRvZXMgZm9yIHByb3ZpZGVyIG9wZXJhdGlvbnMK
PiBbMl0uIFRoZSBkcml2ZXIgY291bGQgdGhlbiBmcmVlIGl0cyBwcml2YXRlIHN0YXRlLiBSZWFk
cyBhbmQgd3JpdGVzIG9uCj4gdGhlIG9sZCBmaWxlIHdvdWxkIHJldHVybiAtRU5PREVWLCBhbmQg
Y2xvc2Ugd291bGQgZHJvcCB0aGUgcmVmZXJlbmNlCj4gd2l0aG91dCBjYWxsaW5nIHRoZSBkcml2
ZXIuIFRoZSBtYWluIGNoYW5nZSBmb3IgcmF3IE5BTkQgaXMgdGhhdCBpdAo+IGNvdWxkIG5vIGxv
bmdlciByZWNvdmVyIHRoZSBjaGlwIGZyb20gdGhlIGNvbnN1bWVyJ3MgbXRkX2luZm8gYnkKPiBh
c3N1bWluZyBvbmUgaXMgZW1iZWRkZWQgaW4gdGhlIG90aGVyLgoKV2UgYWxyZWFkeSBoYXZlIGhl
bHBlcnMgKG5hbmRfdG9fbXRkLCBtdGRfdG9fbmFuZCkgZG9pbmcgdGhhdCwgc28gdGhlCnRyYW5z
aXRpb24gY291bGQgYmUgcmF0aGVyIHNtb290aC4gQnV0IHN0b3JpbmcgdGhlIGZyYW1ld29yayBk
ZXZpY2UgaW4KdGhlIGRyaXZlciBkYXRhIGlzIHZlcnkgY29tbW9uIHByYWN0aWNlLCBzbyB0aGVy
ZSBtdXN0IGJlIGFub3RoZXIgd2F5IHRvCmhhbmRsZSB0aGUgcHJvYmxlbS4KCj4gVGhlIG90aGVy
IHdheSB0byBmcmVlIHRoZSBjaGlwIGF0IHJlbW92YWwgaXMgdG8ga2VlcCB0aGUgY3VycmVudCBs
YXlvdXQKPiBhbmQgaGF2ZSBldmVyeSBjb25zdW1lciBkcm9wIGl0cyBNVEQgcG9pbnRlciBhdCB1
bnJlZ2lzdGVyLgoKVGhlcmUgaXMgYWxyZWFkeSBhbiBtdGRfdW5yZWdpc3RlciogY2FsbCwgc28g
dGhhdCB3b3VsZCBiZSBwcmV0dHkgc2VsZgpjb250YWluZWQuCgo+IFRoYXQgY291bGQKPiB3b3Jr
IGZvciBtdGRjaGFyLCBidXQgaXQgd291bGQgYWxzbyBoYXZlIHRvIGNvdmVyIGluLWtlcm5lbCBj
b25zdW1lcnMKPiBzdWNoIGFzIFVCSS4gRml4aW5nIHRoZSBjbG9zZSBwYXRoIGFsb25lIHdvdWxk
bid0IGJlIGVub3VnaC4KPgo+IEEgc2hhcmVkIGFsbG9jYXRpb24gaGVscGVyIG9yIGEgcGVyLXBy
b3ZpZGVyIHJlZmVyZW5jZSwgYXMgcHJvcG9zZWQgZm9yCj4gU1BJIE5PUiBbM10sIHdvdWxkIGtl
ZXAgdGhlIGFsbG9jYXRpb24gdW50aWwgdGhlIGxhc3QgcHV0LiBUaGF0J3Mgbm90IGEKPiBwZXJt
YW5lbnQgbGVhaywgYnV0IGFuIGlkbGUgZmlsZSBjb3VsZCBzdGlsbCBwaW4gZHJpdmVyLXByaXZh
dGUgbWVtb3J5Cj4gaW5kZWZpbml0ZWx5LgoKV2hhdCdzIHRoZSBwcm9ibGVtPyBJc24ndCB0aGF0
IG5vcm1hbCBiZWhhdmlvcj8gSWYgdGhlcmUgaXMgYW4gdXNlciwKdGhlcmUgaXMgYW4gdXNlci4g
SSBkb24ndCBnZXQgd2h5IHRoYXQncyBhIHByb2JsZW0uCgo+IFdhaXRpbmcgZm9yIHRoZSBsYXN0
IHB1dCBkdXJpbmcgcmVtb3ZhbCB3b3VsZCBpbnN0ZWFkIGxldAo+IHRoZSBzYW1lIGZpbGUgYmxv
Y2sgcmVtb3ZhbCBpbmRlZmluaXRlbHkuCj4KPiBXb3VsZCBpdCBtYWtlIHNlbnNlIHRvIHB1cnN1
ZSB0aGUgY29yZS1vd25lZCBNVEQgb2JqZWN0LCBzbyBhbiBvcGVuCj4gZmlsZSBjYW4gc3Vydml2
ZSByZW1vdmFsIHdpdGhvdXQga2VlcGluZyBhbnkgZHJpdmVyLXByaXZhdGUgbWVtb3J5Cj4gYWxp
dmU/CgpZb3UgY2FuIHRyeSwgYnV0IEkgd2lsbCBkZWZpbml0ZWx5IGRpc2NhcmQgdjEncyBpZGVh
LgoKVGhhbmtzLApNaXF1w6hsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
