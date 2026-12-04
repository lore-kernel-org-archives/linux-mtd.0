Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AED5606A322
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 21:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ti/4L9Qt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=S4okzAcH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rcDaRi1QvayIpLObxU0YI+ej2BHa8mZJR/cR7WSFSjc=; b=ti/4L9Qtdk4omiKN7ArnmKlUwS
	EJB9LcsAe4JfxqX2rRTo2I9YtzpeHRcpGWKxNK+zQuqcg+9DF5c3uR0hl7OGlWpIAd3oRPRuQcJAj
	auzmbOe1fq3lXrtNZF9doA9vaDx9jtEw1/UICh1rQybEUqs8fvBQ89C4QNwJVZUiMfKCTk6M/PE4N
	foHNA/h0t1HPJwAE/zNhkouf2ssckZpaRVhz/Syd02mbkj7R5qWhcKkrGuQKVw9aItknUXnQc8Eaa
	WZeTps2MVDbqwswlhJvtlmytHWQ7/gUdhZKj9Bc9Hfss45WzfljllqTf8uxYxp0HGeo7sxb/cQTwm
	4EnR+q9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbCn-00000001bPr-0pWs;
	Fri, 04 Dec 2026 21:52:37 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbBD-00000001awF-0bHD;
	Fri, 04 Dec 2026 21:51:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A2AF84E418A4;
	Fri,  4 Dec 2026 21:50:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5A5106088A;
	Fri,  4 Dec 2026 21:50:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 38CA511EA17C9;
	Fri, 04 Dec 2026 22:50:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421052; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+K813S4tBsCSsmEIiJl2rnnvGfQHeQjzjopntvpNRAc=;
	b=S4okzAcHT2kgZ7xl49UZwpxeYBMaQhiZYwQ2777cgCjS+V5Mj4G9RncYgYJPRVSsDgbTFB
	vRlVnCRmJgAGqAbMWHdLKb3DF2oDTP4yAIX6zA0KWSIwDU62U7YMIjjB3MZm6IRz8R5nbU
	Tu/ZozscMyjXqdfoWZDEGg5y0QzkdQoTVYxox9bT8wtbjedYBJCVsdDUhgAjcJQhbaOR7A
	DeItdRmenJgiMCW+WARaAbgxjNoeZJB3507I7Pd9hIlKX3/3biOdR8UuJ9f0UbFdv/8DGB
	HYwpY4VGQqPjxRGv9xZiUx9oOzU4oMTglDQGB7hMHHZ+MFp+XGfiD9Uwm7oK8Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
Subject: Re: [PATCH v2 00/10] mtd: use desginated initializers in
 *_device_id arrays
Message-Id: <179642103092.1389060.13262569812862664505.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_135116_381211_FFE77491 
X-CRM114-Status: GOOD (  13.64  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAwMSBEZWMgMjAyNiAxNjoxODo0NiArMDAwMCwgUGF3ZWwgWmFsZXdza2kgd3JvdGU6
Cj4gVGhpcyBzZXJpZXMgaXMgY29udmVydGluZyBsaXN0cyB0aGF0IGNvbnRhaW4gdGhlICpfZGV2
aWNlX2lkIHN0cnVjdHMsCj4gdG8gbWFrZSB1c2Ugb2YgbmFtZWQgaW5pdGlhbGl6ZXJzICh3aGlj
aCB0aGV5IGRvIG5vdCB1c2UgY3VycmVudGx5KS4KPiBUaGlzIHdvcmsgaXMgcGFydCBvZiB0aGUg
b24gZ29pbmcgZWZmb3J0IGluIHRoZSBrZXJuZWwgYXNzb2NpYXRlZCB3aXRoCj4gZGV2aWNlLWlk
cyBbMV0KPiAKPiBUaGUgcGxhbiBpcyB0byBjb252ZXJ0ICpfZGV2aWNlX2lkOjpkcml2ZXJfZGF0
YSB0byBoYXZlIGFuIGFub255bW91cwo+IHVuaW9uLCBsaWtlIGl0IGlzIGN1cnJlbnRseSBpbnRy
b2R1Y2VkIGZvciBQQ0kgYW5kIEkyQyBkZXZpY2UgSUQgdGFibGVzCj4gYW5kIGFscmVhZHkgY29u
dmVydGVkIGluIGllZWUxMzk0IGFuZCB6b3JybyB0YWJsZXMuIFRoZSBnb2FsIGlzIHRvCj4gaW5j
cmVhc2UgdHlwZS1zYWZldHkgKG1vc3Qgb2YgdGhlIGV4aXN0aW5nIGNhc3RzIGFyZSBnb25lKSwK
PiB0byBpbXByb3ZlIHJlYWRhYmlsaXR5IGFuZCB0byBtYWtlIHVzZSBpbnRlbnQgYSBiaXQgbW9y
ZSBjbGVhcjoKPiAKPiBbLi4uXQoKQXBwbGllZCB0byBtdGQvbmV4dCwgdGhhbmtzIQoKWzAxLzEw
XSBtdGQ6IG1hcHM6IHBpc21vOiBVc2UgbmFtZWQgaW5pdGlhbGl6ZXJzIGZvciBpMmNfZGV2aWNl
X2lkCiAgICAgICAgY29tbWl0OiA3NDk3MzQxMDIyODVmMmE5NzRjM2FiOWIyZmYwNTNmMDU2NDNk
MGEyClswMi8xMF0gbXRkOiBzcGktbm9yOiBVc2UgbmFtZWQgaW5pdGlhbGl6ZXJzIGZvciBzcGlf
ZGV2aWNlX2lkCiAgICAgICAgY29tbWl0OiAxODQyMmYyZDExZjkwNjFhYTdjOWM3ZWNkMGY5YzJk
ZjQxYmE5YTMzClswMy8xMF0gbXRkOiBtYXBzOiBpbnQwODAwOiBVc2UgbmFtZWQgaW5pdGlhbGl6
ZXJzIGZvciBhY3BpX2RldmljZV9pZAogICAgICAgIGNvbW1pdDogZjc0YjVjNWFkODhlNmM2OTkw
OWIxNDNlNDQ0YTU0NGFjNDk3ZGVlOApbMDQvMTBdIG10ZDogc3BpLW5vcjogVW5pZnkgb2ZfZGV2
aWNlX2lkIGxpc3QgdGVybWluYXRvciBhbmQgcGFkZGluZwogICAgICAgIGNvbW1pdDogYzZjYWMz
ZWIxNDMzZDg2ODlkMjk1MDE2ZDA2MzFjYTUyOGFlODc2MwpbMDUvMTBdIG10ZDogZGV2aWNlczog
VW5pZnkgbGlzdCB0ZXJtaW5hdG9yIGZvciAqX2RldmljZV9pZCBsaXN0cwogICAgICAgIGNvbW1p
dDogODQ4YmZmOGJhNzFhOTRmODZkOWMzNGNkNzYwN2JhYjkyZTI2ODRlNApbMDYvMTBdIG10ZDog
bmFuZDogcmF3OiBVbmlmeSBsaXN0IHRlcm1pbmF0b3IgZm9yICpfZGV2aWNlX2lkIGxpc3RzCiAg
ICAgICAgY29tbWl0OiA3Y2VhNzE5ZDEwZmQ2ZjkwMDBiMDU1MTVhYjY1ZjdiY2UxYWJkYjk0Clsw
Ny8xMF0gbXRkOiBoeXBlcmJ1czogVW5pZnkgbGlzdCB0ZXJtaW5hdG9yIGZvciAqX2RldmljZV9p
ZCBsaXN0cwogICAgICAgIGNvbW1pdDogYzI3YmIwYTY1ZGVhMjQ2ZjM5ZWU0NDQ3NmRhZTdkMTVh
MTBjM2NlMwpbMDgvMTBdIG10ZDogbWFwczogVW5pZnkgbGlzdCB0ZXJtaW5hdG9yIGZvciBvZl9k
ZXZpY2VfaWQgbGlzdHMKICAgICAgICBjb21taXQ6IDI2YTA1ZDY2OWE1NWU2YjQyZTVlZmIwNDk0
ODQwYmEzZTJmYWMxYTcKWzA5LzEwXSBtdGQ6IG5hbmQ6IFVuaWZ5IGxpc3QgdGVybWluYXRvciBm
b3IgKl9kZXZpY2VfaWQgbGlzdHMKICAgICAgICBjb21taXQ6IDBlMzM5ZTdlYjZlZTE1YmIwYTlh
MDcwNDMyZDI1MzUwNjhmMmIwZTkKWzEwLzEwXSBtdGQ6IHBhcnNlcnM6IFVuaWZ5IGxpc3QgdGVy
bWluYXRvciBmb3Igb2ZfZGV2aWNlX2lkIGxpc3RzCiAgICAgICAgY29tbWl0OiBmNzRlZjE3ODM5
MWU3ZjM4NDcyMDJiMjM5NGEyNWQzMzVkMjA3M2NmCgpQYXRjaGUocykgc2hvdWxkIGJlIGF2YWls
YWJsZSBvbiBtdGQvbGludXguZ2l0IGFuZCB3aWxsIGJlCnBhcnQgb2YgdGhlIG5leHQgUFIgKHBy
b3ZpZGVkIHRoYXQgbm8gcm9ib3QgY29tcGxhaW5zIGJ5IHRoZW4pLgoKS2luZCByZWdhcmRzLApN
aXF1w6hsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
